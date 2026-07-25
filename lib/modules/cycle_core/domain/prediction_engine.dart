import 'dart:math' as math;
import 'cycle_entities.dart';

// ─────────────────────────────────────────────────────────────────────────────
// PREDICTION ENGINE
// Pure business logic — no DB, no Flutter, no side effects.
// Sourced from workflow.md §2.2 steps 1–8.
// Must be IDEMPOTENT: same input → identical output (TRD TR-O03).
// ─────────────────────────────────────────────────────────────────────────────

/// Result of running the prediction engine.
class PredictionResult {
  const PredictionResult({
    this.snapshot,
    this.insufficientData = false,
  });

  /// Null when insufficientData is true (< 2 cycles)
  final PredictionSnapshot? snapshot;
  final bool insufficientData;
}

abstract final class PredictionEngine {
  /// Runs the full prediction pipeline on the provided cycle history.
  ///
  /// Steps per workflow.md §2.2:
  /// 1. Take last 6 entries (or fewer)
  /// 2. If < 2 → return insufficient data (PRD §6.6)
  /// 3. Compute avgLength + stdDev
  /// 4. Compute next 3 predicted period starts
  /// 5. Compute ovulation + fertile window
  /// 6. Set irregularFlag if stdDev > 7
  /// 7. Return snapshot — never persisted
  static PredictionResult calculate(List<CycleEntry> allCycles, {UserProfile? profile}) {
    // Step 1: use last 6 entries, sorted ascending by start date
    final sorted = [...allCycles]
      ..sort((a, b) => a.startDate.compareTo(b.startDate));
    final recent = sorted.length > 6 ? sorted.sublist(sorted.length - 6) : sorted;

    // Step 2: handling 0, 1 or >= 2 cycles
    if (recent.isEmpty) {
      return const PredictionResult(insufficientData: true);
    }

    if (recent.length == 1) {
      // Bootstrap with 1 cycle
      final seedCycleLength = profile?.manualCycleLength ?? 28;
      final seedPeriodLength = profile?.manualPeriodLength ?? recent.first.periodLengthDays ?? 5;
      
      final lutealLength = profile?.lutealLength ?? 14;
      
      final lastStart = recent.first.startDate;
      final futureCycles = List.generate(15, (i) {
        final start = lastStart.add(Duration(days: seedCycleLength * (i + 1)));
        final end = start.add(Duration(days: seedPeriodLength));
        final ov = start.subtract(Duration(days: lutealLength));
        return CyclePrediction(
          periodStart: start,
          periodEnd: end,
          fertileWindowStart: ov.subtract(const Duration(days: 5)),
          fertileWindowEnd: ov.add(const Duration(days: 1)),
          ovulationDate: ov,
        );
      });

      return PredictionResult(
        snapshot: PredictionSnapshot(
          generatedAt: DateTime.now(),
          futureCycles: futureCycles,
          averageCycleLength: seedCycleLength.toDouble(),
          averagePeriodLength: seedPeriodLength.toDouble(),
          stdDev: 0,
          irregularFlag: false,
          confidenceLevel: PredictionConfidence.bootstrap,
          isBootstrap: true,
        ),
        insufficientData: false,
      );
    }

    // Step 3: compute cycle lengths between consecutive starts
    final cycleLengths = <int>[];
    for (int i = 1; i < recent.length; i++) {
      final len = recent[i].startDate.difference(recent[i - 1].startDate).inDays;
      if (len > 0) cycleLengths.add(len);
    }

    if (cycleLengths.isEmpty) {
      // In case we had 2+ entries but they were on the same day (shouldn't happen with valid data)
      return const PredictionResult(insufficientData: true);
    }

    double weightedSum = 0;
    double weightSum = 0;
    for (int i = 0; i < cycleLengths.length; i++) {
      final weight = (i + 1).toDouble(); // Recency bias: newer cycles weigh more
      weightedSum += cycleLengths[i] * weight;
      weightSum += weight;
    }
    final avgLength = weightedSum / weightSum;
    final stdDev = _stdDev(cycleLengths, avgLength);

    // Average period length from entries that have an end date
    final periodLengths = recent
        .where((c) => c.periodLengthDays != null)
        .map((c) => c.periodLengthDays!)
        .toList();
    double weightedPeriodSum = 0;
    double weightPeriodSum = 0;
    for (int i = 0; i < periodLengths.length; i++) {
      final weight = (i + 1).toDouble();
      weightedPeriodSum += periodLengths[i] * weight;
      weightPeriodSum += weight;
    }
    final avgPeriodLength = periodLengths.isNotEmpty
        ? weightedPeriodSum / weightPeriodSum
        : 5.0; // fallback default

    // Step 4: predict next 15 period cycles (approx 1 year+)
    final lastStart = recent.last.startDate;
    final avgDays = avgLength.round();
    final avgPeriodDays = avgPeriodLength.round();
    final lutealLength = profile?.lutealLength ?? 14;

    final futureCycles = List.generate(15, (i) {
      final start = lastStart.add(Duration(days: avgDays * (i + 1)));
      final end = start.add(Duration(days: avgPeriodDays));
      final ov = start.subtract(Duration(days: lutealLength));
      return CyclePrediction(
        periodStart: start,
        periodEnd: end,
        fertileWindowStart: ov.subtract(const Duration(days: 5)),
        fertileWindowEnd: ov.add(const Duration(days: 1)),
        ovulationDate: ov,
      );
    });

    // Step 6: irregular flag
    final irregularFlag = stdDev > 7;
    
    // Calculate confidence level
    PredictionConfidence confidence;
    if (recent.length < 3) {
      confidence = PredictionConfidence.low;
    } else if (stdDev <= 3) {
      confidence = PredictionConfidence.stable;
    } else if (stdDev <= 7) {
      confidence = PredictionConfidence.moderate;
    } else {
      confidence = PredictionConfidence.low;
    }

    return PredictionResult(
      snapshot: PredictionSnapshot(
        generatedAt: DateTime.now(),
        futureCycles: futureCycles,
        averageCycleLength: avgLength,
        averagePeriodLength: avgPeriodLength,
        stdDev: stdDev,
        irregularFlag: irregularFlag,
        confidenceLevel: confidence,
        isBootstrap: false,
      ),
      insufficientData: false,
    );
  }

