import '../cycle_entities.dart';
import '../prediction_engine.dart';
import 'health_alert.dart';
import 'intelligence_report.dart';
import 'medical_rules.dart';
import 'advice_generator.dart';
// DailyLog is imported from the SymptomMood module's published interface.
// Cycle Core must NOT import internal SymptomMood classes directly.
// This import uses the shared domain type exposed via the module barrel.
import 'package:florael/modules/symptom_mood/domain/symptom_mood_entities.dart';

class IntelligenceEngine {
  IntelligenceEngine(this._rules, this._adviceGenerator);

  final List<MedicalRule> _rules;
  final AdviceGenerator _adviceGenerator;

  /// Generates a full intelligence report.
  ///
  /// [dailyLogs] must come from the SymptomMood module's published interface
  /// (e.g. DailyLogRepository.getLogsInRange) — never from PeriodDayLog which
  /// only carries pain levels, not the full symptom/mood/energy data set.
  IntelligenceReport generateReport(
    List<CycleEntry> cycles,
    List<DailyLog> dailyLogs,
    UserProfile? profile,
    PredictionSnapshot? snapshot,
  ) {
    final alerts = <HealthAlert>[];
    for (final rule in _rules) {
      // Medical rules still evaluate cycle-level data from Cycle Core.
      final alert = rule.evaluate(cycles, [], profile);
      if (alert != null) alerts.add(alert);
    }

    final phase = PredictionEngine.currentPhase(cycles: cycles, snapshot: snapshot);
    final advice = _adviceGenerator.generate(phase, profile, cycles);
    final patterns = _detectPmsPatterns(cycles, dailyLogs);

    String nextEventSummary = 'Log more data for predictions.';
    if (snapshot != null && snapshot.predictedPeriodDates.isNotEmpty) {
      final nextStart = snapshot.predictedPeriodDates.first;
      final days = nextStart.difference(DateTime.now()).inDays;
      nextEventSummary = days >= 0
          ? 'Your next period is predicted in ~$days days'
          : 'Your period is predicted to start soon';
    }

    return IntelligenceReport(
      healthAlerts: alerts,
      lifestyleAdvice: advice,
      cycleInsights: patterns,
      predictionAdjustments: const [],
      nextEventSummary: nextEventSummary,
    );
  }

  /// Detects pre-menstrual symptom patterns across cycles.
  ///
  /// For each symptom/mood/energy value, checks whether it appears at the
  /// same day-offset (1–5 days before period start) in ≥60% of analyzed cycles.
  /// Reads from DailyLog (SymptomMood module), not PeriodDayLog.
  List<String> _detectPmsPatterns(List<CycleEntry> cycles, List<DailyLog> logs) {
    if (cycles.length < 3) return [];

    // Map of symptom key → {dayOffset → occurrenceCount}
    final frequencyMap = <String, Map<int, int>>{};

    for (int i = 1; i < cycles.length; i++) {
      final periodStart = cycles[i].startDate;

      for (int offset = 1; offset <= 5; offset++) {
        final targetDate = periodStart.subtract(Duration(days: offset));
        final log = logs.firstWhere(
          (l) =>
              l.date.year == targetDate.year &&
              l.date.month == targetDate.month &&
              l.date.day == targetDate.day,
          orElse: () => DailyLog(date: targetDate),
        );

        // Track each symptom chip
        for (final symptom in log.symptoms) {
          frequencyMap.putIfAbsent(symptom, () => {});
          frequencyMap[symptom]![offset] =
              (frequencyMap[symptom]![offset] ?? 0) + 1;
        }

        // Track low/very-low mood as a pattern signal (score 1 or 2)
        if (log.moodScore == 1 || log.moodScore == 2) {
          const moodKey = 'low mood';
          frequencyMap.putIfAbsent(moodKey, () => {});
          frequencyMap[moodKey]![offset] =
              (frequencyMap[moodKey]![offset] ?? 0) + 1;
        }

        // Track low energy as a pattern signal
        if (log.energy == 'low') {
          const energyKey = 'low energy';
          frequencyMap.putIfAbsent(energyKey, () => {});
          frequencyMap[energyKey]![offset] =
              (frequencyMap[energyKey]![offset] ?? 0) + 1;
        }
      }
    }

    // Surface patterns that appear in ≥60% of analyzed cycles
    final cycleCount = cycles.length - 1; // intervals between starts
    final threshold = cycleCount * 0.6;
    final patterns = <String>[];

    frequencyMap.forEach((symptom, offsets) {
      offsets.forEach((offset, count) {
        if (count >= threshold) {
          patterns.add(
            'You often report $symptom $offset ${offset == 1 ? 'day' : 'days'}'
            ' before your period starts.',
          );
        }
      });
    });

    // Return top 3 patterns by frequency (most frequent first)
    patterns.sort((a, b) => b.compareTo(a));
    return patterns.take(3).toList();
  }
}
