import 'package:equatable/equatable.dart';
import 'health_alert.dart';
import 'advice_card.dart';

class IntelligenceReport extends Equatable {
  const IntelligenceReport({
    required this.healthAlerts,
    required this.lifestyleAdvice,
    required this.cycleInsights,
    required this.predictionAdjustments,
    required this.nextEventSummary,
  });

  final List<HealthAlert> healthAlerts;
  final List<AdviceCard> lifestyleAdvice;
  final List<String> cycleInsights;
  final List<String> predictionAdjustments;
  final String nextEventSummary;

  @override
  List<Object?> get props => [healthAlerts, lifestyleAdvice, cycleInsights, predictionAdjustments, nextEventSummary];
}
