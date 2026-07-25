import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/spacing.dart';
import '../../domain/cycle_entities.dart';
import '../providers/cycle_providers.dart';
import '../providers/intelligence_provider.dart';
import '../../domain/intelligence/health_alert.dart';
import '../../domain/intelligence/advice_card.dart';
import 'package:florael/app/presentation/screens/daily_checkin_screen.dart';
import '../providers/user_profile_provider.dart';

import '../widgets/dashboard/dashboard_hero.dart';
import '../widgets/dashboard/weekly_calendar_strip.dart';
import '../widgets/dashboard/quick_action_row.dart';
import '../widgets/dashboard/daily_metrics_summary.dart';

import '../../../insights/providers/insights_feed_provider.dart';
import '../../../insights/presentation/widgets/insight_card_widget.dart';

/// Home Dashboard screen — design.md §8.1, wireframe §10.1
/// Shows cycle wheel, today's summary card, stat chips, and recent log preview.
class HomeDashboardScreen extends ConsumerWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cyclesAsync = ref.watch(cycleListProvider);
    final predictionAsync = ref.watch(predictionStreamProvider);
    final cycleDay = ref.watch(currentCycleDayProvider);
    final phase = ref.watch(currentCyclePhaseProvider);
    final reportAsync = ref.watch(intelligenceReportProvider);
    final dashboardCardsAsync = ref.watch(dashboardCardsProvider);
    final profileAsync = ref.watch(userProfileStreamProvider);
    final isDismissed = ref.watch(irregularCardDismissedProvider);
    final irregular = ref.watch(irregularCycleFlagProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final bg = isDark ? AppColors.bgPrimaryDark : AppColors.bgPrimaryLight;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final surfaceColor = isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;
    final borderColor = isDark ? AppColors.borderSubtleDark : AppColors.borderSubtleLight;
    final accentColor = isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight;

    final bgGradient = _getPhaseGradient(phase, isDark);
    final profile = profileAsync.valueOrNull;
    final trackingMode = profile?.trackingMode.name ?? TrackingMode.justTracking.name;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(gradient: bgGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: cyclesAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Error: ${e.toString()}')),
          data: (cycles) {
            final prediction = predictionAsync.valueOrNull;

            return RefreshIndicator(
              onRefresh: () async => ref.invalidate(cycleListProvider),
              child: CustomScrollView(
                slivers: [
                  SliverSafeArea(
                    bottom: false,
                    sliver: SliverToBoxAdapter(
                      child: WeeklyCalendarStrip(
                        selectedDate: DateTime.now(),
                        prediction: prediction,
                        onDateSelected: (date) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => DailyCheckInScreen(date: date)),
                          );
                        },
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: 380, // Hero section height
                      child: DashboardHeroWidget(
                        trackingMode: trackingMode,
                        phase: phase,
                        cycleDay: cycleDay,
                        prediction: prediction,
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Container(
                      decoration: BoxDecoration(
                        color: bg,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(32),
                          topRight: Radius.circular(32),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 16),
                          QuickActionRow(trackingMode: trackingMode),
                          
                          // Rest of dashboard scrollable content
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.screenPadding,
                              vertical: AppSpacing.s16,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                if (irregular && !isDismissed) ...[
                                  _IrregularCard(
                                    borderColor: borderColor,
                                    textSecondary: textSecondary,
                                    onDismiss: () => ref
                                        .read(irregularCardDismissedProvider.notifier)
                                        .state = true,
                                  ),
                                  const SizedBox(height: AppSpacing.s16),
                                ],

                                // Daily Card Feed (Insights Today & Picked For You)
                                dashboardCardsAsync.when(
                                  loading: () => const Center(child: CircularProgressIndicator()),
                                  error: (err, _) => Center(child: Text('Error loading feed: ${err.toString()}')),
                                  data: (feedItems) {
                                    if (feedItems.isEmpty) return const SizedBox.shrink();
                                    
                                    final insightsToday = feedItems.where((e) => e.key.section == 'insights_today').toList();
                                    final pickedForYou = feedItems.where((e) => e.key.section == 'picked_for_you').toList();
                                    
                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        if (insightsToday.isNotEmpty) ...[
                                          Padding(
                                            padding: const EdgeInsets.only(bottom: AppSpacing.s16, left: AppSpacing.s8),
                                            child: Text('My daily insights', style: AppTypography.h2(textPrimary)),
                                          ),
                                          SizedBox(
                                            height: 140,
                                            child: ListView.builder(
                                              scrollDirection: Axis.horizontal,
                                              itemCount: insightsToday.length,
                                              itemBuilder: (context, index) {
                                                return InsightCardWidget(
                                                  feedItem: insightsToday[index].key,
                                                  card: insightsToday[index].value,
                                                );
                                              },
                                            ),
                                          ),
                                          const SizedBox(height: AppSpacing.s24),
                                        ],
                                        if (pickedForYou.isNotEmpty) ...[
                                          Padding(
                                            padding: const EdgeInsets.only(bottom: AppSpacing.s16, left: AppSpacing.s8),
                                            child: Text('Picked for you', style: AppTypography.h2(textPrimary)),
                                          ),
                                          ...pickedForYou.map((item) => Padding(
                                            padding: const EdgeInsets.only(bottom: AppSpacing.s16),
                                            child: InsightCardWidget(
                                              feedItem: item.key,
                                              card: item.value,
                                              isFullWidth: true,
                                            ),
                                          )),
                                          const SizedBox(height: AppSpacing.s8),
                                        ],
                                      ],
                                    );
                                  },
                                ),

                                // Medical Intelligence Report (from old module)
                                reportAsync.when(
                                  loading: () => const SizedBox.shrink(),
                                  error: (err, _) => const SizedBox.shrink(),
                                  data: (report) {
                                    if (report.healthAlerts.isEmpty && report.lifestyleAdvice.isEmpty) {
                                      return const SizedBox.shrink();
                                    }
                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        if (report.healthAlerts.isNotEmpty)
                                          Padding(
                                            padding: const EdgeInsets.only(bottom: AppSpacing.s16, left: AppSpacing.s8),
                                            child: Text('Medical Alerts', style: AppTypography.h2(textPrimary).copyWith(color: Colors.red)),
                                          ),
                                        ...report.healthAlerts.map((alert) => Padding(
                                          padding: const EdgeInsets.only(bottom: AppSpacing.s16),
                                          child: _HealthAlertCard(
                                            alert: alert,
                                            surfaceColor: surfaceColor,
                                            borderColor: borderColor,
                                          ),
                                        )),
                                        ...report.lifestyleAdvice.map((card) => Padding(
                                          padding: const EdgeInsets.only(bottom: AppSpacing.s16),
                                          child: _AdviceCardWidget(
                                            card: card,
                                            surfaceColor: surfaceColor,
                                            borderColor: borderColor,
                                            textPrimary: textPrimary,
                                            textSecondary: textSecondary,
                                            accentColor: accentColor,
                                          ),
                                        )),
                                      ],
                                    );
                                  },
                                ),

                                const SizedBox(height: AppSpacing.s24),
                                const DailyMetricsSummary(),
                                const SizedBox(height: AppSpacing.s24),
                                
                                const SizedBox(height: 80),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  LinearGradient _getPhaseGradient(CyclePhase phase, bool isDark) {
    if (isDark) {
      switch (phase) {
        case CyclePhase.menstruation:
          return const LinearGradient(colors: [PhaseColors.menstruatingDarkTop, PhaseColors.menstruatingDarkBottom], begin: Alignment.topCenter, end: Alignment.bottomCenter);
        case CyclePhase.follicular:
          return const LinearGradient(colors: [PhaseColors.follicularDarkTop, PhaseColors.follicularDarkBottom], begin: Alignment.topCenter, end: Alignment.bottomCenter);
        case CyclePhase.ovulation:
          return const LinearGradient(colors: [PhaseColors.ovulationDarkTop, PhaseColors.ovulationDarkBottom], begin: Alignment.topCenter, end: Alignment.bottomCenter);
        case CyclePhase.luteal:
          return const LinearGradient(colors: [PhaseColors.lutealDarkTop, PhaseColors.lutealDarkBottom], begin: Alignment.topCenter, end: Alignment.bottomCenter);
        case CyclePhase.unknown:
          return const LinearGradient(colors: [PhaseColors.unknownDarkTop, PhaseColors.unknownDarkBottom], begin: Alignment.topCenter, end: Alignment.bottomCenter);
      }
    } else {
      switch (phase) {
        case CyclePhase.menstruation:
          return const LinearGradient(colors: [PhaseColors.menstruatingLightTop, PhaseColors.menstruatingLightBottom], begin: Alignment.topCenter, end: Alignment.bottomCenter);
        case CyclePhase.follicular:
          return const LinearGradient(colors: [PhaseColors.follicularLightTop, PhaseColors.follicularLightBottom], begin: Alignment.topCenter, end: Alignment.bottomCenter);
        case CyclePhase.ovulation:
          return const LinearGradient(colors: [PhaseColors.ovulationLightTop, PhaseColors.ovulationLightBottom], begin: Alignment.topCenter, end: Alignment.bottomCenter);
        case CyclePhase.luteal:
          return const LinearGradient(colors: [PhaseColors.lutealLightTop, PhaseColors.lutealLightBottom], begin: Alignment.topCenter, end: Alignment.bottomCenter);
        case CyclePhase.unknown:
          return const LinearGradient(colors: [PhaseColors.unknownLightTop, PhaseColors.unknownLightBottom], begin: Alignment.topCenter, end: Alignment.bottomCenter);
      }
    }
  }
}

// Dead widgets removed: _SummaryCard, _StatChipsRow, _Chip, _PredictionsCard
// None of these were referenced in the build() method.

class _IrregularCard extends StatelessWidget {
  const _IrregularCard({
    required this.borderColor,
    required this.textSecondary,
    required this.onDismiss,
  });

  final Color borderColor, textSecondary;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8E1), // soft amber, not alarming (design §8.1)
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFFFE082)),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, color: Color(0xFFF9A825), size: 20),
          const SizedBox(width: AppSpacing.s12),
          Expanded(
            child: Text(
              'Your cycles seem a bit irregular. Want to log symptoms?',
              style: AppTypography.bodySmall(const Color(0xFF6D4C00)),
            ),
          ),
          IconButton(
            onPressed: onDismiss,
            icon: const Icon(Icons.close, size: 16, color: Color(0xFF6D4C00)),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }
}


