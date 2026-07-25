import 'package:flutter_test/flutter_test.dart';
import 'package:florael/modules/cycle_core/domain/cycle_entities.dart';
import 'package:florael/modules/cycle_core/domain/intelligence/medical_rules.dart';

void main() {
  group('ShortCycleRule', () {
    final rule = ShortCycleRule();

    test('returns null if less than 3 cycles', () {
      final cycles = [CycleEntry(startDate: DateTime(2026, 1, 1))];
      expect(rule.evaluate(cycles, [], null), isNull);
    });

    test('returns null for normal cycles', () {
      final cycles = [
        CycleEntry(startDate: DateTime(2026, 1, 1)),
        CycleEntry(startDate: DateTime(2026, 1, 29)),
        CycleEntry(startDate: DateTime(2026, 2, 26)),
      ];
      expect(rule.evaluate(cycles, [], null), isNull);
    });

    test('returns Polymenorrhea flag for 2 consecutive short cycles', () {
      final cycles = [
        CycleEntry(startDate: DateTime(2026, 1, 1)),
        CycleEntry(startDate: DateTime(2026, 1, 20)), // 19 days
        CycleEntry(startDate: DateTime(2026, 2, 8)),  // 19 days
      ];
      final alert = rule.evaluate(cycles, [], null);
      expect(alert, isNotNull);
      expect(alert!.id, equals('short_cycle'));
    });
  });

  group('LongCycleRule', () {
    final rule = LongCycleRule();

    test('returns null for normal cycles', () {
      final cycles = [
        CycleEntry(startDate: DateTime(2026, 1, 1)),
        CycleEntry(startDate: DateTime(2026, 1, 29)),
        CycleEntry(startDate: DateTime(2026, 2, 26)),
      ];
      expect(rule.evaluate(cycles, [], null), isNull);
    });

    test('returns Oligomenorrhea flag for 2 consecutive long cycles', () {
      final cycles = [
        CycleEntry(startDate: DateTime(2026, 1, 1)),
        CycleEntry(startDate: DateTime(2026, 2, 10)), // 40 days
        CycleEntry(startDate: DateTime(2026, 3, 22)), // 40 days
      ];
      final alert = rule.evaluate(cycles, [], null);
      expect(alert, isNotNull);
      expect(alert!.id, equals('long_cycle'));
    });
  });

  group('ProlongedMenstruationRule', () {
    final rule = ProlongedMenstruationRule();

    test('returns null if no cycles', () {
      expect(rule.evaluate([], [], null), isNull);
    });

    test('returns null for normal period length', () {
      final cycles = [
        CycleEntry(
          startDate: DateTime(2026, 1, 1),
          endDate: DateTime(2026, 1, 5),
        ),
      ];
      expect(rule.evaluate(cycles, [], null), isNull);
    });

    test('returns Prolonged Menstruation flag if > 7 days', () {
      final cycles = [
        CycleEntry(
          startDate: DateTime(2026, 1, 1),
          endDate: DateTime(2026, 1, 9), // 8 days
        ),
      ];
      final alert = rule.evaluate(cycles, [], null);
      expect(alert, isNotNull);
      expect(alert!.id, equals('prolonged_period'));
    });
  });

  group('HeavyBleedingRule', () {
    final rule = HeavyBleedingRule();

    test('returns null for no logs', () {
      expect(rule.evaluate([], [], null), isNull);
    });

    test('returns null for non-consecutive heavy days', () {
      final logs = [
        PeriodDayLog(cycleId: 1, logDate: DateTime.now().subtract(Duration(days: 4)), flowLevel: FlowLevel.heavy, painLevel: 0),
        PeriodDayLog(cycleId: 1, logDate: DateTime.now().subtract(Duration(days: 2)), flowLevel: FlowLevel.heavy, painLevel: 0),
      ];
      expect(rule.evaluate([], logs, null), isNull);
    });

    test('returns Menorrhagia flag for 3 consecutive heavy days', () {
      final logs = [
        PeriodDayLog(cycleId: 1, logDate: DateTime.now().subtract(Duration(days: 4)), flowLevel: FlowLevel.heavy, painLevel: 0),
        PeriodDayLog(cycleId: 1, logDate: DateTime.now().subtract(Duration(days: 3)), flowLevel: FlowLevel.heavy, painLevel: 0),
        PeriodDayLog(cycleId: 1, logDate: DateTime.now().subtract(Duration(days: 2)), flowLevel: FlowLevel.heavy, painLevel: 0),
      ];
      final alert = rule.evaluate([], logs, null);
      expect(alert, isNotNull);
      expect(alert!.id, equals('heavy_bleeding'));
    });
  });

  group('DysmenorrheaRule', () {
    final rule = DysmenorrheaRule();

    test('returns null for low pain', () {
      final logs = [
        PeriodDayLog(cycleId: 1, logDate: DateTime.now().subtract(Duration(days: 1)), flowLevel: FlowLevel.medium, painLevel: 3),
      ];
      expect(rule.evaluate([], logs, null), isNull);
    });

    test('returns Frequent Severe Pain flag for 3 severe pain logs', () {
      final logs = [
        PeriodDayLog(cycleId: 1, logDate: DateTime.now().subtract(Duration(days: 4)), flowLevel: FlowLevel.medium, painLevel: 8),
        PeriodDayLog(cycleId: 1, logDate: DateTime.now().subtract(Duration(days: 3)), flowLevel: FlowLevel.medium, painLevel: 8),
        PeriodDayLog(cycleId: 1, logDate: DateTime.now().subtract(Duration(days: 2)), flowLevel: FlowLevel.medium, painLevel: 8),
      ];
      final alert = rule.evaluate([], logs, null);
      expect(alert, isNotNull);
      expect(alert!.id, equals('dysmenorrhea'));
    });
  });
}
