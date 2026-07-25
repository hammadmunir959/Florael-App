import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:florael/core/theme/spacing.dart';

class CycleCalendarPicker extends StatefulWidget {
  final DateTime? initialStartDate;
  final int defaultDuration;
  final ValueChanged<DateTime> onStartDateSelected;
  final void Function(DateTime startDate, int duration)? onSelectionChanged;

  const CycleCalendarPicker({
    super.key,
    this.initialStartDate,
    this.defaultDuration = 5,
    required this.onStartDateSelected,
    this.onSelectionChanged,
  });

  @override
  State<CycleCalendarPicker> createState() => _CycleCalendarPickerState();
}

class _CycleCalendarPickerState extends State<CycleCalendarPicker> {
  final DateTime _today = DateTime.now();
  DateTime? _selectedStartDate;
  late int _selectedDuration;
  
  // To generate months
  final int _pastMonthsCount = 12;
  late final List<DateTime> _months;
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _selectedStartDate = widget.initialStartDate;
    _selectedDuration = widget.defaultDuration;
    
    // Generate the last 12 months up to current month
    _months = List.generate(_pastMonthsCount + 1, (index) {
      return DateTime(_today.year, _today.month - (_pastMonthsCount - index), 1);
    });

    // Start scrolled to the bottom (most recent month)
    _scrollController = ScrollController(initialScrollOffset: 10000.0);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  bool _isDaySelected(DateTime day) {
    if (_selectedStartDate == null) return false;
    if (day.isBefore(_selectedStartDate!)) return false;
    final difference = day.difference(_selectedStartDate!).inDays;
    return difference >= 0 && difference < _selectedDuration;
  }

  bool _isStartDate(DateTime day) {
    if (_selectedStartDate == null) return false;
    return day.year == _selectedStartDate!.year &&
        day.month == _selectedStartDate!.month &&
        day.day == _selectedStartDate!.day;
  }

  bool _isEndDate(DateTime day) {
    if (_selectedStartDate == null) return false;
    final endDate = _selectedStartDate!.add(Duration(days: _selectedDuration - 1));
    return day.year == endDate.year &&
        day.month == endDate.month &&
        day.day == endDate.day;
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: _scrollController,
      reverse: false, // We append past months at top, current at bottom
      itemCount: _months.length,
      itemBuilder: (context, index) {
        final month = _months[index];
        return _buildMonthView(month);
      },
    );
  }

  Widget _buildMonthView(DateTime month) {
    final theme = Theme.of(context);
    final daysInMonth = DateUtils.getDaysInMonth(month.year, month.month);
    final firstDayOffset = DateTime(month.year, month.month, 1).weekday % 7; // Sunday=0

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            DateFormat('MMMM yyyy').format(month),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSpacing.s12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 8,
              crossAxisSpacing: 0,
            ),
            itemCount: daysInMonth + firstDayOffset,
            itemBuilder: (context, index) {
              if (index < firstDayOffset) {
                return const SizedBox.shrink();
              }
              final dayNum = index - firstDayOffset + 1;
              final dayDate = DateTime(month.year, month.month, dayNum);
              final isToday = dayDate.year == _today.year &&
                  dayDate.month == _today.month &&
                  dayDate.day == _today.day;
                  
              final isSelected = _isDaySelected(dayDate);
              final isStart = _isStartDate(dayDate);
              final isEnd = _isEndDate(dayDate);

              return GestureDetector(
                onTap: () {
                  // Prevent selecting future dates for last period
                  if (dayDate.isAfter(_today)) return;
                  
                  setState(() {
                    if (_selectedStartDate == null) {
                      _selectedStartDate = dayDate;
                      _selectedDuration = widget.defaultDuration;
                    } else if (dayDate.isBefore(_selectedStartDate!)) {
                      // Tap before start date, reset start date
                      _selectedStartDate = dayDate;
                      _selectedDuration = widget.defaultDuration;
                    } else if (dayDate.isAtSameMomentAs(_selectedStartDate!)) {
                      // Tapped start date again
                      _selectedDuration = 1;
                    } else {
                      // Tapped after start date, set end date
                      _selectedDuration = dayDate.difference(_selectedStartDate!).inDays + 1;
                    }
                  });
                  widget.onStartDateSelected(_selectedStartDate!);
                  if (widget.onSelectionChanged != null) {
                    widget.onSelectionChanged!(_selectedStartDate!, _selectedDuration);
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected ? theme.colorScheme.primary.withValues(alpha: 0.15) : Colors.transparent,
                    borderRadius: BorderRadius.horizontal(
                      left: isStart ? const Radius.circular(20) : Radius.zero,
                      right: isEnd ? const Radius.circular(20) : Radius.zero,
                    ),
                  ),
                  child: Container(
                    margin: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isStart 
                          ? theme.colorScheme.primary 
                          : (isToday && !isSelected ? theme.colorScheme.surface : Colors.transparent),
                      border: isToday && !isStart
                          ? Border.all(color: theme.colorScheme.primary, width: 1.5)
                          : null,
                    ),
                    child: Center(
                      child: Text(
                        '$dayNum',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: isStart ? Colors.white : (isSelected ? theme.colorScheme.primary : theme.colorScheme.onSurface),
                          fontWeight: isStart || isToday ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
