import 'education_dao.dart';
import '../domain/education_entities.dart';

/// Repository for the Education Hub module.
/// Fully standalone module, no cross-module dependencies.
class EducationRepository {
  EducationRepository(this._dao);

  final EducationDao _dao;

  /// Retrieves all articles, watching for bookmark updates.
  Stream<List<EducationArticle>> watchAllArticles() => _dao.watchAllArticles();

  /// Retrieves only bookmarked articles.
  Stream<List<EducationArticle>> watchBookmarkedArticles() => _dao.watchBookmarkedArticles();

  /// Toggles the bookmark status of an article.
  Future<void> toggleBookmark(EducationArticle article) async {
    await _dao.toggleBookmark(article.id, article.isBookmarked);
  }

  /// Search articles by query in title or tags.
  Stream<List<EducationArticle>> searchArticles(String query) {
    final lowerQuery = query.toLowerCase();
    return _dao.watchAllArticles().map((list) {
      if (query.isEmpty) return list;
      return list.where((article) {
        final matchesTitle = article.title.toLowerCase().contains(lowerQuery);
        final matchesTags = article.tags.any((tag) => tag.toLowerCase().contains(lowerQuery));
        return matchesTitle || matchesTags;
      }).toList();
    });
  }

  /// Ensure the database has content.
  Future<void> ensureContentAvailable() => _dao.seedInitialContent();
}
