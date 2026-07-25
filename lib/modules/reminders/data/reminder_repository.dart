import '../../../../core/contracts/module_contracts.dart';
import '../domain/reminder_entities.dart';
import 'reminder_dao.dart';

/// Repository for Reminders module.
/// Implements [ExportableModule] and [ClearableModule].
class ReminderRepository implements ExportableModule, ClearableModule {
  const ReminderRepository(this._dao);

  final ReminderDao _dao;

  Future<void> saveRule(ReminderRule rule) => _dao.saveRule(rule);

  Future<List<ReminderRule>> getRulesByType(String type) =>
      _dao.getRulesByType(type);

  Future<List<ReminderRule>> getAllRules() => _dao.getAllRules();

  Future<void> setEnabled(int id, bool enabled) => _dao.setEnabled(id, enabled);

  // ─── Module Contracts ────────────────────────────────────────────────────────

  @override
  Future<Map<String, dynamic>> exportData() async {
    final csv = await _dao.exportCsv();
    return {'Reminders': csv};
  }

  @override
  Future<void> clearData() => _dao.clearAll();
}
