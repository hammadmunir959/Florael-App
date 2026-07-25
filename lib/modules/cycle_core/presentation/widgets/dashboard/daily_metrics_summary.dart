import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:florael/core/theme/app_typography.dart';
import 'package:florael/app/presentation/screens/daily_checkin_screen.dart';
import 'package:florael/modules/symptom_mood/presentation/providers/symptom_mood_providers.dart';

/// Dashboard widget showing a live summary of today's logged metrics
/// (symptoms, water, sleep). All data is read directly from [dailyLogProvider].
class DailyMetricsSummary extends ConsumerWidget {
  const DailyMetricsSummary({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = DateTime.now();
    final logAsync = ref.watch(dailyLogProvider(today));
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black87;
    final surfaceColor = isDark
        ? Colors.white.withValues(alpha: 0.05)
        : Colors.black.withValues(alpha: 0.03);

    return logAsync.when(
      loading: () => const SizedBox.shrink(),
      error: (_, _) => const SizedBox.shrink(),
      data: (log) {
        final symptoms = log.symptoms;
        final hasSymptoms = symptoms.isNotEmpty;
        final waterGlasses = log.waterGlasses;
        final waterTarget = log.waterTargetGlasses;
        final sleepHours = log.sleepHours;

        // Only render if the user has logged at least something today
        final hasAnyData = hasSymptoms || waterGlasses > 0 || sleepHours != null;
        if (!hasAnyData) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8.0, bottom: 16.0),
              child: Text("Today's Overview", style: AppTypography.h2(textColor)),
            ),

            // Symptoms row — only shown if any are logged
            if (hasSymptoms) ...[
              Container(
                padding: const EdgeInsets.all(16),
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: surfaceColor,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Symptoms logged',
                      style: AppTypography.label(textColor.withValues(alpha: 0.7)),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: symptoms.map((s) {
                        return _SymptomChip(label: s, isDark: isDark);
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ],

            // Water & Sleep row — shown if either is logged
            if (waterGlasses > 0 || sleepHours != null)
              Row(
                children: [
                  if (waterGlasses > 0)
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DailyCheckInScreen(date: today),
                          ),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xFF1E2A3A)
                                : const Color(0xFFE3F2FD),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.water_drop,
                                      color: Colors.blue.shade400, size: 20),
                                  const SizedBox(width: 8),
                                  Text('Water',
                                      style: AppTypography.label(textColor)),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                '$waterGlasses glasses',
                                style: AppTypography.h2(textColor),
                              ),
                              Text(
                                'Goal: $waterTarget glasses',
                                style: AppTypography.bodySmall(
                                    textColor.withValues(alpha: 0.6)),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  if (waterGlasses > 0 && sleepHours != null)
                    const SizedBox(width: 16),
                  if (sleepHours != null)
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DailyCheckInScreen(date: today),
                          ),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xFF2D1E3A)
                                : const Color(0xFFF3E5F5),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.bedtime,
                                      color: Colors.purple.shade300, size: 20),
                                  const SizedBox(width: 8),
                                  Text('Sleep',
                                      style: AppTypography.label(textColor)),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                _formatSleep(sleepHours),
                                style: AppTypography.h2(textColor),
                              ),
                              Text(
                                'Last night',
                                style: AppTypography.bodySmall(
                                    textColor.withValues(alpha: 0.6)),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
          ],
        );
      },
    );
  }

  String _formatSleep(double hours) {
    final h = hours.floor();
    final m = ((hours - h) * 60).round();
    if (m == 0) return '${h}h';
    return '${h}h ${m}m';
  }
}

class _SymptomChip extends StatelessWidget {
  const _SymptomChip({required this.label, required this.isDark});

  final String label;
  final bool isDark;

  static const _colors = [
    Colors.redAccent,
    Colors.blueAccent,
    Colors.purple,
    Colors.teal,
    Colors.orange,
  ];

  @override
  Widget build(BuildContext context) {
    // Deterministic color per label — consistent across rebuilds
    final color = _colors[label.hashCode.abs() % _colors.length];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isDark
            ? color.withValues(alpha: 0.2)
            : color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark
              ? color.withValues(alpha: 0.4)
              : color.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: AppTypography.bodySmall(isDark ? Colors.white : Colors.black87),
      ),
    );
  }
}
