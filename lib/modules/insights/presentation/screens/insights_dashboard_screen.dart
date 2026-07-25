import 'dart:io';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/app_widgets.dart';
import '../providers/insights_providers.dart';
import '../providers/health_analyzer_provider.dart';
import '../../../cycle_core/cycle_core.dart' show HealthAlert, AlertSeverity;
import '../../../cycle_core/presentation/providers/cycle_providers.dart';
import '../../../symptom_mood/presentation/providers/symptom_mood_providers.dart';

/// Insights Dashboard screen — wireframe §10.7
class InsightsDashboardScreen extends ConsumerWidget {
  const InsightsDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.bgPrimaryDark : AppColors.bgPrimaryLight;
    final textPrimary =
        isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;

    final asyncData = ref.watch(insightsDataProvider);
    final alertsAsync = ref.watch(healthAlertsProvider);

    return Scaffold(
      backgroundColor: bg,
      appBar: AppStandardAppBar(
        title: 'Insights',
        actions: [
          IconButton(
            icon: Icon(Icons.ios_share_outlined, color: textPrimary),
            tooltip: 'Export Data',
            onPressed: () => _showExportSheet(context, ref),
          ),
        ],
      ),
      body: asyncData.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (data) {
          if (data.cycleLengths.isEmpty && data.topSymptoms.isEmpty) {
            return const AppEmptyState(
              icon: Icons.bar_chart_outlined,
              title: 'Insights are building',
              subtitle: 'Log a few more cycles to unlock charts, trends, and pattern detection.',
            );
          }

          return ListView(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.s16),
            children: [
              // Health Alerts Section
              alertsAsync.when(
                data: (alerts) => alerts.isNotEmpty
                    ? Padding(
                        padding: const EdgeInsets.only(
                          left: AppSpacing.screenPadding,
                          right: AppSpacing.screenPadding,
                          bottom: AppSpacing.s24,
                        ),
                        child: _HealthAlertsCard(alerts: alerts),
                      )
                    : const SizedBox.shrink(),
                loading: () => const SizedBox.shrink(),
                error: (_, _) => const SizedBox.shrink(),
              ),

              // Charts Carousel
              SizedBox(
                height: 280,
                child: PageView(
                  controller: PageController(viewportFraction: 0.9),
                  padEnds: false,
                  children: [
                    if (data.cycleLengths.isNotEmpty)
                      _ChartCard(
                        title: 'Cycle Length Trend',
                        child: _CycleLengthChart(data: data.cycleLengths),
                      ),
                    if (data.periodLengths.isNotEmpty)
                      _ChartCard(
                        title: 'Period Length Trend',
                        child: _PeriodLengthChart(data: data.periodLengths),
                      ),
                    if (data.moodDistribution.isNotEmpty)
                      _ChartCard(
                        title: 'Mood Distribution',
                        child: _MoodDonutChart(data: data.moodDistribution),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.s24),

              // PMS Patterns (only if enough data)
              if (data.hasEnoughData && data.pmsPatterns.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
                  child: _PmsPatternsCard(patterns: data.pmsPatterns),
                ),
              
              if (data.hasEnoughData && data.pmsPatterns.isNotEmpty)
                const SizedBox(height: AppSpacing.s24),

              // Top Symptoms
              if (data.topSymptoms.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
                  child: _TopSymptomsCard(symptoms: data.topSymptoms),
                ),
                
              const SizedBox(height: AppSpacing.s48),
            ],
          );
        },
      ),
    );
  }

  /// Shows an inline export bottom sheet — no separate screen needed.
  void _showExportSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.bottomSheet)),
      ),
      builder: (_) => UncontrolledProviderScope(
        container: ProviderScope.containerOf(context),
        child: const _ExportSheet(),
      ),
    );
  }
}

// Removed _EmptyState — replaced by AppEmptyState shared widget.

class _ChartCard extends StatelessWidget {
  const _ChartCard({required this.title, required this.child});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surfaceColor =
        isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;
    final borderColor =
        isDark ? AppColors.borderSubtleDark : AppColors.borderSubtleLight;
    final textPrimary =
        isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;

