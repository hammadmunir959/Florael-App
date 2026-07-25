import 'dart:convert';
import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../domain/insights_entities.dart';

part 'insights_dao.g.dart';

@DriftAccessor(tables: [IntelligenceCards, DashboardCardFeed, InsightsCache])
class InsightsDao extends DatabaseAccessor<AppDatabase> with _$InsightsDaoMixin {
  InsightsDao(super.db);

  // ── Intelligence Cards ──────────────────────────────────────────────────

  Future<void> seedIntelligenceCards(List<IntelligenceCard> cards) async {
    await batch((batch) {
      batch.insertAllOnConflictUpdate(
        intelligenceCards,
        cards.map(_cardToCompanion).toList(),
      );
    });
  }

  Future<List<IntelligenceCard>> getActiveCards() async {
    final rows = await (select(intelligenceCards)
          ..where((t) => t.isActive.equals(true)))
        .get();
    return rows.map(_mapCardToDomain).toList();
  }

  // ── Dashboard Card Feed ─────────────────────────────────────────────────

  Future<List<DashboardCardFeedEntity>> getFeedForDate(DateTime date) async {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    final rows = await (select(dashboardCardFeed)
          ..where((t) => t.feedDate.equals(normalizedDate) & t.dismissed.equals(false))
          ..orderBy([(t) => OrderingTerm(expression: t.displayRank, mode: OrderingMode.asc)]))
        .get();
    
    return rows.map(_mapFeedToDomain).toList();
  }

  Future<void> updateFeedItem(DashboardCardFeedEntity feedItem) async {
    final normalizedDate = DateTime(feedItem.feedDate.year, feedItem.feedDate.month, feedItem.feedDate.day);
    await into(dashboardCardFeed).insertOnConflictUpdate(
      DashboardCardFeedCompanion(
        feedDate: Value(normalizedDate),
        cardKey: Value(feedItem.cardKey),
        displayRank: Value(feedItem.displayRank),
        section: Value(feedItem.section),
        dismissed: Value(feedItem.dismissed),
        tapped: Value(feedItem.tapped),
        generatedAt: Value(feedItem.generatedAt),
      ),
    );
  }
  
  Future<void> replaceFeedForDate(DateTime date, List<DashboardCardFeedEntity> items) async {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    await transaction(() async {
      await (delete(dashboardCardFeed)..where((t) => t.feedDate.equals(normalizedDate))).go();
      await batch((batch) {
        batch.insertAll(
          dashboardCardFeed,
          items.map((i) => DashboardCardFeedCompanion(
            feedDate: Value(normalizedDate),
            cardKey: Value(i.cardKey),
            displayRank: Value(i.displayRank),
            section: Value(i.section),
            dismissed: Value(i.dismissed),
            tapped: Value(i.tapped),
            generatedAt: Value(i.generatedAt),
          )).toList()
        );
      });
    });
  }

  // ── Insights Cache ───────────────────────────────────────────────────────

  Future<InsightsCacheEntity?> getLatestInsightsCache() async {
    final row = await (select(insightsCache)..where((t) => t.id.equals(1)))
        .getSingleOrNull();
    if (row == null) return null;
    return _mapCacheToDomain(row);
  }

  /// Saves insights as a singleton row (id = 1).
  /// Using upsert prevents unbounded cache growth — only one row ever exists.
  Future<void> saveInsightsCache(InsightsCacheEntity cache) async {
    await into(insightsCache).insertOnConflictUpdate(
      InsightsCacheCompanion(
        id: const Value(1),
        computedAt: Value(cache.computedAt),
        cyclesAnalyzed: Value(cache.cyclesAnalyzed),
        avgCycleLength: Value(cache.avgCycleLength),
        avgPeriodLength: Value(cache.avgPeriodLength),
        cycleLengthTrend: Value(cache.cycleLengthTrend),
        periodLengthTrend: Value(cache.periodLengthTrend),
        topSymptomsJson: Value(cache.topSymptomsJson),
        symptomPhaseMapJson: Value(cache.symptomPhaseMapJson),
        moodDistributionJson: Value(cache.moodDistributionJson),
        moodPhaseMapJson: Value(cache.moodPhaseMapJson),
        pmsPatternDetected: Value(cache.pmsPatternDetected),
        pmsPatternText: Value(cache.pmsPatternText),
        irregularCyclesCount: Value(cache.irregularCyclesCount),
        validUntil: Value(cache.validUntil),
      ),
    );
  }

