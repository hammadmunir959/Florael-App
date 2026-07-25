import 'package:flutter/material.dart';
import 'package:florael/core/theme/app_typography.dart';
import 'package:florael/core/theme/app_colors.dart';
import '../../domain/insights_entities.dart';

class InsightCardWidget extends StatelessWidget {
  const InsightCardWidget({
    super.key,
    required this.card,
    required this.feedItem,
    this.isFullWidth = false,
    this.onTap,
    this.onDismiss,
  });

  final IntelligenceCard card;
  final DashboardCardFeedEntity feedItem;
  final bool isFullWidth;
  final VoidCallback? onTap;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    Color bgColor;
    Widget icon;

    // Define visual mapping based on cardType
    switch (card.cardType) {
      case 'fertile_window':
        bgColor = isDark ? const Color(0xFF4A3A1A) : const Color(0xFFFFF3D6);
        icon = const Text('🌟', style: TextStyle(fontSize: 24));
        break;
      case 'conception_chance':
        bgColor = isDark ? const Color(0xFF1B3B22) : const Color(0xFFE8F5E9);
        icon = const Icon(Icons.child_care, color: Colors.green, size: 28);
        break;
      case 'health_alert':
        bgColor = isDark ? const Color(0xFF4A1A1A) : const Color(0xFFFFEBEE);
        icon = const Icon(Icons.warning_amber_rounded, color: Colors.red, size: 28);
        break;
      case 'symptom_expect':
        bgColor = isDark ? const Color(0xFF332211) : const Color(0xFFFFF8E1);
        icon = const Text('🤕', style: TextStyle(fontSize: 24));
        break;
      case 'pms_pattern':
        bgColor = isDark ? const Color(0xFF2A1A4A) : const Color(0xFFF3E5F5);
        icon = const Icon(Icons.psychology, color: Colors.purple, size: 28);
        break;
      case 'cycle_summary':
      case 'cycle_day_info':
        bgColor = isDark ? const Color(0xFF1A3B3A) : const Color(0xFFE0F7FA);
        icon = const Icon(Icons.calendar_month, color: Colors.teal, size: 28);
        break;
      default:
        bgColor = isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;
        icon = const Icon(Icons.lightbulb_outline, color: Colors.amber, size: 28);
        break;
    }

    final textColor = isDark ? Colors.white : Colors.black87;
    final subtextColor = isDark ? Colors.white70 : Colors.black54;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: isFullWidth ? double.infinity : 160,
        height: isFullWidth ? null : 140,
        margin: const EdgeInsets.only(right: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: isFullWidth ? MainAxisAlignment.start : MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white12 : Colors.white54,
                    shape: BoxShape.circle,
                  ),
                  child: icon,
                ),
                if (onDismiss != null)
                  InkWell(
                    onTap: onDismiss,
                    child: Icon(Icons.close, color: subtextColor, size: 20),
                  ),
              ],
            ),
            if (isFullWidth) const SizedBox(height: 12),
            Text(
              card.title,
              style: AppTypography.body(textColor).copyWith(fontWeight: FontWeight.bold),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            if (isFullWidth && card.subtitle != null) ...[
              const SizedBox(height: 4),
              Text(
                card.subtitle!,
                style: AppTypography.bodySmall(subtextColor),
              ),
            ],
            if (isFullWidth && card.bodyText != null) ...[
              const SizedBox(height: 8),
              Text(
                card.bodyText!,
                style: AppTypography.body(textColor),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
