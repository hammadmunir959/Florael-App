import 'package:flutter/material.dart';
import 'package:florael/modules/cycle_core/domain/cycle_entities.dart';
import 'hero_just_tracking.dart';
import 'hero_ttc.dart';
import 'hero_avoid_pregnancy.dart';

class DashboardHeroWidget extends StatelessWidget {
  const DashboardHeroWidget({
    super.key,
    required this.trackingMode,
    required this.phase,
    required this.cycleDay,
    required this.prediction,
  });

  final String trackingMode;
  final CyclePhase phase;
  final int cycleDay;
  final PredictionSnapshot? prediction;

  @override
  Widget build(BuildContext context) {
    switch (trackingMode) {
      case 'tryingToConceive':
        return HeroTtc(
          phase: phase,
          prediction: prediction,
        );
      case 'avoidPregnancy':
        return HeroAvoidPregnancy(
          phase: phase,
          prediction: prediction,
        );
      case 'justTracking':
      default:
        return HeroJustTracking(
          phase: phase,
          cycleDay: cycleDay,
          prediction: prediction,
        );
    }
  }
}
