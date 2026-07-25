import '../cycle_entities.dart';
import 'health_alert.dart';
import 'medical_rules.dart';

class AgeAdjustedCycleLengthRule implements MedicalRule {
  @override
  HealthAlert? evaluate(List<CycleEntry> cycles, List<PeriodDayLog> periodLogs, UserProfile? profile) {
    if (cycles.length < 3) return null;
    final age = profile?.ageInYears;
    if (age == null) return null;
    
    int shortCycles = 0;
    int longCycles = 0;
    for (int i = cycles.length - 3; i < cycles.length - 1; i++) {
      final days = cycles[i + 1].startDate.difference(cycles[i].startDate).inDays;
      if (days > 0) {
        if (age < 20) {
          if (days < 21) shortCycles++;
          if (days > 45) longCycles++;
        } else if (age >= 40) {
          if (days < 21) shortCycles++;
          if (days > 40) longCycles++;
        } else {
          if (days < 21) shortCycles++;
          if (days > 35) longCycles++;
        }
      }
    }
    
    if (shortCycles >= 2 || longCycles >= 2) {
      String adviceContext = switch (age) {
        < 20 => 'Teen cycles can be irregular for the first 2 years.',
        >= 40 => 'Cycle changes in your 40s are common as hormones shift.',
        _ => 'A typical adult cycle is 21–35 days.',
      };
      
      return HealthAlert(
        id: 'age_adjusted_cycle_length',
        title: 'Cycle Length Variation',
        description: 'Your recent cycles fall outside typical lengths for your age group.',
        advice: adviceContext,
        severity: AlertSeverity.medium,
      );
    }
    return null;
  }
}

class PcosContextRule implements MedicalRule {
  @override
  HealthAlert? evaluate(List<CycleEntry> cycles, List<PeriodDayLog> periodLogs, UserProfile? profile) {
    if (profile?.hasPcos == true) {
       // if cycles are long (>35)
       int longCycles = 0;
       for (int i = cycles.length - 3 >= 0 ? cycles.length - 3 : 0; i < cycles.length - 1; i++) {
         final days = cycles[i + 1].startDate.difference(cycles[i].startDate).inDays;
         if (days > 35) longCycles++;
       }
       if (longCycles >= 2) {
         return const HealthAlert(
           id: 'pcos_long_cycle',
           title: 'PCOS and Cycle Length',
           description: 'Your cycle is frequently longer than 35 days, which is common with PCOS.',
           advice: 'Consult your doctor for a tailored approach to managing your PCOS symptoms.',
           severity: AlertSeverity.medium,
         );
       }
    }
    return null;
  }
}

class HormonalContraceptiveContextRule implements MedicalRule {
  @override
  HealthAlert? evaluate(List<CycleEntry> cycles, List<PeriodDayLog> periodLogs, UserProfile? profile) {
    // If on hormonal contraceptive, suppress or adjust alerts
    if (profile?.isOnHormonalContraceptive == true) {
      // In a real app, this might suppress "no ovulation" or "irregular" alerts
    }
    return null;
  }
}
