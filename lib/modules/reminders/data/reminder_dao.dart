import 'package:drift/drift.dart';
import 'package:flutter/material.dart' show TimeOfDay;
import '../../../../core/database/app_database.dart';
import '../domain/reminder_entities.dart';

part 'reminder_dao.g.dart';

/// DAO for interacting with the `reminders` table.
@DriftAccessor(tables: [Reminders, ScheduledNotifications])
class ReminderDao extends DatabaseAccessor<AppDatabase> with _$ReminderDaoMixin {
  ReminderDao(super.db);

  Future<void> saveRule(ReminderRule rule) async {
    await into(reminders).insertOnConflictUpdate(
      RemindersCompanion(
        id: rule.id == null ? const Value.absent() : Value(rule.id!),
        type: Value(rule.type),
        fireTime: Value(_timeToString(rule.fireTime)),
        offsetDays: Value(rule.offsetDays),
        enabled: Value(rule.enabled),
        toneStyle: Value(rule.toneStyle),
      ),
    );
  }

  Future<List<ReminderRule>> getRulesByType(String type) async {
    final rows = await (select(reminders)..where((t) => t.type.equals(type))).get();
    return rows.map(_mapToDomain).toList();
  }

  Future<List<ReminderRule>> getAllRules() async {
    final rows = await select(reminders).get();
    return rows.map(_mapToDomain).toList();
  }

  Future<void> setEnabled(int id, bool enabled) async {
    await (update(reminders)..where((t) => t.id.equals(id)))
        .write(RemindersCompanion(enabled: Value(enabled)));
  }

  Future<void> clearAll() async {
    await delete(reminders).go();
  }

  Future<String> exportCsv() async {
    final rows = await select(reminders).get();
    final sb = StringBuffer();
    sb.writeln('id,type,fireTime,offsetDays,enabled,toneStyle');
    for (final r in rows) {
      sb.writeln('${r.id},${r.type},${r.fireTime ?? ''},${r.offsetDays},${r.enabled},${r.toneStyle ?? ''}');
    }
    return sb.toString();
  }

  // ── Scheduled Notifications ──────────────────────────────────────────────

  Future<void> saveScheduledNotification(ScheduledNotificationEntity entity) async {
    await into(scheduledNotifications).insertOnConflictUpdate(
      ScheduledNotificationsCompanion(
        id: entity.id == null ? const Value.absent() : Value(entity.id!),
        osNotificationId: Value(entity.osNotificationId),
        reminderId: Value(entity.reminderId),
        firesAt: Value(entity.firesAt),
        payloadJson: Value(entity.payloadJson),
        delivered: Value(entity.delivered),
        cancelled: Value(entity.cancelled),
      ),
    );
  }

  Future<List<ScheduledNotificationEntity>> getPendingNotifications() async {
    final rows = await (select(scheduledNotifications)
          ..where((t) => t.delivered.equals(false) & t.cancelled.equals(false)))
        .get();
    return rows.map(_mapNotificationToDomain).toList();
  }
  
  Future<void> markNotificationDelivered(int osNotificationId) async {
    await (update(scheduledNotifications)..where((t) => t.osNotificationId.equals(osNotificationId)))
        .write(const ScheduledNotificationsCompanion(delivered: Value(true)));
  }

  Future<void> cancelNotification(int osNotificationId) async {
    await (update(scheduledNotifications)..where((t) => t.osNotificationId.equals(osNotificationId)))
        .write(const ScheduledNotificationsCompanion(cancelled: Value(true)));
  }

  // ── Mappers ──────────────────────────────────────────────────────────────

  ReminderRule _mapToDomain(Reminder row) {
    return ReminderRule(
      id: row.id,
      type: row.type,
      fireTime: _stringToTime(row.fireTime),
      offsetDays: row.offsetDays,
      enabled: row.enabled,
      toneStyle: row.toneStyle,
    );
  }

  ScheduledNotificationEntity _mapNotificationToDomain(ScheduledNotificationData row) {
    return ScheduledNotificationEntity(
      id: row.id,
      osNotificationId: row.osNotificationId,
      reminderId: row.reminderId,
      firesAt: row.firesAt,
      payloadJson: row.payloadJson,
      delivered: row.delivered,
      cancelled: row.cancelled,
    );
  }

  String? _timeToString(TimeOfDay? time) {
    if (time == null) return null;
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }

  TimeOfDay? _stringToTime(String? timeStr) {
    if (timeStr == null || timeStr.isEmpty || !timeStr.contains(':')) return null;
    final parts = timeStr.split(':');
    if (parts.length != 2) return null;
    return TimeOfDay(
      hour: int.tryParse(parts[0]) ?? 0,
      minute: int.tryParse(parts[1]) ?? 0,
    );
  }
}
