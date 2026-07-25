import '../../cycle_core/cycle_core.dart';
import '../../symptom_mood/symptom_mood.dart';

/// Holds the computed data ready for charting and display
class InsightsData {
  const InsightsData({
    required this.cycleLengths,
    required this.periodLengths,
    required this.topSymptoms,
    required this.moodDistribution,
    required this.pmsPatterns,
    required this.hasEnoughData,
  });

  /// Last N cycle lengths
  final List<int> cycleLengths;
  /// Last N period lengths
  final List<int> periodLengths;
  /// Map of symptom name -> count
  final Map<String, int> topSymptoms;
  /// Map of mood name -> count
  final Map<String, int> moodDistribution;
  /// Plain-language detected patterns (e.g., "You tend to report low energy 2 days before your period")
  final List<String> pmsPatterns;
  /// True if >= 3 cycles exist
  final bool hasEnoughData;
}

/// Pure computation engine for deriving insights from raw data (IR-01 through IR-06, TR-S04).
class InsightsEngine {
  /// Computes all insights from raw cycle and log data.
  InsightsData computeInsights(List<CycleEntry> cycles, List<DailyLog> logs) {
    // Sort cycles chronologically just in case
    final sortedCycles = List<CycleEntry>.from(cycles)
      ..sort((a, b) => a.startDate.compareTo(b.startDate));

    final hasEnoughData = sortedCycles.length >= 3;

    return InsightsData(
      cycleLengths: _computeCycleLengths(sortedCycles),
      periodLengths: _computePeriodLengths(sortedCycles),
      topSymptoms: _computeTopSymptoms(logs),
      moodDistribution: _computeMoodDistribution(logs),
      pmsPatterns: hasEnoughData ? _detectPmsPatterns(sortedCycles, logs) : [],
      hasEnoughData: hasEnoughData,
    );
  }

  List<int> _computeCycleLengths(List<CycleEntry> cycles) {
    final lengths = <int>[];
    for (int i = 0; i < cycles.length - 1; i++) {
      final current = cycles[i].startDate;
      final next = cycles[i + 1].startDate;
      lengths.add(next.difference(current).inDays);
    }
    return lengths;
  }

  List<int> _computePeriodLengths(List<CycleEntry> cycles) {
    return cycles
        .where((c) => c.endDate != null)
        .map((c) => c.endDate!.difference(c.startDate).inDays + 1)
        .toList();
  }

  Map<String, int> _computeTopSymptoms(List<DailyLog> logs) {
    final counts = <String, int>{};
    for (final log in logs) {
      for (final symptom in log.symptoms) {
        counts[symptom] = (counts[symptom] ?? 0) + 1;
      }
    }
    // Sort descending by count, take top 5
    final sortedEntries = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return Map.fromEntries(sortedEntries.take(5));
  }

  Map<String, int> _computeMoodDistribution(List<DailyLog> logs) {
    final counts = <String, int>{};
    for (final log in logs) {
      if (log.mood != null) {
        counts[log.mood!] = (counts[log.mood!] ?? 0) + 1;
      }
    }
    return counts;
  }

  /// Detects recurring symptoms happening consistently X days before a period starts. (IR-06)
  List<String> _detectPmsPatterns(List<CycleEntry> cycles, List<DailyLog> logs) {
    final patterns = <String>[];
    if (cycles.length < 3) return patterns;

    // We look at days -5 to -1 before each cycle start
    // Map<Symptom, Map<OffsetDays, Count>>
    final frequencyMap = <String, Map<int, int>>{};

    for (int i = 1; i < cycles.length; i++) {
      final periodStart = cycles[i].startDate;
      
      // Look at logs leading up to this period start
      for (int offset = 1; offset <= 5; offset++) {
        final targetDate = periodStart.subtract(Duration(days: offset));
        
        // Find log for targetDate
        final log = logs.where((l) => 
          l.date.year == targetDate.year &&
          l.date.month == targetDate.month &&
          l.date.day == targetDate.day
        ).firstOrNull;
        
        if (log != null) {
          for (final symptom in log.symptoms) {
            frequencyMap.putIfAbsent(symptom, () => {});
            frequencyMap[symptom]![offset] = (frequencyMap[symptom]![offset] ?? 0) + 1;
          }
          if (log.energy == 'low') {
            frequencyMap.putIfAbsent('low energy', () => {});
            frequencyMap['low energy']![offset] = (frequencyMap['low energy']![offset] ?? 0) + 1;
          }
        }
      }
    }

    // A pattern is significant if it happens in >= 60% of tracked cycles
    final threshold = (cycles.length - 1) * 0.6; // We only check periods that have a preceding loggable space

    frequencyMap.forEach((symptom, offsets) {
      offsets.forEach((offset, count) {
        if (count >= threshold) {
          patterns.add("You often report $symptom $offset days before your period starts.");
        }
      });
    });

    return patterns.take(3).toList();
  }
}
