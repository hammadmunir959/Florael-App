import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../domain/symptom_mood_entities.dart';

part 'daily_log_dao.g.dart';

/// DAO for interacting with the `daily_logs` table.
@DriftAccessor(tables: [DailyLogs, CustomSymptomTags, DailyCheckinState])
class DailyLogDao extends DatabaseAccessor<AppDatabase> with _$DailyLogDaoMixin {
  DailyLogDao(super.db);

  /// Saves or updates a daily log. Matches on exact date to prevent duplicates (workflow §3)
  Future<void> saveLog(DailyLog log) async {
    final normalizedDate = DateTime(log.date.year, log.date.month, log.date.day);
    final existing = await getLogByDate(normalizedDate);
    final resolvedId = log.id ?? existing?.id;

    await into(dailyLogs).insertOnConflictUpdate(
      DailyLogsCompanion(
        id: resolvedId == null ? const Value.absent() : Value(resolvedId),
        date: Value(normalizedDate),
        flowLevel: Value(log.flowLevel),
        symptoms: Value(log.symptoms.toJsonString()),
        moodScore: Value(log.moodScore),
        energy: Value(log.energy),
        sleepHours: Value(log.sleepHours),
        waterGlasses: Value(log.waterGlasses),
        waterTargetGlasses: Value(log.waterTargetGlasses),
        bbt: Value(log.bbt),
        sexActivity: Value(log.sexActivity.toJsonString()),
        dischargeType: Value(log.dischargeType),
        digestionSymptoms: Value(log.digestionSymptoms.toJsonString()),
        ovulationTest: Value(log.ovulationTest),
        pregnancyTest: Value(log.pregnancyTest),
        pillsTaken: Value(log.pillsTaken.toJsonString()),
        weightKg: Value(log.weightKg),
        note: Value(log.note),
      ),
    );
  }

  /// Retrieves a specific log by date (ignoring time)
  Future<DailyLog?> getLogByDate(DateTime date) async {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    
    final row = await (select(dailyLogs)
          ..where((t) => t.date.equals(normalizedDate)))
        .getSingleOrNull();

    if (row == null) return null;
    return _mapToDomain(row);
  }

  /// Streams all logs (for charts/analytics)
  Stream<List<DailyLog>> watchAllLogs() {
    return (select(dailyLogs)..orderBy([(t) => OrderingTerm.desc(t.date)]))
        .watch()
        .map((rows) => rows.map(_mapToDomain).toList());
  }

  /// Streams all logs for a specific month (for Log History list)
  Stream<List<DailyLog>> watchLogsForMonth(int year, int month) {
    final start = DateTime(year, month, 1);
    final end = DateTime(year, month + 1, 0, 23, 59, 59);

    final query = select(dailyLogs)
      ..where((t) => t.date.isBetweenValues(start, end))
      ..orderBy([(t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc)]);

    return query.watch().map((rows) => rows.map(_mapToDomain).toList());
  }

  /// Gets logs in a strict date range (used by Insights module - SM-09)
  Future<List<DailyLog>> getLogsInRange(DateTime from, DateTime to) async {
    final start = DateTime(from.year, from.month, from.day);
    final end = DateTime(to.year, to.month, to.day, 23, 59, 59);

    final rows = await (select(dailyLogs)
          ..where((t) => t.date.isBetweenValues(start, end))
          ..orderBy([(t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc)]))
        .get();

    return rows.map(_mapToDomain).toList();
  }

  /// Deletes a specific log (if a user wants to wipe a day entirely)
  Future<void> deleteLog(int id) async {
    await (delete(dailyLogs)..where((t) => t.id.equals(id))).go();
  }

  /// Get custom symptom tags
  Future<List<String>> getCustomSymptomTags() async {
    final rows = await select(customSymptomTags).get();
    return rows.map((r) => r.name).toList();
  }

  /// Add custom symptom tag
  Future<void> addCustomSymptomTag(String name) async {
    await into(customSymptomTags).insert(
      CustomSymptomTagsCompanion.insert(name: name),
      mode: InsertMode.insertOrIgnore,
    );
  }

  /// Hard delete all logs (for ClearableModule contract)
  Future<void> clearAll() async {
    await delete(dailyLogs).go();
    await delete(db.dailyCheckinState).go();
  }

  /// One-shot read of ALL logs — used by Intelligence Engine for PMS pattern analysis.
  Future<List<DailyLog>> getAllLogs() async {
    final rows = await (select(dailyLogs)
          ..orderBy([(t) => OrderingTerm.desc(t.date)]))
        .get();
    return rows.map(_mapToDomain).toList();
  }
  
