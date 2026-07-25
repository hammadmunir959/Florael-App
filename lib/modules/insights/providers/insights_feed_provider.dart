import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:florael/core/di/providers.dart';
import '../data/insights_dao.dart';
import '../domain/insights_entities.dart';
import '../domain/dashboard_feed_generator.dart';
import 'package:florael/modules/cycle_core/presentation/providers/user_profile_provider.dart';
import 'package:florael/modules/cycle_core/presentation/providers/cycle_providers.dart';

final insightsDaoProvider = Provider<InsightsDao>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return InsightsDao(db);
});

final dashboardFeedGeneratorProvider = Provider<DashboardFeedGenerator>((ref) {
  return DashboardFeedGenerator();
});

/// A provider that generates and saves the daily feed if needed, then streams/reads it.
final dailyFeedProvider = FutureProvider<List<DashboardCardFeedEntity>>((ref) async {
  final dao = ref.watch(insightsDaoProvider);
  final generator = ref.watch(dashboardFeedGeneratorProvider);
  
  final profile = ref.watch(userProfileStreamProvider).valueOrNull;
  final prediction = ref.watch(predictionStreamProvider).valueOrNull;
  final currentPhase = ref.watch(currentCyclePhaseProvider);
  
  if (profile == null) return [];

  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  
  // Try to get today's feed from DB first
  final existingFeed = await dao.getFeedForDate(today);
  if (existingFeed.isNotEmpty) {
    // Already generated for today
    return existingFeed;
  }

  // Need to generate feed for today
  final activeCards = await dao.getActiveCards();
  final insightsCache = await dao.getLatestInsightsCache();
  
  final newFeed = generator.generateFeed(
    activeCards: activeCards,
    profile: profile,
    currentPhase: currentPhase,
    prediction: prediction,
    insightsCache: insightsCache,
  );
  
  // Save to DB
  await dao.replaceFeedForDate(today, newFeed);
  
  return newFeed;
});

/// Provider for active cards logic, maps feed items to their card definition
final dashboardCardsProvider = FutureProvider<List<MapEntry<DashboardCardFeedEntity, IntelligenceCard>>>((ref) async {
  final feed = await ref.watch(dailyFeedProvider.future);
  final dao = ref.watch(insightsDaoProvider);
  
  final activeCards = await dao.getActiveCards();
  final cardMap = {for (var card in activeCards) card.cardKey: card};
  
  final result = <MapEntry<DashboardCardFeedEntity, IntelligenceCard>>[];
  for (final item in feed) {
    if (cardMap.containsKey(item.cardKey)) {
      result.add(MapEntry(item, cardMap[item.cardKey]!));
    }
  }
  
  return result;
});
