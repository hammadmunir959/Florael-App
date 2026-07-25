import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../cycle_core/cycle_core.dart';
import '../../../symptom_mood/symptom_mood.dart';
import '../../../symptom_mood/presentation/providers/symptom_mood_providers.dart';
import '../../domain/insights_engine.dart';
import '../../domain/report_generator.dart';

// ─────────────────────────────────────────────────────────────────────────────
// INSIGHTS PROVIDERS
// Wires Cycle Core and Symptom & Mood read-only interfaces to Insights Engine
// ─────────────────────────────────────────────────────────────────────────────

final insightsEngineProvider = Provider<InsightsEngine>((ref) {
  return InsightsEngine();
});

final reportGeneratorProvider = Provider<ReportGenerator>((ref) {
  return ReportGenerator();
});

/// A future provider that fetches all historical data and runs the InsightsEngine
final insightsDataProvider = FutureProvider<InsightsData>((ref) async {
  final cycleRepo = ref.watch(cycleRepositoryProvider);
  // Get all cycles for full history
  final cycles = await cycleRepo.getCycleHistory();
  
  // For daily logs, we might want last 6 months or all. We'll use all for the engine to crunch.
  // We need an accessor on DailyLogRepository for all logs. Let's see if we have one.
  // SymptomMood barrel exports DailyLogRepository which should have getLogsInRange or getAll.
  // If we don't have getAllLogs, we can fetch range of 1 year.
  final smRepo = ref.watch(dailyLogRepositoryProvider);
  final now = DateTime.now();
  final aYearAgo = now.subtract(const Duration(days: 365));
  final logs = await smRepo.getLogsInRange(aYearAgo, now);

  final engine = ref.watch(insightsEngineProvider);
  return engine.computeInsights(cycles, logs);
});