  // ── Mappers ──────────────────────────────────────────────────────────────

  IntelligenceCardsCompanion _cardToCompanion(IntelligenceCard card) {
    return IntelligenceCardsCompanion.insert(
      cardKey: card.cardKey,
      title: card.title,
      subtitle: Value(card.subtitle),
      bodyText: Value(card.bodyText),
      cardType: card.cardType,
      trackingModes: jsonEncode(card.trackingModes),
      phases: Value(card.phases != null ? jsonEncode(card.phases) : null),
      requiresFlags: Value(card.requiresFlags != null ? jsonEncode(card.requiresFlags) : null),
      excludesFlags: Value(card.excludesFlags != null ? jsonEncode(card.excludesFlags) : null),
      minCyclesLogged: Value(card.minCyclesLogged),
      priority: Value(card.priority),
      imageAsset: Value(card.imageAsset),
      actionRoute: Value(card.actionRoute),
      isActive: Value(card.isActive),
    );
  }

  IntelligenceCard _mapCardToDomain(IntelligenceCardData row) {
    return IntelligenceCard(
      cardKey: row.cardKey,
      title: row.title,
      subtitle: row.subtitle,
      bodyText: row.bodyText,
      cardType: row.cardType,
      trackingModes: _parseStringList(row.trackingModes),
      phases: row.phases != null ? _parseStringList(row.phases!) : null,
      requiresFlags: row.requiresFlags != null ? _parseStringList(row.requiresFlags!) : null,
      excludesFlags: row.excludesFlags != null ? _parseStringList(row.excludesFlags!) : null,
      minCyclesLogged: row.minCyclesLogged,
      priority: row.priority,
      imageAsset: row.imageAsset,
      actionRoute: row.actionRoute,
      isActive: row.isActive,
    );
  }

  DashboardCardFeedEntity _mapFeedToDomain(DashboardCardFeedData row) {
    return DashboardCardFeedEntity(
      feedDate: row.feedDate,
      cardKey: row.cardKey,
      displayRank: row.displayRank,
      section: row.section,
      dismissed: row.dismissed,
      tapped: row.tapped,
      generatedAt: row.generatedAt,
    );
  }

  InsightsCacheEntity _mapCacheToDomain(InsightsCacheData row) {
    return InsightsCacheEntity(
      computedAt: row.computedAt,
      cyclesAnalyzed: row.cyclesAnalyzed,
      avgCycleLength: row.avgCycleLength,
      avgPeriodLength: row.avgPeriodLength,
      cycleLengthTrend: row.cycleLengthTrend,
      periodLengthTrend: row.periodLengthTrend,
      topSymptomsJson: row.topSymptomsJson,
      symptomPhaseMapJson: row.symptomPhaseMapJson,
      moodDistributionJson: row.moodDistributionJson,
      moodPhaseMapJson: row.moodPhaseMapJson,
      pmsPatternDetected: row.pmsPatternDetected,
      pmsPatternText: row.pmsPatternText,
      irregularCyclesCount: row.irregularCyclesCount,
      validUntil: row.validUntil,
    );
  }

  List<String> _parseStringList(String jsonStr) {
    try {
      final List<dynamic> list = jsonDecode(jsonStr);
      return list.map((e) => e.toString()).toList();
    } catch (_) {
      return [];
    }
  }
}
