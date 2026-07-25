import 'package:equatable/equatable.dart';

// ─────────────────────────────────────────────────────────────────────────────
// ENTITIES — Education Hub domain layer
// Sourced from PRD §10 (ED-01 to ED-07)
// ─────────────────────────────────────────────────────────────────────────────

/// Represents an educational article in the Hub.
class EducationArticle extends Equatable {
  const EducationArticle({
    required this.id,
    required this.title,
    required this.category,
    required this.content,
    required this.tags,
    required this.readingTimeMinutes,
    this.isBookmarked = false,
  });

  final int id;
  final String title;
  final String category;
  final String content;
  final List<String> tags;
  final int readingTimeMinutes;
  
  /// Transient field indicating if the user has bookmarked this article.
  final bool isBookmarked;

  EducationArticle copyWith({
    bool? isBookmarked,
  }) {
    return EducationArticle(
      id: id,
      title: title,
      category: category,
      content: content,
      tags: tags,
      readingTimeMinutes: readingTimeMinutes,
      isBookmarked: isBookmarked ?? this.isBookmarked,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        category,
        content,
        tags,
        readingTimeMinutes,
        isBookmarked,
      ];
}
