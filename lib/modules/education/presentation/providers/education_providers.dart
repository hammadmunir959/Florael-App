import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/di/providers.dart';
import '../../data/education_dao.dart';
import '../../data/education_repository.dart';
import '../../domain/education_entities.dart';

// ─────────────────────────────────────────────────────────────────────────────
// EDUCATION PROVIDERS
// Sourced from PRD §10. Fully isolated.
// ─────────────────────────────────────────────────────────────────────────────

final educationDaoProvider = Provider<EducationDao>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return EducationDao(db);
});

final educationRepositoryProvider = Provider<EducationRepository>((ref) {
  final dao = ref.watch(educationDaoProvider);
  return EducationRepository(dao);
});

/// A future provider to run seeding on startup.
final educationContentInitializationProvider = FutureProvider<void>((ref) async {
  final repo = ref.watch(educationRepositoryProvider);
  await repo.ensureContentAvailable();
});

/// State provider for the active search query.
final educationSearchQueryProvider = StateProvider<String>((ref) => '');

/// Stream of articles, optionally filtered by search.
final articleListProvider = StreamProvider<List<EducationArticle>>((ref) {
  final repo = ref.watch(educationRepositoryProvider);
  final query = ref.watch(educationSearchQueryProvider);
  
  if (query.isEmpty) {
    return repo.watchAllArticles();
  } else {
    return repo.searchArticles(query);
  }
});

/// Stream of bookmarked articles.
final bookmarkedArticlesProvider = StreamProvider<List<EducationArticle>>((ref) {
  final repo = ref.watch(educationRepositoryProvider);
  return repo.watchBookmarkedArticles();
});
