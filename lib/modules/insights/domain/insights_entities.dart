
import 'package:equatable/equatable.dart';

// ─────────────────────────────────────────────────────────────────────────────
// ENTITIES — Insights & Reports domain layer
// ─────────────────────────────────────────────────────────────────────────────

class IntelligenceCard extends Equatable {
  const IntelligenceCard({
    required this.cardKey,
    required this.title,
    this.subtitle,
    this.bodyText,
    required this.cardType,
    required this.trackingModes,
    this.phases,
    this.requiresFlags,
    this.excludesFlags,
    this.minCyclesLogged = 0,
    this.priority = 50,
    this.imageAsset,
    this.actionRoute,
    this.isActive = true,
  });

  final String cardKey;
  final String title;
  final String? subtitle;
  final String? bodyText;
  final String cardType;
  final List<String> trackingModes;
  final List<String>? phases;
  final List<String>? requiresFlags;
  final List<String>? excludesFlags;
  final int minCyclesLogged;
  final int priority;
  final String? imageAsset;
  final String? actionRoute;
  final bool isActive;

  @override
  List<Object?> get props => [
        cardKey,
        title,
        subtitle,
        bodyText,
        cardType,
        trackingModes,
        phases,
        requiresFlags,
        excludesFlags,
        minCyclesLogged,
        priority,
        imageAsset,
        actionRoute,
        isActive,
      ];
}

class DashboardCardFeedEntity extends Equatable {
  const DashboardCardFeedEntity({
    required this.feedDate,
    required this.cardKey,
    required this.displayRank,
    required this.section,
    this.dismissed = false,
    this.tapped = false,
    required this.generatedAt,
  });

  final DateTime feedDate;
  final String cardKey;
  final int displayRank;
  final String section;
  final bool dismissed;
  final bool tapped;
  final DateTime generatedAt;

  DashboardCardFeedEntity copyWith({
    DateTime? feedDate,
    String? cardKey,
    int? displayRank,
    String? section,
    bool? dismissed,
    bool? tapped,
    DateTime? generatedAt,
  }) {
    return DashboardCardFeedEntity(
      feedDate: feedDate ?? this.feedDate,
      cardKey: cardKey ?? this.cardKey,
      displayRank: displayRank ?? this.displayRank,
      section: section ?? this.section,
      dismissed: dismissed ?? this.dismissed,
      tapped: tapped ?? this.tapped,
      generatedAt: generatedAt ?? this.generatedAt,
    );
  }

  @override
  List<Object?> get props => [feedDate, cardKey, displayRank, section, dismissed, tapped, generatedAt];
}

class InsightsCacheEntity extends Equatable {
  const InsightsCacheEntity({
    required this.computedAt,
    this.cyclesAnalyzed = 0,
    this.avgCycleLength,
    this.avgPeriodLength,
    this.cycleLengthTrend,
    this.periodLengthTrend,
    this.topSymptomsJson,
    this.symptomPhaseMapJson,
    this.moodDistributionJson,
    this.moodPhaseMapJson,
    this.pmsPatternDetected = false,
    this.pmsPatternText,
    this.irregularCyclesCount = 0,
    this.validUntil,
  });

  final DateTime computedAt;
  final int cyclesAnalyzed;
  final double? avgCycleLength;
  final double? avgPeriodLength;
  final String? cycleLengthTrend;
  final String? periodLengthTrend;
  final String? topSymptomsJson;
  final String? symptomPhaseMapJson;
  final String? moodDistributionJson;
  final String? moodPhaseMapJson;
  final bool pmsPatternDetected;
  final String? pmsPatternText;
  final int irregularCyclesCount;
  final DateTime? validUntil;

  @override
  List<Object?> get props => [
        computedAt,
        cyclesAnalyzed,
        avgCycleLength,
        avgPeriodLength,
        cycleLengthTrend,
        periodLengthTrend,
        topSymptomsJson,
        symptomPhaseMapJson,
        moodDistributionJson,
        moodPhaseMapJson,
        pmsPatternDetected,
        pmsPatternText,
        irregularCyclesCount,
        validUntil,
      ];
}