    return Container(
      margin: const EdgeInsets.only(left: AppSpacing.screenPadding, right: 8),
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTypography.h2(textPrimary)),
          const SizedBox(height: 24),
          Expanded(child: child),
        ],
      ),
    );
  }
}

class _CycleLengthChart extends StatelessWidget {
  const _CycleLengthChart({required this.data});
  final List<int> data;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight;

    final spots = data.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value.toDouble())).toList();
    
    // Reverse data if needed to show chronological left to right (already sorted in engine)

    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: true, drawVerticalLine: false),
        titlesData: const FlTitlesData(
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)), // Could show month names
        ),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: accent,
            barWidth: 4,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: true),
            belowBarData: BarAreaData(
              show: true,
              color: accent.withAlpha(50),
            ),
          ),
        ],
      ),
    );
  }
}

class _PeriodLengthChart extends StatelessWidget {
  const _PeriodLengthChart({required this.data});
  final List<int> data;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = isDark ? AppColors.signalPeriodDark : AppColors.signalPeriodLight;

    final barGroups = data.asMap().entries.map((e) {
      return BarChartGroupData(
        x: e.key,
        barRods: [
          BarChartRodData(
            toY: e.value.toDouble(),
            color: color,
            width: 16,
            borderRadius: BorderRadius.circular(4),
          )
        ],
      );
    }).toList();

    return BarChart(
      BarChartData(
        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: false),
        barGroups: barGroups,
      ),
    );
  }
}

class _MoodDonutChart extends StatelessWidget {
  const _MoodDonutChart({required this.data});
  final Map<String, int> data;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = [
      AppColors.accentPrimaryDark,
      AppColors.signalOvulationDark,
      AppColors.signalPeriodDark,
      Colors.orange,
      Colors.teal,
    ];

    final total = data.values.fold(0, (sum, val) => sum + val);
    
    int i = 0;
    final sections = data.entries.map((e) {
      final percentage = (e.value / total) * 100;
      final color = colors[i % colors.length];
      i++;
      return PieChartSectionData(
        color: color,
        value: percentage,
        title: '${percentage.toStringAsFixed(0)}%',
        radius: 40,
        titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
      );
    }).toList();

    return Row(
      children: [
        Expanded(
          child: PieChart(
            PieChartData(
              sectionsSpace: 2,
              centerSpaceRadius: 30,
              sections: sections,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: data.entries.map((e) {
            final idx = data.keys.toList().indexOf(e.key);
            final c = colors[idx % colors.length];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Container(width: 12, height: 12, color: c),
                  const SizedBox(width: 8),
                  Text(e.key, style: AppTypography.bodySmall(isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight)),
                ],
              ),
            );
          }).toList(),
        )
      ],
    );
  }
}

class _PmsPatternsCard extends StatelessWidget {
  const _PmsPatternsCard({required this.patterns});
  final List<String> patterns;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surfaceColor = isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;
    final borderColor = isDark ? AppColors.borderSubtleDark : AppColors.borderSubtleLight;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final accent = isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight;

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
              Icon(Icons.auto_awesome, color: accent),
              const SizedBox(width: 8),
              Text('PMS Patterns', style: AppTypography.h2(textPrimary)),
            ],
          ),
          const SizedBox(height: 16),
          ...patterns.map((p) => Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.circle, size: 8, color: textSecondary),
                    const SizedBox(width: 12),
                    Expanded(child: Text(p, style: AppTypography.body(textPrimary))),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}

class _TopSymptomsCard extends StatelessWidget {
  const _TopSymptomsCard({required this.symptoms});
  final Map<String, int> symptoms;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surfaceColor = isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;
    final borderColor = isDark ? AppColors.borderSubtleDark : AppColors.borderSubtleLight;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final accent = isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight;

