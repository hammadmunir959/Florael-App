import '../cycle_entities.dart';
import 'health_alert.dart';

abstract class MedicalRule {
  /// Returns a HealthAlert if an anomaly is detected, or null if healthy.
  HealthAlert? evaluate(List<CycleEntry> cycles, List<PeriodDayLog> periodLogs, UserProfile? profile);
}

class ShortCycleRule implements MedicalRule {
  @override
  HealthAlert? evaluate(List<CycleEntry> cycles, List<PeriodDayLog> periodLogs, UserProfile? profile) {
    if (cycles.length < 3) return null;
    
    // Check if the last 2 cycles were both < 21 days
    int shortCycles = 0;
    for (int i = cycles.length - 3; i < cycles.length - 1; i++) {
      final days = cycles[i + 1].startDate.difference(cycles[i].startDate).inDays;
      if (days < 21 && days > 0) shortCycles++;
    }

    if (shortCycles >= 2) {
      return const HealthAlert(
        id: 'short_cycle',
        title: 'Polymenorrhea Flag',
        description: 'Your cycle has been consistently shorter than 21 days.',
        advice: 'Short cycles can be caused by stress, intense exercise, or thyroid issues. Consider consulting a doctor if this persists.',
        severity: AlertSeverity.medium,
      );
    }
    return null;
  }
}

class LongCycleRule implements MedicalRule {
  @override
  HealthAlert? evaluate(List<CycleEntry> cycles, List<PeriodDayLog> periodLogs, UserProfile? profile) {
    if (cycles.length < 3) return null;
    
    int longCycles = 0;
    for (int i = cycles.length - 3; i < cycles.length - 1; i++) {
      final days = cycles[i + 1].startDate.difference(cycles[i].startDate).inDays;
      if (days > 35) longCycles++;
    }

    if (longCycles >= 2) {
      return const HealthAlert(
        id: 'long_cycle',
        title: 'Oligomenorrhea Flag',
        description: 'Your cycle is frequently longer than 35 days.',
        advice: 'Consistently long cycles can be a sign of PCOS or hormonal imbalances. A quick checkup with an OBGYN is recommended.',
        severity: AlertSeverity.medium,
        relatedArticleId: 'pcos_endo_101', // Example article
      );
    }
    return null;
  }
}

class ProlongedMenstruationRule implements MedicalRule {
  @override
  HealthAlert? evaluate(List<CycleEntry> cycles, List<PeriodDayLog> periodLogs, UserProfile? profile) {
    if (cycles.isEmpty) return null;
    
    // Check the most recent completed period
    final lastCycle = cycles.last;
    final length = lastCycle.periodLengthDays;
    
    if (length != null && length > 7) {
      return const HealthAlert(
        id: 'prolonged_period',
        title: 'Prolonged Menstruation',
        description: 'Your latest period lasted longer than 7 days.',
        advice: 'Bleeding for more than a week can lead to fatigue and iron deficiency. If this is unusual for you, speak with a doctor.',
        severity: AlertSeverity.high,
      );
    }
    return null;
  }
}

class HeavyBleedingRule implements MedicalRule {
  @override
  HealthAlert? evaluate(List<CycleEntry> cycles, List<PeriodDayLog> periodLogs, UserProfile? profile) {
    if (periodLogs.isEmpty) return null;
    
    final sortedLogs = List<PeriodDayLog>.from(periodLogs)..sort((a, b) => a.logDate.compareTo(b.logDate));
    
    int consecutiveHeavy = 0;
    DateTime? lastHeavyDate;
    
    for (final log in sortedLogs) {
      if (log.flowLevel == FlowLevel.heavy) {
        if (lastHeavyDate == null || log.logDate.difference(lastHeavyDate).inDays <= 1) {
          consecutiveHeavy++;
        } else {
          consecutiveHeavy = 1;
        }
        lastHeavyDate = log.logDate;
        
        if (consecutiveHeavy >= 3) {
          if (DateTime.now().difference(log.logDate).inDays <= 30) {
            return const HealthAlert(
              id: 'heavy_bleeding',
              title: 'Menorrhagia Flag (Heavy Flow)',
              description: 'You have logged 3 or more consecutive days of heavy bleeding recently.',
              advice: 'Excessive bleeding can lead to anemia. Ensure you are getting enough iron and consult a doctor if you feel weak or dizzy.',
              severity: AlertSeverity.high,
              relatedArticleId: 'pcos_endo_101',
            );
          }
        }
      } else {
        consecutiveHeavy = 0;
        lastHeavyDate = null;
      }
    }
    return null;
  }
}

class DysmenorrheaRule implements MedicalRule {
  @override
  HealthAlert? evaluate(List<CycleEntry> cycles, List<PeriodDayLog> periodLogs, UserProfile? profile) {
    if (periodLogs.isEmpty) return null;
    
    final sortedLogs = List<PeriodDayLog>.from(periodLogs)..sort((a, b) => a.logDate.compareTo(b.logDate));
    int recentSeverePainCount = 0;
    
    for (final log in sortedLogs) {
      // Look at logs within the last 30 days
      if (DateTime.now().difference(log.logDate).inDays <= 30) {
         if (log.painLevel != null && log.painLevel! >= 7) { 
            recentSeverePainCount++;
         }
      }
    }
    
    if (recentSeverePainCount >= 3) {
      return const HealthAlert(
        id: 'dysmenorrhea',
        title: 'Frequent Severe Pain',
        description: 'You have reported significant cramps frequently during this cycle.',
        advice: 'While some pain is normal, debilitating pain is not. This could be a sign of endometriosis. Please discuss this with a healthcare professional.',
        severity: AlertSeverity.high,
        relatedArticleId: 'pcos_endo_101',
      );
    }
    return null;
  }
}