  Future<String> exportCsv() async {
    final rows = await select(dailyLogs).get();
    final sb = StringBuffer();

    sb.writeln(
      'id,date,flowLevel,symptoms,moodScore,energy,sleepHours,'
      'waterGlasses,waterTargetGlasses,bbt,sexActivity,dischargeType,'
      'digestionSymptoms,ovulationTest,pregnancyTest,pillsTaken,weightKg,note',
    );

    for (final r in rows) {
      // Escape commas in free-text fields so the CSV stays valid
      String esc(String? v) => (v ?? '').replaceAll(',', ';').replaceAll('\n', ' ');

      sb.writeln(
        '${r.id},${r.date.toIso8601String()},${r.flowLevel ?? ''},'
        '${esc(r.symptoms)},${r.moodScore ?? ''},${r.energy ?? ''},'
        '${r.sleepHours ?? ''},${r.waterGlasses},${r.waterTargetGlasses},'
        '${r.bbt ?? ''},${esc(r.sexActivity)},${esc(r.dischargeType ?? '')},'
        '${esc(r.digestionSymptoms)},${r.ovulationTest ?? ''},'
        '${r.pregnancyTest ?? ''},${esc(r.pillsTaken)},'
        '${r.weightKg ?? ''},${esc(r.note)}',
      );
    }

    return sb.toString();
  }

  DailyLog _mapToDomain(DailyLogData row) {
    return DailyLog(
      id: row.id,
      date: row.date,
      flowLevel: row.flowLevel,
      symptoms: SymptomListSerialization.fromJsonString(row.symptoms),
      moodScore: row.moodScore,
      energy: row.energy,
      sleepHours: row.sleepHours,
      waterGlasses: row.waterGlasses,
      waterTargetGlasses: row.waterTargetGlasses,
      bbt: row.bbt,
      sexActivity: SymptomListSerialization.fromJsonString(row.sexActivity),
      dischargeType: row.dischargeType,
      digestionSymptoms: SymptomListSerialization.fromJsonString(row.digestionSymptoms),
      ovulationTest: row.ovulationTest,
      pregnancyTest: row.pregnancyTest,
      pillsTaken: SymptomListSerialization.fromJsonString(row.pillsTaken),
      weightKg: row.weightKg,
      note: row.note,
    );
  }

  // ── Daily Checkin State ────────────────────────────────────────────────

  Future<DailyCheckinStateEntity?> getCheckinState(DateTime date) async {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    final row = await (select(db.dailyCheckinState)
          ..where((t) => t.logDate.equals(normalizedDate)))
        .getSingleOrNull();

    if (row == null) return null;
    return DailyCheckinStateEntity(
      logDate: row.logDate,
      startedAt: row.startedAt,
      completedAt: row.completedAt,
      skipped: row.skipped,
      promptShown: row.promptShown,
    );
  }

  Future<void> saveCheckinState(DailyCheckinStateEntity state) async {
    final normalizedDate = DateTime(state.logDate.year, state.logDate.month, state.logDate.day);
    await into(db.dailyCheckinState).insertOnConflictUpdate(
      DailyCheckinStateCompanion(
        logDate: Value(normalizedDate),
        startedAt: Value(state.startedAt),
        completedAt: Value(state.completedAt),
        skipped: Value(state.skipped),
        promptShown: Value(state.promptShown),
      ),
    );
  }

  /// Upserts check-in state with only the fields provided — preserves existing
  /// values for fields not supplied (e.g. only set completedAt without wiping startedAt).
  Future<void> upsertCheckinState({
    required DateTime logDate,
    DateTime? startedAt,
    DateTime? completedAt,
    bool? skipped,
    bool? promptShown,
  }) async {
    final normalizedDate = DateTime(logDate.year, logDate.month, logDate.day);

    // Read existing state so we can merge rather than overwrite
    final existing = await getCheckinState(normalizedDate);

    await into(db.dailyCheckinState).insertOnConflictUpdate(
      DailyCheckinStateCompanion(
        logDate: Value(normalizedDate),
        startedAt: Value(startedAt ?? existing?.startedAt),
        completedAt: Value(completedAt ?? existing?.completedAt),
        skipped: Value(skipped ?? existing?.skipped ?? false),
        promptShown: Value(promptShown ?? existing?.promptShown ?? false),
      ),
    );
  }

  /// Reactive stream of check-in state for a specific date.
  /// Emits null when no state row exists for that date.
  Stream<DailyCheckinStateEntity?> watchCheckinStateForDate(DateTime date) {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    return (select(db.dailyCheckinState)
          ..where((t) => t.logDate.equals(normalizedDate)))
        .watchSingleOrNull()
        .map((row) => row == null
            ? null
            : DailyCheckinStateEntity(
                logDate: row.logDate,
                startedAt: row.startedAt,
                completedAt: row.completedAt,
                skipped: row.skipped,
                promptShown: row.promptShown,
              ));
  }
}