    final maxCount = symptoms.values.reduce((a, b) => a > b ? a : b);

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
          Text('Top Symptoms', style: AppTypography.h2(textPrimary)),
          const SizedBox(height: 16),
          ...symptoms.entries.map((e) {
            final pct = e.value / maxCount;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(e.key, style: AppTypography.body(textPrimary)),
                      Text('${e.value} times', style: AppTypography.bodySmall(textPrimary)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  LinearProgressIndicator(
                    value: pct,
                    backgroundColor: isDark ? Colors.grey[800] : Colors.grey[200],
                    color: accent.withAlpha(150),
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _HealthAlertsCard extends StatelessWidget {
  const _HealthAlertsCard({required this.alerts});
  final List<HealthAlert> alerts;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surfaceColor = isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? AppColors.signalErrorDark : AppColors.signalErrorLight, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: isDark ? AppColors.signalErrorDark : AppColors.signalErrorLight),
              const SizedBox(width: 8),
              Text('Health Alerts', style: AppTypography.h2(textPrimary)),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'We noticed some outliers in your data. Tap to learn more.',
            style: AppTypography.bodySmall(isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
          ),
          const SizedBox(height: 16),
          ...alerts.map((alert) => Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.health_and_safety,
                    color: alert.severity == AlertSeverity.high 
                        ? (isDark ? AppColors.signalErrorDark : AppColors.signalErrorLight)
                        : Colors.orange,
                  ),
                  title: Text(alert.title, style: AppTypography.body(textPrimary)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
                      builder: (_) => _HealthAlertBottomSheet(alert: alert),
                    );
                  },
                ),
              )),
          const Divider(),
          Text(
            'Disclaimer: Florael is a tracking tool, not a diagnostic medical device. Always consult a healthcare professional.',
            style: AppTypography.label(isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight).copyWith(fontSize: 10),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _HealthAlertBottomSheet extends StatelessWidget {
  const _HealthAlertBottomSheet({required this.alert});
  final HealthAlert alert;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                  color: isDark ? AppColors.borderSubtleDark : AppColors.borderSubtleLight,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.s24),
            Row(
              children: [
                Icon(Icons.warning_amber_rounded, size: 28, color: alert.severity == AlertSeverity.high ? Colors.red : Colors.orange),
                const SizedBox(width: 12),
                Expanded(child: Text(alert.title, style: AppTypography.h1(textPrimary))),
              ],
            ),
            const SizedBox(height: 16),
            Text(alert.description, style: AppTypography.body(textPrimary)),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: (isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight).withAlpha(30),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.medical_information, color: isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight),
                  const SizedBox(width: 12),
                  Expanded(child: Text(alert.advice, style: AppTypography.bodySmall(textPrimary))),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Understood'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Inline export sheet — replaces the deleted ReportBuilderScreen.
class _ExportSheet extends ConsumerStatefulWidget {
  const _ExportSheet();
  @override
  ConsumerState<_ExportSheet> createState() => _ExportSheetState();
}

class _ExportSheetState extends ConsumerState<_ExportSheet> {
  DateTime _from = DateTime.now().subtract(const Duration(days: 90));
  DateTime _to = DateTime.now();
  bool _includePeriods = true;
  bool _includeSymptoms = true;
  bool _includeMood = true;
  bool _isGenerating = false;

  Future<void> _pickDate(bool isFrom) async {
    final date = await showDatePicker(
      context: context,
      initialDate: isFrom ? _from : _to,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (date == null) return;
    setState(() {
      if (isFrom) { _from = date; if (_from.isAfter(_to)) _to = _from; }
      else { _to = date; if (_to.isBefore(_from)) _from = _to; }
    });
  }

  Future<void> _generatePdf() async {
    setState(() => _isGenerating = true);
    try {
      final cycles = await ref.read(cycleRepositoryProvider).getCycleHistory();
      final logs = await ref.read(dailyLogRepositoryProvider).getLogsInRange(_from, _to);
      final cyclesInRange = cycles.where((c) => !c.startDate.isBefore(_from) && !c.startDate.isAfter(_to)).toList();
      await ref.read(reportGeneratorProvider).generateAndSharePdf(from: _from, to: _to, cycles: cyclesInRange, logs: logs, includePeriods: _includePeriods, includeSymptoms: _includeSymptoms, includeMood: _includeMood);
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _isGenerating = false);
    }
  }

