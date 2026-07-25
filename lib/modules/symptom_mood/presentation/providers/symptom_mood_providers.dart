import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/providers.dart';
import '../../../cycle_core/cycle_core.dart';
import '../../data/daily_log_dao.dart';
import '../../data/daily_log_repository.dart';
import '../../domain/symptom_mood_entities.dart';

// ─────────────────────────────────────────────────────────────────────────────
// SYMPTOM & MOOD PROVIDERS
// Sourced from implementation plan Phase 2, Step 2.3
// ─────────────────────────────────────────────────────────────────────────────

/// DAO wrapper
final dailyLogDaoProvider = Provider<DailyLogDao>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return DailyLogDao(db);
});

/// Repository wrapper
final dailyLogRepositoryProvider = Provider<DailyLogRepository>((ref) {
  final dao = ref.watch(dailyLogDaoProvider);
  return DailyLogRepository(dao);
});

/// Fetches a log for a specific date, creating an empty one in memory if not found.
final dailyLogProvider =
    FutureProvider.family<DailyLog, DateTime>((ref, date) async {
  final repo = ref.watch(dailyLogRepositoryProvider);
  final log = await repo.getLogByDate(date);
  return log ?? DailyLog(date: date);
});

/// All daily logs — consumed by the Intelligence Engine for PMS pattern detection.
/// Exposed as the published interface for cross-module consumption.
final allDailyLogsProvider = FutureProvider<List<DailyLog>>((ref) {
  final repo = ref.watch(dailyLogRepositoryProvider);
  return repo.getAllLogs();
});

/// Reactive stream of today's check-in state.
/// Drives the dashboard "Log symptoms" / "Edit today's log" CTA toggle.
/// Also consumed by the notification scheduler for the no-nag policy.
final todayCheckinStateProvider =
    StreamProvider<DailyCheckinStateEntity?>((ref) {
  final repo = ref.watch(dailyLogRepositoryProvider);
  final today = DateTime.now();
  return repo.watchCheckinStateForDate(today);
});

/// Watches the log history for a given month/year
final logHistoryProvider =
    StreamProvider.family<List<DailyLog>, DateTime>((ref, month) {
  final repo = ref.watch(dailyLogRepositoryProvider);
  return repo.watchLogsForMonth(month.year, month.month);
});


/// Custom symptoms the user has added. In a full app this would persist to settings/DB,
/// but for Phase 2 MVP we use a simple state provider holding defaults + custom.
final customSymptomsProvider =
    AsyncNotifierProvider<CustomSymptomsNotifier, List<String>>(() {
  return CustomSymptomsNotifier();
});

class CustomSymptomsNotifier extends AsyncNotifier<List<String>> {
  @override
  Future<List<String>> build() async {
    final dao = ref.watch(dailyLogDaoProvider);
    final customFromDb = await dao.getCustomSymptomTags();
    
    final defaults = [
      'Cramps',
      'Headache',
      'Bloating',
      'Acne',
      'Fatigue',
      'Breast Tenderness',
      'Nausea',
      'Backache'
    ];
    
    return {...defaults, ...customFromDb}.toList();
  }

  Future<void> addCustomSymptom(String symptom) async {
    final dao = ref.read(dailyLogDaoProvider);
    final trimmed = symptom.trim();
    if (trimmed.isNotEmpty) {
      await dao.addCustomSymptomTag(trimmed);
      state = AsyncData([...(state.valueOrNull ?? []), trimmed]);
    }
  }
}

/// A read-only provider surfacing Cycle Core's phase context for the daily log banner (SM-07).
/// This represents the only coupling point to Cycle Core, enforcing one-way dependency.
final dailyLogCyclePhaseProvider =
    FutureProvider.family<CyclePhase, DateTime>((ref, date) async {
  // We use cycleListProvider from cycle_core to determine phase on a historical date.
  // We need prediction snapshot to accurately know fertile/ovulation on arbitrary dates.
  final cycles = await ref.watch(cycleListProvider.future);
  final snapshot = ref.watch(predictionStreamProvider).valueOrNull;

  // Uses Cycle Core's pure logic engine to derive phase
  return PredictionEngine.currentPhase(
    cycles: cycles,
    snapshot: snapshot,
    today: date,
  );
});

/// Calculates the number of consecutive days the user has logged at least one
/// metric, counting backwards from yesterday (today is still in progress).
final logStreakProvider = FutureProvider<int>((ref) async {
  final repo = ref.watch(dailyLogRepositoryProvider);
  final today = DateTime.now();

  int streak = 0;
  DateTime check = DateTime(today.year, today.month, today.day - 1);

  // Walk backwards up to 365 days to find the streak
  for (int i = 0; i < 365; i++) {
    final log = await repo.getLogByDate(check);
    if (log == null || log.isEmpty) break;
    streak++;
    check = check.subtract(const Duration(days: 1));
  }

  // Also count today if the user has already logged something
  final todayLog = await repo.getLogByDate(today);
  if (todayLog != null && !todayLog.isEmpty) streak++;

  return streak;
});
