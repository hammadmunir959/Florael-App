import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../domain/settings_entities.dart';

part 'settings_dao.g.dart';

@DriftAccessor(tables: [Settings])
class SettingsDao extends DatabaseAccessor<AppDatabase> with _$SettingsDaoMixin {
  SettingsDao(super.db);

  /// Retrieves the single settings row. Auto-creates it if it doesn't exist.
  Future<AppSettings> getSettings() async {
    var row = await (select(settings)..where((t) => t.id.equals(1))).getSingleOrNull();
    
    if (row == null) {
      await into(settings).insert(SettingsCompanion.insert(id: const Value(1)));
      row = await (select(settings)..where((t) => t.id.equals(1))).getSingle();
    }
    
    return _mapToDomain(row);
  }

  /// Watches the settings row for reactive UI updates (like theme changes).
  Stream<AppSettings> watchSettings() {
    return (select(settings)..where((t) => t.id.equals(1)))
        .watchSingle()
        .map(_mapToDomain);
  }

  /// Updates the single settings row.
  Future<void> updateSettings(AppSettings newSettings) async {
    await (update(settings)..where((t) => t.id.equals(1))).write(
      SettingsCompanion(
        // Always write pinHash explicitly — Value(null) clears the PIN,
        // whereas Value.absent() would silently leave the old value in place.
        pinHash: Value(newSettings.pinHash),
        biometricEnabled: Value(newSettings.biometricEnabled),
        theme: Value(newSettings.theme),
        lockTimeoutMinutes: Value(newSettings.lockTimeoutMinutes),
        trackingMode: Value(newSettings.trackingMode),
        unitWeight: Value(newSettings.unitWeight),
        unitTemperature: Value(newSettings.unitTemperature),
        unitHeight: Value(newSettings.unitHeight),
        waterUnit: Value(newSettings.waterUnit),
        hideInRecents: Value(newSettings.hideInRecents),
        firstDayOfWeek: Value(newSettings.firstDayOfWeek),
        lastActivityDate: Value(newSettings.lastActivityDate),
      ),
    );
  }
  
  Future<void> clearPin() async {
    await (update(settings)..where((t) => t.id.equals(1))).write(
      const SettingsCompanion(
        pinHash: Value(null),
        biometricEnabled: Value(false),
      )
    );
  }
  
  Future<void> setPinHash(String hash) async {
    await (update(settings)..where((t) => t.id.equals(1))).write(
      SettingsCompanion(pinHash: Value(hash)),
    );
  }

  Future<void> setTrackingMode(String mode) async {
    await (update(settings)..where((t) => t.id.equals(1))).write(
      SettingsCompanion(trackingMode: Value(mode)),
    );
  }

  Future<void> setTheme(String theme) async {
    await (update(settings)..where((t) => t.id.equals(1))).write(
      SettingsCompanion(theme: Value(theme)),
    );
  }

  Future<void> setBiometricEnabled(bool enabled) async {
    await (update(settings)..where((t) => t.id.equals(1))).write(
      SettingsCompanion(biometricEnabled: Value(enabled)),
    );
  }

  Future<void> setLastActivityDate(DateTime date) async {
    await (update(settings)..where((t) => t.id.equals(1))).write(
      SettingsCompanion(lastActivityDate: Value(date)),
    );
  }

  AppSettings _mapToDomain(Setting row) {
    return AppSettings(
      pinHash: row.pinHash,
      biometricEnabled: row.biometricEnabled,
      theme: row.theme,
      lockTimeoutMinutes: row.lockTimeoutMinutes,
      trackingMode: row.trackingMode,
      unitWeight: row.unitWeight,
      unitTemperature: row.unitTemperature,
      unitHeight: row.unitHeight,
      waterUnit: row.waterUnit,
      hideInRecents: row.hideInRecents,
      firstDayOfWeek: row.firstDayOfWeek,
      lastActivityDate: row.lastActivityDate,
    );
  }
}
