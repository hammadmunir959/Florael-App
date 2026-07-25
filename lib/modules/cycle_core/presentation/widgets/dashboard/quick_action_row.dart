import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:florael/core/theme/app_typography.dart';
import 'package:florael/app/presentation/screens/daily_checkin_screen.dart';
import 'package:florael/app/presentation/screens/symptom_collection_sheet.dart';
import 'package:florael/app/presentation/screens/sex_collection_sheet.dart';
import 'package:florael/app/presentation/screens/mood_collection_sheet.dart';
import 'package:florael/modules/symptom_mood/presentation/providers/symptom_mood_providers.dart';

class QuickActionRow extends ConsumerWidget {
  const QuickActionRow({super.key, required this.trackingMode});
  
  final String trackingMode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final color = isDark ? Colors.white : Colors.black87;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _ActionIcon(
            icon: Icons.add_rounded,
            label: 'Symptoms',
            color: color,
            onTap: () async {
              final log = await ref.read(dailyLogProvider(DateTime.now()).future);
              if (context.mounted) {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) => SymptomCollectionSheet(
                    initialSymptoms: log.symptoms,
                    onSave: (newSymptoms) async {
                      final updatedLog = log.copyWith(symptoms: newSymptoms);
                      await ref.read(dailyLogRepositoryProvider).saveLog(updatedLog);
                      ref.invalidate(dailyLogProvider(DateTime.now()));
                    },
                  ),
                );
              }
            },
          ),
          _ActionIcon(
            icon: Icons.favorite_border_rounded,
            label: 'Sex',
            color: color,
            onTap: () async {
              final log = await ref.read(dailyLogProvider(DateTime.now()).future);
              if (context.mounted) {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) => SexCollectionSheet(
                    initialActivity: log.sexActivity,
                    onSave: (newActivity) async {
                      final updatedLog = log.copyWith(sexActivity: newActivity);
                      await ref.read(dailyLogRepositoryProvider).saveLog(updatedLog);
                      ref.invalidate(dailyLogProvider(DateTime.now()));
                    },
                  ),
                );
              }
            },
          ),
          _ActionIcon(
            icon: Icons.mood_rounded,
            label: 'Mood',
            color: color,
            onTap: () async {
              final log = await ref.read(dailyLogProvider(DateTime.now()).future);
              if (context.mounted) {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) => MoodCollectionSheet(
                    initialSymptoms: log.symptoms,
                    onSave: (newSymptoms) async {
                      final updatedLog = log.copyWith(symptoms: newSymptoms);
                      await ref.read(dailyLogRepositoryProvider).saveLog(updatedLog);
                      ref.invalidate(dailyLogProvider(DateTime.now()));
                    },
                  ),
                );
              }
            },
          ),
          Consumer(builder: (context, ref, _) {
            final checkinState = ref.watch(todayCheckinStateProvider).valueOrNull;
            final isCompleted = checkinState?.completedAt != null;
            
            String label = 'Check-In';
            if (isCompleted) {
              label = 'Edit Log';
            } else if (trackingMode == 'tryingToConceive') {
              label = 'Ovulation';
            }

            return _ActionIcon(
              icon: isCompleted ? Icons.check_circle_rounded : Icons.check_circle_outline_rounded,
              label: label,
              color: isCompleted ? const Color(0xFFD9A0AE) : color,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => DailyCheckInScreen(date: DateTime.now())),
                );
              },
            );
          }),
        ],
      ),
    );
  }
}

class _ActionIcon extends StatelessWidget {
  const _ActionIcon({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.black.withValues(alpha: 0.05),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 8),
            Text(label, style: AppTypography.label(color)),
          ],
        ),
      ),
    );
  }
}
