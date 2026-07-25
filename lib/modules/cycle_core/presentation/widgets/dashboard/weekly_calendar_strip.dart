import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:florael/core/theme/app_typography.dart';
import 'package:florael/modules/cycle_core/domain/cycle_entities.dart';

class WeeklyCalendarStrip extends ConsumerWidget {
  const WeeklyCalendarStrip({
    super.key,
    required this.selectedDate,
    required this.prediction,
    this.onDateSelected,
  });

  final DateTime selectedDate;
  final PredictionSnapshot? prediction;
  final ValueChanged<DateTime>? onDateSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Generate dates for the current week.
    // For simplicity, we center around the selected date or generate Mon-Sun.
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    // Find the start of the week (assuming Monday is start)
    final int daysToSubtract = selectedDate.weekday - 1;
    final DateTime startOfWeek = selectedDate.subtract(Duration(days: daysToSubtract));
    final List<DateTime> weekDates = List.generate(7, (index) {
      final date = startOfWeek.add(Duration(days: index));
      return DateTime(date.year, date.month, date.day);
    });

    return SizedBox(
      height: 72,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: weekDates.map((date) {
          return _DayCell(
            date: date,
            isToday: date == today,
            isSelected: date == selectedDate,
            prediction: prediction,
            onTap: () {
              if (date.isBefore(today) || date == today) {
                onDateSelected?.call(date);
              }
            },
          );
        }).toList(),
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.date,
    required this.isToday,
    required this.isSelected,
    required this.prediction,
    this.onTap,
  });

  final DateTime date;
  final bool isToday;
  final bool isSelected;
  final PredictionSnapshot? prediction;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = Theme.of(context);
    final isFuture = date.isAfter(DateTime.now());

    // Determine state indicator dot
    Widget? dot;
    if (prediction != null && prediction!.futureCycles.isNotEmpty) {
      final cycle = prediction!.futureCycles.first; // roughly current/next cycle
      
      final isOvulation = cycle.ovulationDate.year == date.year &&
          cycle.ovulationDate.month == date.month &&
          cycle.ovulationDate.day == date.day;
      
      final isFertile = !date.isBefore(cycle.fertileWindowStart) &&
          !date.isAfter(cycle.fertileWindowEnd);

      final isPeriod = !date.isBefore(cycle.periodStart) &&
          !date.isAfter(cycle.periodEnd);
      
      if (isOvulation) {
        dot = const Icon(Icons.star, size: 12, color: Color(0xFFF5A623));
      } else if (isFertile) {
        dot = Container(
          width: 8, height: 8,
          decoration: const BoxDecoration(
            color: Color(0xFF2DA882),
            shape: BoxShape.circle,
          ),
        );
      } else if (isPeriod) {
        dot = Container(
          width: 8, height: 8,
          decoration: BoxDecoration(
            color: isFuture ? Colors.transparent : const Color(0xFFC94B6B),
            border: isFuture ? Border.all(color: const Color(0xFFC94B6B), width: 1.5) : null,
            shape: BoxShape.circle,
          ),
        );
      }
    }

    final dayTextStr = DateFormat.E().format(date).substring(0, 1);
    final dateTextStr = '${date.day}';
    
    final textColor = isToday
        ? (isDark ? Colors.black : Colors.white)
        : (isFuture ? theme.colorScheme.onSurface.withValues(alpha: 0.5) : theme.colorScheme.onSurface);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(dayTextStr, style: AppTypography.label(textColor.withValues(alpha: 0.7))),
          const SizedBox(height: 4),
          Container(
            width: 32,
            height: 32,
            decoration: isToday
                ? BoxDecoration(
                    color: isDark ? Colors.white : Colors.black,
                    shape: BoxShape.circle,
                  )
                : null,
            alignment: Alignment.center,
            child: Text(
              dateTextStr,
              style: AppTypography.body(textColor).copyWith(
                fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
          const SizedBox(height: 4),
          SizedBox(height: 12, child: dot),
        ],
      ),
    );
  }
}
