import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../domain/education_entities.dart';
import 'education_articles_seed.dart';

part 'education_dao.g.dart';

@DriftAccessor(tables: [Articles, Bookmarks])
class EducationDao extends DatabaseAccessor<AppDatabase> with _$EducationDaoMixin {
  EducationDao(super.db);

  EducationArticle _fromRow(Article row, bool isBookmarked) {
    return EducationArticle(
      id: row.id,
      title: row.title,
      category: row.category ?? 'General',
      content: row.content ?? '',
      tags: row.tags?.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList() ?? [],
      readingTimeMinutes: row.readingTimeMinutes,
      isBookmarked: isBookmarked,
    );
  }

  /// Watch all articles, optionally checking bookmarks
  Stream<List<EducationArticle>> watchAllArticles() {
    final query = select(articles).join([
      leftOuterJoin(bookmarks, bookmarks.articleId.equalsExp(articles.id)),
    ]);

    return query.watch().map((rows) {
      return rows.map((row) {
        final articleRow = row.readTable(articles);
        final bookmarkRow = row.readTableOrNull(bookmarks);
        return _fromRow(articleRow, bookmarkRow != null);
      }).toList();
    });
  }

  /// Watch only bookmarked articles
  Stream<List<EducationArticle>> watchBookmarkedArticles() {
    final query = select(articles).join([
      innerJoin(bookmarks, bookmarks.articleId.equalsExp(articles.id)),
    ]);

    return query.watch().map((rows) {
      return rows.map((row) {
        final articleRow = row.readTable(articles);
        return _fromRow(articleRow, true);
      }).toList();
    });
  }

  /// Toggle bookmark status
  Future<void> toggleBookmark(int articleId, bool isBookmarked) async {
    if (isBookmarked) {
      // Remove bookmark
      await (delete(bookmarks)..where((t) => t.articleId.equals(articleId))).go();
    } else {
      // Add bookmark
      await into(bookmarks).insert(BookmarksCompanion.insert(articleId: articleId));
    }
  }

  /// Seed initial articles if table is empty or missing new articles
  Future<void> seedInitialContent() async {
    final existingTitles = (await select(articles).get()).map((e) => e.title).toSet();

    final newArticles = seededArticles.where((a) => !existingTitles.contains(a.title.value)).toList();

    if (newArticles.isNotEmpty) {
      await batch((batch) {
        batch.insertAll(articles, newArticles);
      });
    }
  }
}
