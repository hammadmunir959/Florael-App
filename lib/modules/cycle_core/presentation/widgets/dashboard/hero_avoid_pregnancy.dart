import 'package:flutter/material.dart';
import 'package:florael/modules/cycle_core/domain/cycle_entities.dart';
import 'package:florael/core/theme/app_typography.dart';
import 'confidence_badge.dart';
import 'package:florael/app/presentation/screens/daily_checkin_screen.dart';

class HeroAvoidPregnancy extends StatelessWidget {
  const HeroAvoidPregnancy({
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

    String riskText = 'Unknown Risk';
    String subHeadline = 'Log your period to get predictions';
    
    if (cycle != null) {
      if (isFertileWindow) {
        riskText = 'High Risk';
        subHeadline = 'You are in your fertile window. Use protection!';
      } else if (daysToFertile >= 0 && daysToFertile <= 2) {
        riskText = 'Elevated Risk';
        subHeadline = 'Fertile window approaching in $daysToFertile days.';
      } else if (phase == CyclePhase.menstruation) {
        riskText = 'Very Low Risk';
        subHeadline = 'Menstruation phase.';
      } else {
        riskText = 'Low Risk';
        if (daysToFertile > 0) {
          subHeadline = 'Fertile window in $daysToFertile days.';
        } else {
          subHeadline = 'Outside of fertile window.';
        }
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Today is', style: AppTypography.label(textColor)),
                    Text(
                      riskText,
                      style: AppTypography.display(textColor),
                    ),
                  ],
                ),
              ),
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
                  subHeadline,
                  style: AppTypography.body(textColor.withValues(alpha: 0.9)).copyWith(fontSize: 16),
                ),
                if (isFertileWindow) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Ensure you use protection during this window to avoid pregnancy.',
                    style: AppTypography.bodySmall(textColor.withValues(alpha: 0.7)),
                  ),
                ],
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
              foregroundColor: isDark ? Colors.black : Colors.deepPurple.shade900,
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