class _HealthAlertCard extends StatelessWidget {
  const _HealthAlertCard({
    required this.alert,
    required this.surfaceColor,
    required this.borderColor,
  });

  final HealthAlert alert;
  final Color surfaceColor, borderColor;

  @override
  Widget build(BuildContext context) {
    final color = alert.severity == AlertSeverity.high 
        ? Colors.red.shade100 
        : Colors.orange.shade100;
    final iconColor = alert.severity == AlertSeverity.high 
        ? Colors.red 
        : Colors.orange;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: iconColor),
              const SizedBox(width: 8),
              Text(alert.title, style: AppTypography.h2(Colors.black87)),
            ],
          ),
          const SizedBox(height: 8),
          Text(alert.description, style: AppTypography.bodySmall(Colors.black54)),
          const SizedBox(height: 8),
          Text(alert.advice, style: AppTypography.bodySmall(Colors.black87)),
        ],
      ),
    );
  }
}

class _AdviceCardWidget extends StatelessWidget {
  const _AdviceCardWidget({
    required this.card,
    required this.surfaceColor,
    required this.borderColor,
    required this.textPrimary,
    required this.textSecondary,
    required this.accentColor,
  });

  final AdviceCard card;
  final Color surfaceColor, borderColor, textPrimary, textSecondary, accentColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lightbulb_outline, color: accentColor),
              const SizedBox(width: 8),
              Expanded(child: Text(card.title, style: AppTypography.h2(textPrimary))),
            ],
          ),
          const SizedBox(height: 8),
          Text(card.body, style: AppTypography.bodySmall(textSecondary)),
        ],
      ),
    );
  }
}

// _ConfidenceBadge removed — was only used by the deleted _PredictionsCard widget.

