import '../../../../core/contracts/module_contracts.dart';
import '../domain/symptom_mood_entities.dart';
import 'daily_log_dao.dart';

/// Repository for Symptom & Mood module.
/// Strictly controls access to the underlying DAO.
/// Implements [ExportableModule] and [ClearableModule] for Settings fan-out.
class DailyLogRepository implements ExportableModule, ClearableModule {
  const DailyLogRepository(this._dao);

  final DailyLogDao _dao;

  /// Saves or updates a daily log. No duplicate entries permitted per day.
  Future<void> saveLog(DailyLog log) async {
    // If the log is completely empty, don't save it (or delete existing if we are updating to empty)
    if (log.isEmpty) {
      if (log.id != null) {
        await _dao.deleteLog(log.id!);
      }
      return;
    }
    await _dao.saveLog(log);
    // Mark the check-in as completed for this date
    await _dao.upsertCheckinState(
      logDate: log.date,
      completedAt: DateTime.now(),
    );
  }

  /// Retrieves a specific log by date
  Future<DailyLog?> getLogByDate(DateTime date) => _dao.getLogByDate(date);

  /// One-shot read of ALL logs (consumed by Intelligence Engine for PMS analysis)
  Future<List<DailyLog>> getAllLogs() => _dao.getAllLogs();

  /// Streams all logs (for charts/analytics)
  Stream<List<DailyLog>> watchAllLogs() => _dao.watchAllLogs();

  /// Streams logs for a given month (for history views)
  Stream<List<DailyLog>> watchLogsForMonth(int year, int month) =>
      _dao.watchLogsForMonth(year, month);

  /// Retrieves logs within a strict date range (Exposed for Insights module consumption)
  Future<List<DailyLog>> getLogsInRange(DateTime from, DateTime to) =>
      _dao.getLogsInRange(from, to);

  /// Deletes a specific log by ID
  Future<void> deleteLog(int id) => _dao.deleteLog(id);

  // ─── Check-in State ──────────────────────────────────────────────────

  /// Records that the check-in screen was opened for [date].
  /// Called from DailyCheckInScreen.initState so the dashboard knows a
  /// check-in is in progress even if the user navigates away.
  Future<void> markCheckinStarted(DateTime date) =>
      _dao.upsertCheckinState(logDate: date, startedAt: DateTime.now());

  /// Reactive stream of today's check-in state — drives dashboard CTA label.
  Stream<DailyCheckinStateEntity?> watchCheckinStateForDate(DateTime date) =>
      _dao.watchCheckinStateForDate(date);

  // ─── Module Contracts ────────────────────────────────────────────────────────

  String get moduleName => 'Symptom & Mood';

  @override
  Future<Map<String, dynamic>> exportData() async {
    final csv = await _dao.exportCsv();
    return {moduleName: csv};
  }

  @override
  Future<void> clearData() => _dao.clearAll();
}
