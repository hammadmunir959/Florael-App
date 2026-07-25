import 'package:flutter_test/flutter_test.dart';
import 'package:florael/modules/cycle_core/domain/cycle_entities.dart';
import 'package:florael/modules/cycle_core/domain/prediction_engine.dart';

void main() {
  // Helper: build a cycle with a given start date and cycle length
  CycleEntry cycle(DateTime start, {int lengthDays = 28}) => CycleEntry(
        startDate: start,
        endDate: start.add(Duration(days: 4)),
      );

  group('PredictionEngine — insufficient data', () {
    test('returns insufficientData=true for 0 cycles', () {
      final result = PredictionEngine.calculate([]);
      expect(result.insufficientData, isTrue);
      expect(result.snapshot, isNull);
    });

    test('returns bootstrap snapshot for 1 cycle', () {
      final result = PredictionEngine.calculate([
        cycle(DateTime(2026, 1, 1)),
      ]);
      expect(result.insufficientData, isFalse);
      expect(result.snapshot, isNotNull);
      expect(result.snapshot!.isBootstrap, isTrue);
      expect(result.snapshot!.confidenceLevel, equals(PredictionConfidence.bootstrap));
    });
  });

  group('PredictionEngine — basic predictions', () {
    final c1 = CycleEntry(startDate: DateTime(2026, 1, 1));
    final c2 = CycleEntry(startDate: DateTime(2026, 1, 29)); // 28-day cycle
    final c3 = CycleEntry(startDate: DateTime(2026, 2, 26)); // 28-day cycle

    test('returns snapshot for 2+ cycles', () {
      final result = PredictionEngine.calculate([c1, c2]);
      expect(result.insufficientData, isFalse);
      expect(result.snapshot, isNotNull);
    });

    test('predicts correct next 3 period dates for regular 28-day cycle', () {
      final result = PredictionEngine.calculate([c1, c2, c3]);
      final snap = result.snapshot!;
      expect(snap.futureCycles.length, greaterThanOrEqualTo(3));
      // Next predicted from Feb 26 + 28 days = March 26
      expect(snap.futureCycles[0].periodStart, equals(DateTime(2026, 3, 26)));
      expect(snap.futureCycles[1].periodStart, equals(DateTime(2026, 4, 23)));
    });

    test('averageCycleLength is correct', () {
      final result = PredictionEngine.calculate([c1, c2, c3]);
      expect(result.snapshot!.averageCycleLength, equals(28.0));
    });

    test('ovulationDate is 14 days before next period', () {
      final result = PredictionEngine.calculate([c1, c2, c3]);
      final snap = result.snapshot!;
      final expectedOvulation = snap.futureCycles[0].periodStart
          .subtract(const Duration(days: 14));
      expect(snap.futureCycles[0].ovulationDate, equals(expectedOvulation));
    });

    test('fertileWindowStart is 5 days before ovulation', () {
      final result = PredictionEngine.calculate([c1, c2, c3]);
      final snap = result.snapshot!;
      expect(
        snap.futureCycles[0].fertileWindowStart,
        equals(snap.futureCycles[0].ovulationDate.subtract(const Duration(days: 5))),
      );
    });
  });

  group('PredictionEngine — irregular cycles (TR-O03)', () {
    // Cycles with high variability: 20, 35, 28, 40 days
    final irregular = [
      CycleEntry(startDate: DateTime(2026, 1, 1)),
      CycleEntry(startDate: DateTime(2026, 1, 21)), // 20 days
      CycleEntry(startDate: DateTime(2026, 2, 25)), // 35 days
      CycleEntry(startDate: DateTime(2026, 3, 25)), // 28 days
      CycleEntry(startDate: DateTime(2026, 5, 4)),  // 40 days
    ];

    test('sets irregularFlag=true when stdDev > 7', () {
      final result = PredictionEngine.calculate(irregular);
      expect(result.snapshot!.irregularFlag, isTrue);
    });

    test('is idempotent — same input produces identical output (TR-O03)', () {
      final r1 = PredictionEngine.calculate(irregular);
      final r2 = PredictionEngine.calculate(irregular);
      expect(
        r1.snapshot!.futureCycles.map((e) => e.periodStart).toList(),
        equals(r2.snapshot!.futureCycles.map((e) => e.periodStart).toList()),
      );
      expect(r1.snapshot!.averageCycleLength,
          equals(r2.snapshot!.averageCycleLength));
    });
  });

  group('PredictionEngine — regular cycles (no irregular flag)', () {
    final regular = [
      CycleEntry(startDate: DateTime(2026, 1, 1)),
      CycleEntry(startDate: DateTime(2026, 1, 29)),
      CycleEntry(startDate: DateTime(2026, 2, 26)),
      CycleEntry(startDate: DateTime(2026, 3, 26)),
    ];

    test('irregularFlag=false for stable cycles', () {
      final result = PredictionEngine.calculate(regular);
      expect(result.snapshot!.irregularFlag, isFalse);
    });
  });

  group('PredictionEngine — currentPhase', () {
    final cycles = [
      CycleEntry(
        startDate: DateTime(2026, 7, 1),
        endDate: DateTime(2026, 7, 5),
      ),
    ];

    // Build a minimal snapshot so the engine doesn't short-circuit
    final minimalSnapshot = PredictionSnapshot(
      generatedAt: DateTime.now(),
      futureCycles: [
        CyclePrediction(
          periodStart: DateTime(2026, 7, 29),
          periodEnd: DateTime(2026, 8, 3),
          fertileWindowStart: DateTime(2026, 7, 10),
          fertileWindowEnd: DateTime(2026, 7, 16),
          ovulationDate: DateTime(2026, 7, 15),
        ),
      ],
      averageCycleLength: 28,
      averagePeriodLength: 5,
      stdDev: 0,
      irregularFlag: false,
      confidenceLevel: PredictionConfidence.stable,
      isBootstrap: false,
    );

    test('returns menstruation during period days', () {
      final phase = PredictionEngine.currentPhase(
        cycles: cycles,
        snapshot: minimalSnapshot,
        today: DateTime(2026, 7, 3),
      );
      expect(phase, equals(CyclePhase.menstruation));
    });

    test('returns unknown when no cycles', () {
      final phase = PredictionEngine.currentPhase(
        cycles: [],
        snapshot: null,
        today: DateTime(2026, 7, 3),
      );
      expect(phase, equals(CyclePhase.unknown));
    });
  });

  group('PredictionEngine — currentCycleDay', () {
    test('day 1 on start date', () {
      final cycles = [CycleEntry(startDate: DateTime(2026, 7, 1))];
      final day = PredictionEngine.currentCycleDay(
          cycles, today: DateTime(2026, 7, 1));
      expect(day, equals(1));
    });

    test('day 5 five days after start', () {
      final cycles = [CycleEntry(startDate: DateTime(2026, 7, 1))];
      final day = PredictionEngine.currentCycleDay(
          cycles, today: DateTime(2026, 7, 5));
      expect(day, equals(5));
    });

    test('returns 1 for empty cycles', () {
      final day = PredictionEngine.currentCycleDay([]);
      expect(day, equals(1));
    });
  });
}
