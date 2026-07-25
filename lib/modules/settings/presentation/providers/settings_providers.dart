import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/providers.dart';
import '../../data/settings_dao.dart';
import '../../data/settings_repository.dart';
import '../../domain/app_lock_service.dart';
import '../../domain/settings_entities.dart';

// ─────────────────────────────────────────────────────────────────────────────
// SETTINGS PROVIDERS
// ─────────────────────────────────────────────────────────────────────────────

final settingsDaoProvider = Provider<SettingsDao>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return SettingsDao(db);
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  final dao = ref.watch(settingsDaoProvider);
  return SettingsRepository(dao);
});

final appLockServiceProvider = Provider<AppLockService>((ref) {
  final repo = ref.watch(settingsRepositoryProvider);
  return AppLockService(repo);
});

/// A stream of AppSettings. Used for reactive UI updates (e.g., Theme).
final settingsStreamProvider = StreamProvider<AppSettings>((ref) {
  final repo = ref.watch(settingsRepositoryProvider);
  return repo.watchSettings();
});

/// A provider that exposes the current ThemeMode based on settings.
final themeModeProvider = Provider<ThemeMode>((ref) {
  final settings = ref.watch(settingsStreamProvider).valueOrNull;
  if (settings == null) return ThemeMode.system;

  switch (settings.theme) {
    case 'light':
      return ThemeMode.light;
    case 'dark':
      return ThemeMode.dark;
    case 'system':
    default:
      return ThemeMode.system;
  }
});
