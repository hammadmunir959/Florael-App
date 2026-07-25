import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/spacing.dart';
import '../../domain/symptom_mood_entities.dart';
import '../providers/symptom_mood_providers.dart';
import 'package:florael/app/presentation/screens/daily_checkin_screen.dart';

/// Log History screen — design.md §8.2, wireframe §10.6
class LogHistoryScreen extends ConsumerStatefulWidget {
  const LogHistoryScreen({super.key});

  @override
  ConsumerState<LogHistoryScreen> createState() => _LogHistoryScreenState();
}

class _LogHistoryScreenState extends ConsumerState<LogHistoryScreen> {
  late DateTime _displayMonth;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _displayMonth = DateTime(now.year, now.month);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.bgPrimaryDark : AppColors.bgPrimaryLight;
    final textPrimary =
        isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;

    final logsAsync = ref.watch(logHistoryProvider(_displayMonth));

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        title: Text('Symptom Logs', style: AppTypography.h1(textPrimary)),
      ),
      body: Column(
        children: [
          // Month navigation
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenPadding, vertical: AppSpacing.s8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: () => setState(() {
                    _displayMonth =
                        DateTime(_displayMonth.year, _displayMonth.month - 1);
                  }),
                ),
                Text(
                  DateFormat('MMMM yyyy').format(_displayMonth),
                  style: AppTypography.h2(textPrimary),
                ),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () => setState(() {
                    _displayMonth =
                        DateTime(_displayMonth.year, _displayMonth.month + 1);
                  }),
                ),
              ],
            ),
          ),
          const Divider(),
          // Log list
          Expanded(
            child: logsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
              data: (logs) {
                if (logs.isEmpty) {
                  return Center(
                    child: Text(
                      'No logs for this month.',
                      style: AppTypography.body(isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight),
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(AppSpacing.screenPadding),
                  itemCount: logs.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final log = logs[index];
                    return _LogCard(
                      log: log,
                      isDark: isDark,
                      onTap: () => _openLog(context, log.date),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openLog(context, DateTime.now()),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _openLog(BuildContext context, DateTime date) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DailyCheckInScreen(date: date),
      ),
    );
  }
}

class _LogCard extends StatelessWidget {
  const _LogCard({
    required this.log,
    required this.isDark,
    required this.onTap,
  });

  final DailyLog log;
  final bool isDark;
  final VoidCallback onTap;

  static const _moodEmoji = {
    'very_low': '😞',
    'low': '🙁',
    'neutral': '😐',
    'good': '🙂',
    'great': '😄',
  };

  @override
  Widget build(BuildContext context) {
    final surfaceColor =
        isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;
    final borderColor =
        isDark ? AppColors.borderSubtleDark : AppColors.borderSubtleLight;
    final textPrimary =
        isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary =
        isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.cardPadding),
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor),
        ),
        child: Row(
          children: [
            // Date column
            Column(
              children: [
                Text(
                  DateFormat('EEE').format(log.date),
                  style: AppTypography.label(textSecondary),
                ),
                Text(
                  DateFormat('d').format(log.date),
                  style: AppTypography.h2(textPrimary),
                ),
              ],
            ),
            const SizedBox(width: AppSpacing.s16),
            // Symptoms summary
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (log.symptoms.isNotEmpty)
                    Text(
                      log.symptoms.join(', '),
                      style: AppTypography.body(textPrimary),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  if (log.energy != null || log.sleepHours != null)
                    Text(
                      [
                        if (log.energy != null)
                          'Energy: ${log.energy!.capitalize()}',
                        if (log.sleepHours != null) '${log.sleepHours}h sleep',
                      ].join(' · '),
                      style: AppTypography.bodySmall(textSecondary),
                    ),
                ],
              ),
            ),
            // Mood emoji
            if (log.moodScore != null) ...[
              const SizedBox(width: AppSpacing.s8),
              Text(
                  {1: '😞', 2: '🙁', 3: '😐', 4: '🙂', 5: '😄'}[log.moodScore!] ?? '',
                  style: const TextStyle(fontSize: 24)),
            ],
          ],
        ),
      ),
    );
  }
}

extension on String {
  String capitalize() => '${this[0].toUpperCase()}${substring(1)}';
}
