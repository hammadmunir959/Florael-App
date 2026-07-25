import 'package:equatable/equatable.dart';

enum AlertSeverity { low, medium, high }

class HealthAlert extends Equatable {
  const HealthAlert({
    required this.id,
    required this.title,
    required this.description,
    required this.advice,
    required this.severity,
    this.relatedArticleId,
  });

  final String id;
  final String title;
  final String description;
  final String advice;
  final AlertSeverity severity;
  final String? relatedArticleId;

  @override
  List<Object?> get props => [id, title, description, advice, severity, relatedArticleId];
}
