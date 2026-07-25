import 'package:flutter/material.dart';
import 'package:florael/modules/cycle_core/domain/cycle_entities.dart';
import 'package:florael/core/theme/app_typography.dart';
import '../cycle_wheel.dart';
import 'confidence_badge.dart';
import 'package:florael/app/presentation/screens/daily_checkin_screen.dart';

class HeroJustTracking extends StatelessWidget {
  const HeroJustTracking({
    super.key,
    required this.phase,
    required this.cycleDay,
    required this.prediction,
  });

  final CyclePhase phase;
  final int cycleDay;
  final PredictionSnapshot? prediction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.white;

    final avgCycleLen = prediction?.averageCycleLength.round() ?? 28;
    final confidence = prediction?.confidenceLevel ?? PredictionConfidence.none;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Top text row
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Period', style: AppTypography.label(textColor)),
                    Text(
                      'Day $cycleDay',
                      style: AppTypography.display(textColor),
                    ),
                  ],
                ),
              ),
              ConfidenceBadge(confidence: confidence),
            ],
          ),
        ),
        
        // Cycle Wheel
        Expanded(
          child: Center(
            child: prediction != null
                ? CycleWheel(
                    cycleDay: cycleDay,
                    phase: phase,
                    totalCycleDays: avgCycleLen,
                    lastCycleStart: DateTime.now().subtract(Duration(days: cycleDay - 1)),
                  )
                : CycleWheelEmpty(
                    onLogPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => DailyCheckInScreen(date: DateTime.now())),
                      );
                    },
                  ),
          ),
        ),

        // Phase Text
        Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${phase.displayName} Phase',
                style: AppTypography.h2(textColor),
              ),
              const SizedBox(height: 4),
              Text(
                phase.tip,
                style: AppTypography.body(textColor.withValues(alpha: 0.8)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
