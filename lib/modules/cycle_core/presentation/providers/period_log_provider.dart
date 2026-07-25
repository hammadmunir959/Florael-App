import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/cycle_entities.dart';
import 'package:florael/modules/symptom_mood/presentation/providers/symptom_mood_providers.dart';

/// Reactive stream of all period logs, derived from DailyLogs (flowLevel != null).
final allPeriodLogsProvider = StreamProvider<List<PeriodDayLog>>((ref) {
  final dailyRepo = ref.watch(dailyLogRepositoryProvider);
  return dailyRepo.watchAllLogs().map((logs) {
    return logs
        .where((l) => l.flowLevel != null)
        .map((l) => PeriodDayLog(
              logDate: l.date,
              cycleId: 0, // Ignored by UI components now
              flowLevel: FlowLevel.values.firstWhere(
                  (e) => e.name == l.flowLevel,
                  orElse: () => FlowLevel.light),
              painLevel: _extractCrampsPainLevel(l.symptoms),
              notes: l.note,
            ))
        .toList();
  });
});

int? _extractCrampsPainLevel(List<String> symptoms) {
  if (symptoms.contains('severe_cramps')) return 8;
  if (symptoms.contains('cramps')) return 5;
  if (symptoms.contains('mild_cramps')) return 2;
  return null;
}

/// Fetches period logs for a specific cycle. (Deprecated/Unused in new architecture, returning empty to satisfy old contract)
final cyclePeriodLogsProvider = FutureProvider.family<List<PeriodDayLog>, int>((ref, cycleId) async {
  return [];
});
