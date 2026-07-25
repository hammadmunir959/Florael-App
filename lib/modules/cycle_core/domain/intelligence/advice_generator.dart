import '../cycle_entities.dart';
import 'advice_card.dart';
import 'health_alert.dart';

class AdviceGenerator {
  List<AdviceCard> generate(CyclePhase phase, UserProfile? profile, List<CycleEntry> cycles) {
    final cards = <AdviceCard>[];
    
    // Bootstrap
    if (cycles.length == 1) {
      cards.add(const AdviceCard(
        id: 'bootstrap_info',
        category: AdviceCategory.general,
        title: 'Learning Your Cycle',
        body: 'We\'re using typical cycle averages for now. Your predictions will get more accurate as you log more cycles.',
        priority: AlertSeverity.low,
      ));
    }

    // Teen
    if (profile?.ageInYears != null && profile!.ageInYears! < 20 && cycles.length >= 2) {
      cards.add(const AdviceCard(
        id: 'teen_irregularity',
        category: AdviceCategory.medical,
        title: 'Cycle Regulation',
        body: 'Cycles during teen years can take 2–3 years to regulate. This is normal.',
        priority: AlertSeverity.low,
      ));
    }

    // PCOS
    if (profile?.hasPcos == true) {
      cards.add(const AdviceCard(
        id: 'pcos_advice',
        category: AdviceCategory.lifestyle,
        title: 'Managing PCOS',
        body: 'With PCOS, gentle cardio and a low-glycemic diet may help regulate your cycle.',
        priority: AlertSeverity.medium,
      ));
    }

    // Goal-driven Phase specific advice
    final mode = profile?.trackingMode ?? TrackingMode.justTracking;

    if (mode == TrackingMode.tryingToConceive) {
      if (phase == CyclePhase.ovulation) {
        cards.add(const AdviceCard(
          id: 'ttc_ovulation',
          category: AdviceCategory.fertility,
          title: 'Peak Fertility Window 🥚',
          body: 'Your ovulation window is open. This is your highest chance to conceive. Track BBT and cervical mucus for accuracy.',
          relevantPhase: CyclePhase.ovulation,
          priority: AlertSeverity.high,
        ));
      } else if (phase == CyclePhase.follicular) {
        cards.add(const AdviceCard(
          id: 'ttc_follicular',
          category: AdviceCategory.nutrition,
          title: 'Preparing for Ovulation 🌱',
          body: 'Focus on Vitamin E and Omega-3s to improve egg quality as you approach your fertile window.',
          relevantPhase: CyclePhase.follicular,
        ));
      }
    } else if (mode == TrackingMode.avoidPregnancy) {
      if (phase == CyclePhase.ovulation) {
        cards.add(const AdviceCard(
          id: 'avoid_ovulation',
          category: AdviceCategory.medical,
          title: 'High Pregnancy Risk ⚠️',
          body: 'You are in your fertile window. If you are avoiding pregnancy, use a barrier method or abstain.',
          relevantPhase: CyclePhase.ovulation,
          priority: AlertSeverity.high,
        ));
      } else if (phase == CyclePhase.luteal) {
        cards.add(const AdviceCard(
          id: 'avoid_luteal',
          category: AdviceCategory.general,
          title: 'Safe Window Starting 🛡️',
          body: 'Ovulation has passed. The risk of pregnancy drops significantly in this phase.',
          relevantPhase: CyclePhase.luteal,
        ));
      }
    } else {
      // Just Tracking
      if (phase == CyclePhase.luteal) {
        cards.add(const AdviceCard(
          id: 'luteal_fatigue',
          category: AdviceCategory.nutrition,
          title: 'PMS Preparation 🌩️',
          body: 'You may feel more fatigued or bloated soon. Reduce sodium and hydrate well.',
          relevantPhase: CyclePhase.luteal,
        ));
      } else if (phase == CyclePhase.menstruation) {
        cards.add(const AdviceCard(
          id: 'menstruation_rest',
          category: AdviceCategory.lifestyle,
          title: 'Rest & Recover 🩸',
          body: 'Energy levels are at their lowest. Prioritize restorative rest and gentle stretching.',
          relevantPhase: CyclePhase.menstruation,
        ));
      }
    }
    
    // Sort cards by severity (high > medium > low > null)
    cards.sort((a, b) {
      final aLevel = a.priority.index;
      final bLevel = b.priority.index;
      return bLevel.compareTo(aLevel);
    });
    
    return cards;
  }
}
