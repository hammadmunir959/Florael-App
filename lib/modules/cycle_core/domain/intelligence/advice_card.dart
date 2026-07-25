import 'package:equatable/equatable.dart';
import '../cycle_entities.dart';
import 'health_alert.dart';

enum AdviceCategory { nutrition, lifestyle, medical, fertility, general }

class AdviceCard extends Equatable {
  const AdviceCard({
    required this.id,
    required this.category,
    required this.title,
    required this.body,
    this.relevantPhase,
    this.ageMin,
    this.ageMax,
    this.priority = AlertSeverity.low,
  });

  final String id;
  final AdviceCategory category;
  final String title;
  final String body;
  final CyclePhase? relevantPhase;
  final int? ageMin;
  final int? ageMax;
  final AlertSeverity priority;

  @override
  List<Object?> get props => [id, category, title, body, relevantPhase, ageMin, ageMax, priority];
}
