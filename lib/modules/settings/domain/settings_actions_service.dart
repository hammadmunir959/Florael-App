import 'dart:convert';
import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../cycle_core/cycle_core.dart';
import '../../symptom_mood/symptom_mood.dart';
import '../../reminders/reminders.dart';
import '../presentation/providers/settings_providers.dart';

/// Service to handle cross-module actions initiated from Settings
/// (Data Export, Data Delete) per Workflow §7.2 and §7.3.
class SettingsActionsService {
  SettingsActionsService(this._ref);

  final Ref _ref;

  /// Gathers data from all modules and shares it as a JSON file.
  Future<void> exportAllData() async {
    final cycleRepo = _ref.read(cycleRepositoryProvider);
    final dailyLogRepo = _ref.read(dailyLogRepositoryProvider);
    final reminderRepo = _ref.read(reminderRepositoryProvider);

    final cycles = await cycleRepo.exportData();
    final logs = await dailyLogRepo.exportData();
    final reminders = await reminderRepo.exportData();

    final bundle = {
      'metadata': {
        'exportedAt': DateTime.now().toIso8601String(),
        'app': 'Florael',
      },
      ...cycles,
      ...logs,
      ...reminders,
    };

    final jsonString = jsonEncode(bundle);
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/florael_export_${DateTime.now().millisecondsSinceEpoch}.json');
    await file.writeAsString(jsonString);

    await SharePlus.instance.share(ShareParams(files: [XFile(file.path)], text: 'Florael Complete Data Export'));
  }

  /// Clears data from all modules in sequence, ending with Settings.
  Future<void> deleteAllData() async {
    final cycleRepo = _ref.read(cycleRepositoryProvider);
    final dailyLogRepo = _ref.read(dailyLogRepositoryProvider);
    final reminderRepo = _ref.read(reminderRepositoryProvider);
    final setRepo = _ref.read(settingsRepositoryProvider);

    await cycleRepo.clearData();
    await dailyLogRepo.clearData();
    await reminderRepo.clearData();
    await setRepo.clearPin();
    
    // Also reset theme to system
    await setRepo.setTheme('system');
  }
}

final settingsActionsServiceProvider = Provider<SettingsActionsService>((ref) {
  return SettingsActionsService(ref);
});
