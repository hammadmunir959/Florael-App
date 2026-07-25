import 'package:flutter/material.dart';
import 'package:florael/modules/cycle_core/domain/cycle_entities.dart';
import 'package:florael/core/theme/app_typography.dart';
import 'confidence_badge.dart';
import 'package:florael/app/presentation/screens/daily_checkin_screen.dart';

class HeroTtc extends StatelessWidget {
  const HeroTtc({
    super.key,
    required this.phase,
    required this.prediction,
  });

  final CyclePhase phase;
  final PredictionSnapshot? prediction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textColor = Colors.white;

    final confidence = prediction?.confidenceLevel ?? PredictionConfidence.none;
    final cycle = prediction?.futureCycles.firstOrNull;

    bool isFertileWindow = false;
    int daysToFertile = -1;
    
    if (cycle != null) {
      final today = DateTime.now();
      isFertileWindow = !today.isBefore(cycle.fertileWindowStart) && !today.isAfter(cycle.fertileWindowEnd);
      if (!isFertileWindow && today.isBefore(cycle.fertileWindowStart)) {
        daysToFertile = cycle.fertileWindowStart.difference(today).inDays;
      }
    }

    String headline = 'Not enough data';
    String subHeadline = 'Log your period to get predictions';
    
    if (cycle != null) {
      if (isFertileWindow) {
        headline = 'Best chances\nof conceiving\ntoday';
        subHeadline = 'You are in your fertile window!';
      } else if (daysToFertile >= 0) {
        headline = 'Fertile window\nin $daysToFertile days';
        subHeadline = 'Prepare for your highest chance of conception';
      } else {
        headline = 'Window closed';
        subHeadline = 'Next fertile window is next cycle';
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ConfidenceBadge(confidence: confidence),
            ],
          ),
        ),
        
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  headline,
                  style: AppTypography.display(textColor).copyWith(height: 1.2),
                ),
                const SizedBox(height: 16),
                Text(
                  subHeadline,
                  style: AppTypography.body(textColor.withValues(alpha: 0.8)),
                ),
              ],
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.all(24.0),
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DailyCheckInScreen(date: DateTime.now())),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: isDark ? Colors.black : Colors.teal.shade900,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text('Log Period or Symptoms', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }
}
