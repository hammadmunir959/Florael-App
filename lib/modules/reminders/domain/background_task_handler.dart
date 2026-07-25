import 'package:flutter/material.dart';
import 'package:workmanager/workmanager.dart';
import '../../cycle_core/cycle_core.dart';
import '../../cycle_core/data/cycle_dao.dart';
import '../../cycle_core/data/user_profile_dao.dart';
import '../../settings/data/settings_dao.dart';
import '../../settings/data/settings_repository.dart';
import '../data/reminder_dao.dart';
import '../data/reminder_repository.dart';
import 'notification_scheduler.dart';
import '../../../core/database/app_database.dart';

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    WidgetsFlutterBinding.ensureInitialized();
    
    try {
      final db = AppDatabase();
      final cycleDao = CycleDao(db);
      final profileDao = UserProfileDao(db);
      final cycleRepo = CycleRepository(cycleDao, profileDao);
      
      final reminderDao = ReminderDao(db);
      final reminderRepo = ReminderRepository(reminderDao);
      final settingsDao = SettingsDao(db);
      final settingsRepo = SettingsRepository(settingsDao);

      final scheduler = NotificationScheduler(repository: reminderRepo, settingsRepository: settingsRepo);

      // We only execute on the fallback task
      if (task == 'period_fallback_check') {
        final cycles = await cycleRepo.getCycleHistory();
        final profile = await profileDao.getProfile();
        
        final result = PredictionEngine.calculate(cycles, profile: profile);

        if (result.snapshot != null) {
          // This recalculates the predictions silently and reschedules
          // OS notifications if needed (also handles no-nag policy inside)
          await scheduler.rescheduleAll(result.snapshot!);
        }
      }
      
      return Future.value(true);
    } catch (err) {
      return Future.value(false);
    }
  });
}

class BackgroundTaskHandler {
  static Future<void> initialize() async {
    await Workmanager().initialize(callbackDispatcher);
    
    // Register the 4-hour periodic task for the fallback check (TR-O02, workflow §5)
    Workmanager().registerPeriodicTask(
      'fallback_periodic',
      'period_fallback_check',
      frequency: const Duration(hours: 4),
      constraints: Constraints(
        requiresBatteryNotLow: false,
        requiresCharging: false,
        requiresDeviceIdle: false,
        requiresStorageNotLow: false,
      ),
    );
  }

  static void scheduleFallbackCheck(DateTime promptTime) {
    // Left for backwards compatibility if needed, but handled by periodic task now
  }
}