  // ── Helper: determine current cycle phase from today's date ─────────────

  /// Returns the current [CyclePhase] based on today relative to the
  /// most recent cycle start and the prediction snapshot.
  static CyclePhase currentPhase({
    required List<CycleEntry> cycles,
    required PredictionSnapshot? snapshot,
    DateTime? today,
  }) {
    today ??= DateTime.now();
    final todayDate = _dateOnly(today);

    if (cycles.isEmpty || snapshot == null) return CyclePhase.unknown;

    // Sort ascending
    final sorted = [...cycles]
      ..sort((a, b) => a.startDate.compareTo(b.startDate));
    final lastCycle = sorted.last;
    final lastStart = _dateOnly(lastCycle.startDate);

    // Are we in the logged menstruation phase? (within period bleed days)
    if (lastCycle.endDate != null) {
      final lastEnd = _dateOnly(lastCycle.endDate!);
      if (!todayDate.isBefore(lastStart) && !todayDate.isAfter(lastEnd)) {
        return CyclePhase.menstruation;
      }
    } else {
      // No end date — assume 5-day bleed
      final presumedEnd = lastStart.add(const Duration(days: 4));
      if (!todayDate.isBefore(lastStart) && !todayDate.isAfter(presumedEnd)) {
        return CyclePhase.menstruation;
      }
    }

    // Check against the 1-year forward future cycles
    for (int i = 0; i < snapshot.futureCycles.length; i++) {
      final cycle = snapshot.futureCycles[i];
      
      // Predicted Menstruation
      final pStart = _dateOnly(cycle.periodStart);
      final pEnd = _dateOnly(cycle.periodEnd);
      if (!todayDate.isBefore(pStart) && !todayDate.isAfter(pEnd)) {
        return CyclePhase.menstruation;
      }

      // Fertile / Ovulation window
      final fwStart = _dateOnly(cycle.fertileWindowStart);
      final fwEnd = _dateOnly(cycle.fertileWindowEnd);
      if (!todayDate.isBefore(fwStart) && !todayDate.isAfter(fwEnd)) {
        return CyclePhase.ovulation;
      }

      // Follicular: after previous period, before fertile window
      DateTime previousEnd;
      if (i == 0) {
        previousEnd = lastCycle.endDate != null ? _dateOnly(lastCycle.endDate!) : lastStart.add(const Duration(days: 4));
      } else {
        previousEnd = _dateOnly(snapshot.futureCycles[i - 1].periodEnd);
      }
      if (todayDate.isAfter(previousEnd) && todayDate.isBefore(fwStart)) {
        return CyclePhase.follicular;
      }

      // Luteal: after fertile window, before next period
      final nextStart = (i + 1 < snapshot.futureCycles.length) 
          ? _dateOnly(snapshot.futureCycles[i + 1].periodStart)
          : _dateOnly(cycle.periodStart).add(Duration(days: snapshot.averageCycleLength.round()));
          
      if (todayDate.isAfter(fwEnd) && todayDate.isBefore(nextStart)) {
        return CyclePhase.luteal;
      }
    }

    // Fallback
    return CyclePhase.follicular;
  }

  /// How many days into the current cycle (1-indexed)
  static int currentCycleDay(List<CycleEntry> cycles, {DateTime? today}) {
    today ??= DateTime.now();
    if (cycles.isEmpty) return 1;
    final sorted = [...cycles]
      ..sort((a, b) => a.startDate.compareTo(b.startDate));
    final lastStart = _dateOnly(sorted.last.startDate);
    final diff = _dateOnly(today).difference(lastStart).inDays + 1;
    return diff.clamp(1, 99);
  }

  // ── Private helpers ──────────────────────────────────────────────────────

  static double _stdDev(List<int> values, double mean) {
    if (values.length < 2) return 0;
    final variance =
        values.map((v) => (v - mean) * (v - mean)).reduce((a, b) => a + b) /
            (values.length - 1);
    return math.sqrt(variance > 0 ? variance : 0);
  }

  static DateTime _dateOnly(DateTime dt) =>
      DateTime(dt.year, dt.month, dt.day);
}
