import 'package:flutter/material.dart';
import 'package:florael/core/theme/app_typography.dart';
import 'package:florael/modules/cycle_core/domain/cycle_entities.dart';

class ConfidenceBadge extends StatelessWidget {
  const ConfidenceBadge({super.key, required this.confidence});
  final PredictionConfidence confidence;

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    String label;

    switch (confidence) {
      case PredictionConfidence.none:
      case PredictionConfidence.bootstrap:
        bgColor = const Color(0xFFFF9800);
        label = 'Bootstrap';
        break;
      case PredictionConfidence.low:
        bgColor = const Color(0xFFFF5722);
        label = 'Low';
        break;
      case PredictionConfidence.moderate:
        bgColor = const Color(0xFFFFC107);
        label = 'Moderate';
        break;
      case PredictionConfidence.stable:
        bgColor = const Color(0xFF4CAF50);
        label = 'Stable';
        break;
    }

    return GestureDetector(
      onTap: () {
        // Show bottom sheet explaining what confidence level means
        showModalBottomSheet(
          context: context,
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Prediction Confidence', style: AppTypography.h2(Theme.of(context).colorScheme.onSurface)),
                  const SizedBox(height: 16),
                  Text(
                    'Your confidence level is "$label". This is based on the number of cycles you have logged and the regularity of your cycle lengths.',
                    style: AppTypography.body(Theme.of(context).colorScheme.onSurface),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            );
          },
        );
      },
      child: Container(
        height: 28,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(14),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.hexagon_outlined, size: 14, color: Colors.white),
            const SizedBox(width: 4),
            Text(label, style: AppTypography.label(Colors.white)),
          ],
        ),
      ),
    );
  }
}
