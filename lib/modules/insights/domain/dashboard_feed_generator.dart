import 'package:florael/modules/cycle_core/domain/cycle_entities.dart';
import 'insights_entities.dart';

class DashboardFeedGenerator {
  /// Generates the dashboard feed items for today based on the active cards and user state.
  List<DashboardCardFeedEntity> generateFeed({
    required List<IntelligenceCard> activeCards,
    required UserProfile profile,
    required CyclePhase currentPhase,
    required PredictionSnapshot? prediction,
    required InsightsCacheEntity? insightsCache,
  }) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final List<DashboardCardFeedEntity> feed = [];

    final trackingMode = profile.trackingMode.name;
    final cyclesLogged = insightsCache?.cyclesAnalyzed ?? 0;
    
    // Convert current phase to string matching the JSON
    final phaseStr = currentPhase.toString().split('.').last;

    for (final card in activeCards) {
      // 1. Check Tracking Mode
      if (!card.trackingModes.contains('all') && !card.trackingModes.contains(trackingMode)) {
        continue;
      }

      // 2. Check Min Cycles Logged
      if (cyclesLogged < card.minCyclesLogged) {
        continue;
      }

      // 3. Check Phases
      if (card.phases != null && card.phases!.isNotEmpty) {
        if (!card.phases!.contains(phaseStr)) {
          continue;
        }
      }

      // 4. Check medical flags (requires)
      bool missingRequiredFlag = false;
      if (card.requiresFlags != null && card.requiresFlags!.isNotEmpty) {
        for (final flag in card.requiresFlags!) {
          if (flag == 'pcos' && !profile.hasPcos) missingRequiredFlag = true;
          if (flag == 'endometriosis' && !profile.hasEndometriosis) missingRequiredFlag = true;
          // Add more flags if needed
        }
      }
      if (missingRequiredFlag) continue;

      // 5. Check medical flags (excludes)
      bool hasExcludedFlag = false;
      if (card.excludesFlags != null && card.excludesFlags!.isNotEmpty) {
        for (final flag in card.excludesFlags!) {
          if (flag == 'hormonal_contraceptive' && profile.isOnHormonalContraceptive) hasExcludedFlag = true;
        }
      }
      if (hasExcludedFlag) continue;

      // 6. Section logic
      // In a real app, logic to categorize cards into insights_today or picked_for_you
      final section = card.priority > 50 ? 'insights_today' : 'picked_for_you';

      feed.add(DashboardCardFeedEntity(
        feedDate: today,
        cardKey: card.cardKey,
        displayRank: card.priority,
        section: section,
        generatedAt: now,
      ));
    }

    // Sort by rank descending (higher priority first)
    feed.sort((a, b) => b.displayRank.compareTo(a.displayRank));

    // Update display rank to be 1, 2, 3...
    for (int i = 0; i < feed.length; i++) {
      feed[i] = feed[i].copyWith(displayRank: i + 1);
    }

    return feed;
  }
}
