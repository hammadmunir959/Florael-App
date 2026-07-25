import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/spacing.dart';
import '../../../cycle_core/presentation/providers/cycle_providers.dart';
import '../../../cycle_core/presentation/providers/period_log_provider.dart';
import '../../../settings/domain/settings_actions_service.dart';

class CycleLengthChartWidget extends ConsumerWidget {
  const CycleLengthChartWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cyclesAsync = ref.watch(cycleListProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surfaceColor = isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final accentColor = isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? AppColors.borderSubtleDark : AppColors.borderSubtleLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Cycle Length History', style: AppTypography.h2(textPrimary)),
          const SizedBox(height: AppSpacing.s8),
          Text('Your last 6 cycles', style: AppTypography.bodySmall(textSecondary)),
          const SizedBox(height: AppSpacing.s24),
          SizedBox(
            height: 180,
            child: cyclesAsync.when(
              data: (cycles) {
                if (cycles.length < 2) {
                  return Center(
                    child: Text(
                      'Not enough data yet. Log more cycles to see trends.',
                      style: AppTypography.bodySmall(textSecondary),
                      textAlign: TextAlign.center,
                    ),
                  );
                }

                // Compute lengths of last 6 cycles
                final sorted = [...cycles]..sort((a, b) => a.startDate.compareTo(b.startDate));
                final recent = sorted.length > 6 ? sorted.sublist(sorted.length - 6) : sorted;
                
                final lengths = <int>[];
                for (int i = 1; i < recent.length; i++) {
                  lengths.add(recent[i].startDate.difference(recent[i - 1].startDate).inDays);
                }

                if (lengths.isEmpty) {
                  return const Center(child: Text('Insufficient data.'));
                }

                return BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceAround,
                    maxY: (lengths.reduce((a, b) => a > b ? a : b) + 10).toDouble(),
                    minY: 0,
                    barTouchData: BarTouchData(
                      enabled: true,
                      touchTooltipData: BarTouchTooltipData(
                        getTooltipColor: (_) => isDark ? Colors.grey.shade800 : Colors.grey.shade200,
                        getTooltipItem: (group, groupIndex, rod, rodIndex) {
                          return BarTooltipItem(
                            '${rod.toY.round()} days',
                            AppTypography.label(textPrimary),
                          );
                        },
                      ),
                    ),
                    titlesData: FlTitlesData(
                      show: true,
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(
                                '#${value.toInt() + 1}',
                                style: AppTypography.label(textSecondary),
                              ),
                            );
                          },
                          reservedSize: 28,
                        ),
                      ),
                      leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    ),
                    gridData: const FlGridData(show: false),
                    borderData: FlBorderData(show: false),
                    barGroups: List.generate(
                      lengths.length,
                      (i) => BarChartGroupData(
                        x: i,
                        barRods: [
                          BarChartRodData(
                            toY: lengths[i].toDouble(),
                            color: accentColor,
                            width: 16,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, st) => Center(child: Text('Error loading chart: $e')),
            ),
          ),
        ],
      ),
    );
  }
}

class SymptomFrequencyChartWidget extends ConsumerWidget {
  const SymptomFrequencyChartWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logsAsync = ref.watch(allPeriodLogsProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surfaceColor = isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final accentColor = isDark ? Colors.purple.shade400 : Colors.purple.shade600;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? AppColors.borderSubtleDark : AppColors.borderSubtleLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Pain Level Trends', style: AppTypography.h2(textPrimary)),
          const SizedBox(height: AppSpacing.s8),
          Text('Average cramps intensity over last 5 cycles', style: AppTypography.bodySmall(textSecondary)),
          const SizedBox(height: AppSpacing.s24),
          SizedBox(
            height: 180,
            child: logsAsync.when(
              data: (logs) {
                if (logs.isEmpty) {
                  return Center(
                    child: Text('Log your symptoms to see trends.', style: AppTypography.bodySmall(textSecondary)),
                  );
                }

                // Group logs by cycle
                final logsByCycle = <int, List<int>>{};
                for (final log in logs) {
                  if (log.painLevel != null && log.painLevel! > 0) {
                    logsByCycle.putIfAbsent(log.cycleId, () => []).add(log.painLevel!);
                  }
                }

                if (logsByCycle.isEmpty) {
                  return const Center(child: Text('No pain logs recorded yet.'));
                }

                final cycleIds = logsByCycle.keys.toList()..sort();
                final recent = cycleIds.length > 5 ? cycleIds.sublist(cycleIds.length - 5) : cycleIds;

                final spots = <FlSpot>[];
                for (int i = 0; i < recent.length; i++) {
                  final cid = recent[i];
                  final painVals = logsByCycle[cid]!;
                  final avgPain = painVals.reduce((a, b) => a + b) / painVals.length;
                  spots.add(FlSpot(i.toDouble(), avgPain));
                }

                return LineChart(
                  LineChartData(
                    gridData: const FlGridData(show: false),
                    titlesData: FlTitlesData(
                      show: true,
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (val, _) => Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text('C${val.toInt() + 1}', style: AppTypography.label(textSecondary)),
                          ),
                          reservedSize: 28,
                        ),
                      ),
                      leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    ),
                    borderData: FlBorderData(show: false),
                    minX: 0,
                    maxX: (recent.length - 1).toDouble(),
                    minY: 0,
                    maxY: 10,
                    lineBarsData: [
                      LineChartBarData(
                        spots: spots,
                        isCurved: true,
                        color: accentColor,
                        barWidth: 4,
                        isStrokeCapRound: true,
                        dotData: const FlDotData(show: true),
                        belowBarData: BarAreaData(
                          show: true,
                          color: accentColor.withAlpha(50),
                        ),
                      ),
                    ],
                  ),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
            ),
          ),
        ],
      ),
    );
  }
}

class DataExportWidget extends ConsumerWidget {
  const DataExportWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        icon: const Icon(Icons.download),
        label: const Text('Export Cycle Data (CSV)'),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          side: BorderSide(color: isDark ? AppColors.borderSubtleDark : AppColors.borderSubtleLight),
        ),
        onPressed: () async {
          try {
            await ref.read(settingsActionsServiceProvider).exportAllData();
          } catch (e) {
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Error exporting data: $e')),
              );
            }
          }
        },
      ),
    );
  }
}
