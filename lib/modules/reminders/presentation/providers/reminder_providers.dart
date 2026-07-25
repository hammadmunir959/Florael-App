import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/providers.dart';
import '../../../cycle_core/cycle_core.dart';
import '../../data/reminder_dao.dart';
import '../../data/reminder_repository.dart';
import '../../domain/notification_scheduler.dart';
import '../../domain/reminder_entities.dart';

import '../../../settings/presentation/providers/settings_providers.dart';

// ─────────────────────────────────────────────────────────────────────────────
// REMINDERS PROVIDERS
// Sourced from implementation plan Phase 3
// ─────────────────────────────────────────────────────────────────────────────

final reminderDaoProvider = Provider<ReminderDao>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return ReminderDao(db);
});

final reminderRepositoryProvider = Provider<ReminderRepository>((ref) {
  final dao = ref.watch(reminderDaoProvider);
  return ReminderRepository(dao);
});

/// Fetches all reminder rules for display on the Reminders screen
final reminderRulesProvider = FutureProvider<List<ReminderRule>>((ref) async {
  final repo = ref.watch(reminderRepositoryProvider);
  return repo.getAllRules();
});

/// Singleton provider for NotificationScheduler.
final notificationSchedulerProvider = Provider<NotificationScheduler>((ref) {
  final repo = ref.watch(reminderRepositoryProvider);
  final settingsRepo = ref.watch(settingsRepositoryProvider);
  
  final scheduler = NotificationScheduler(repository: repo, settingsRepository: settingsRepo);
  
  ref.listen<AsyncValue<PredictionSnapshot?>>(
    predictionStreamProvider,
    (previous, next) {
      final snapshot = next.valueOrNull;
      if (snapshot != null) {
        scheduler.onPredictionUpdated(snapshot);
      }
    },
    fireImmediately: true,
  );
  
  ref.onDispose(() {
    scheduler.dispose();
  });
  
  return scheduler;
});
