import '../domain/settings_entities.dart';
import 'settings_dao.dart';

/// Repository for Settings module.
class SettingsRepository {
  const SettingsRepository(this._dao);

  final SettingsDao _dao;

  Future<AppSettings> getSettings() => _dao.getSettings();
  
  Stream<AppSettings> watchSettings() => _dao.watchSettings();

  Future<void> updateSettings(AppSettings newSettings) => _dao.updateSettings(newSettings);

  Future<void> setTheme(String theme) => _dao.setTheme(theme);

  Future<void> setBiometricEnabled(bool enabled) => _dao.setBiometricEnabled(enabled);

  Future<void> setPinHash(String hash) => _dao.setPinHash(hash);
  Future<void> clearPin() => _dao.clearPin();

  Future<void> setTrackingMode(String mode) => _dao.setTrackingMode(mode);

  Future<void> setLastActivityDate(DateTime date) => _dao.setLastActivityDate(date);
}