  Future<void> _generateCsv() async {
    setState(() => _isGenerating = true);
    try {
      final logs = await ref.read(dailyLogRepositoryProvider).getLogsInRange(_from, _to);
      final csv = ref.read(reportGeneratorProvider).generateCsv(logs);
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/florael_data_${DateTime.now().millisecondsSinceEpoch}.csv');
      await file.writeAsString(csv);
      await SharePlus.instance.share(ShareParams(files: [XFile(file.path)], text: 'Florael Data Export'));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _isGenerating = false);
    }
  }

  String _fmt(DateTime d) => '${d.year}-${d.month.toString().padLeft(2,'0')}-${d.day.toString().padLeft(2,'0')}';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final accent = isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight;
    final subtleBg = isDark ? AppColors.bgSubtleDark : AppColors.bgSubtleLight;

    return Container(
      decoration: BoxDecoration(color: bg, borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadius.bottomSheet))),
      padding: EdgeInsets.only(left: AppSpacing.screenPadding, right: AppSpacing.screenPadding, top: AppSpacing.s16, bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.s32),
      child: _isGenerating
        ? const SizedBox(height: 120, child: Center(child: CircularProgressIndicator()))
        : Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: isDark ? AppColors.borderSubtleDark : AppColors.borderSubtleLight, borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: AppSpacing.s24),
            Text('Export Data', style: AppTypography.h1(textPrimary)),
            const SizedBox(height: AppSpacing.s16),
            Row(children: [
              Expanded(child: _ExportDateChip(label: 'From', value: _fmt(_from), onTap: () => _pickDate(true), textPrimary: textPrimary, textSecondary: textSecondary, bg: subtleBg)),
              const SizedBox(width: AppSpacing.s12),
              Expanded(child: _ExportDateChip(label: 'To', value: _fmt(_to), onTap: () => _pickDate(false), textPrimary: textPrimary, textSecondary: textSecondary, bg: subtleBg)),
            ]),
            const SizedBox(height: AppSpacing.s16),
            Text('Include in PDF', style: AppTypography.label(textSecondary)),
            const SizedBox(height: AppSpacing.s8),
            AppSettingsGroup(children: [
              AppSettingsRow(label: 'Periods', trailing: Switch(value: _includePeriods, activeThumbColor: accent, onChanged: (v) => setState(() => _includePeriods = v))),
              AppSettingsRow(label: 'Symptoms', trailing: Switch(value: _includeSymptoms, activeThumbColor: accent, onChanged: (v) => setState(() => _includeSymptoms = v))),
              AppSettingsRow(label: 'Mood', trailing: Switch(value: _includeMood, activeThumbColor: accent, onChanged: (v) => setState(() => _includeMood = v))),
            ]),
            const SizedBox(height: AppSpacing.s24),
            AppPrimaryButton(label: 'Generate PDF Report', onPressed: _generatePdf),
            const SizedBox(height: AppSpacing.s12),
            Center(child: TextButton(onPressed: _generateCsv, child: Text('Export as CSV', style: AppTypography.body(accent)))),
          ]),
    );
  }
}

class _ExportDateChip extends StatelessWidget {
  const _ExportDateChip({required this.label, required this.value, required this.onTap, required this.textPrimary, required this.textSecondary, required this.bg});
  final String label, value;
  final VoidCallback onTap;
  final Color textPrimary, textSecondary, bg;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.input),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.s12, horizontal: AppSpacing.cardPadding),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(AppRadius.input)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: AppTypography.label(textSecondary)),
          const SizedBox(height: 4),
          Text(value, style: AppTypography.body(textPrimary)),
        ]),
      ),
    );
  }
}
