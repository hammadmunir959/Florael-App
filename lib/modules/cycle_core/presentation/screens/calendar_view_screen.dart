import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/spacing.dart';
import '../../domain/cycle_entities.dart';
import '../providers/cycle_providers.dart';
import 'package:florael/app/presentation/screens/daily_checkin_screen.dart';
import 'package:florael/modules/symptom_mood/presentation/providers/symptom_mood_providers.dart';


/// Calendar View screen — design.md §8.1, wireframe §10.2
/// Month grid with color-coded day cells for period, fertile, ovulation, today.
class CalendarViewScreen extends ConsumerStatefulWidget {
  const CalendarViewScreen({super.key});

  @override
  ConsumerState<CalendarViewScreen> createState() => _CalendarViewScreenState();
}

class _CalendarViewScreenState extends ConsumerState<CalendarViewScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final cyclesAsync = ref.watch(cycleListProvider);
    final predictionAsync = ref.watch(predictionStreamProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: cyclesAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Error: $e')),
          data: (cycles) {
            final prediction = predictionAsync.valueOrNull;
            final dayData = _buildDayData(cycles, prediction);
            
            // Generate months for infinite scrolling (e.g., 12 past, 12 future)
            final now = DateTime.now();
            final months = List.generate(24, (index) {
              return DateTime(now.year, now.month - 12 + index, 1);
            });

            return Column(
              children: [
                // Global Weekday Header
                _WeekdayHeader(isDark: isDark),
                
                // Scrolling Calendar
                Expanded(
                  child: ListView.builder(
                    itemCount: months.length,
                    // Start roughly in the middle (current month)
                    controller: ScrollController(initialScrollOffset: 12 * 320.0), // rough estimate of month height
                    itemBuilder: (context, index) {
                      final month = months[index];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding, vertical: AppSpacing.s16),
                            child: Text(
                              DateFormat('MMMM yyyy').format(month),
                              style: AppTypography.h2(isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight).copyWith(fontSize: 18),
                            ),
                          ),
                          _MonthGrid(
                            month: month,
                            dayData: dayData,
                            isDark: isDark,
                            onDayTap: (date) => _showDaySheet(context, date, dayData[date]),
                          ),
                          const SizedBox(height: AppSpacing.s16),
                        ],
                      );
                    },
                  ),
                ),
                _Legend(isDark: isDark),
              ],
            );
          },
        ),
      ),
    );
  }

  /// Builds a map of date → DayType for efficient calendar cell lookups.
  Map<DateTime, _DayType> _buildDayData(
    List<CycleEntry> cycles,
    PredictionSnapshot? prediction,
  ) {
    final data = <DateTime, _DayType>{};

    // Logged period days
    for (final c in cycles) {
      final start = _dateOnly(c.startDate);
      final end = c.endDate != null ? _dateOnly(c.endDate!) : start;
      for (var d = start;
          !d.isAfter(end);
          d = d.add(const Duration(days: 1))) {
        data[d] = _DayType.period;
      }
    }

    // Predicted future cycles (1-year horizon)
    if (prediction != null) {
      DateTime? previousEnd;
      if (cycles.isNotEmpty) {
        final c = cycles.last;
        previousEnd = c.endDate ?? c.startDate.add(Duration(days: prediction.averagePeriodLength.round() - 1));
      }

      for (final cycle in prediction.futureCycles) {
        // Predicted Period
        var d = _dateOnly(cycle.periodStart);
        final pEnd = _dateOnly(cycle.periodEnd);
        while (!d.isAfter(pEnd)) {
          if (!data.containsKey(d)) data[d] = _DayType.predictedPeriod;
          d = d.add(const Duration(days: 1));
        }

        // Fertile Window
        d = _dateOnly(cycle.fertileWindowStart);
        final fEnd = _dateOnly(cycle.fertileWindowEnd);
        while (!d.isAfter(fEnd)) {
          if (!data.containsKey(d)) data[d] = _DayType.fertile;
          d = d.add(const Duration(days: 1));
        }

        // Ovulation (overwrites fertile)
        data[_dateOnly(cycle.ovulationDate)] = _DayType.ovulation;

        // Follicular (from end of previous period to start of this fertile window)
        if (previousEnd != null) {
          d = _dateOnly(previousEnd).add(const Duration(days: 1));
          final follEnd = _dateOnly(cycle.fertileWindowStart).subtract(const Duration(days: 1));
          while (!d.isAfter(follEnd)) {
            if (!data.containsKey(d)) data[d] = _DayType.follicular;
            d = d.add(const Duration(days: 1));
          }
        }

        // Luteal (from end of fertile window to start of NEXT predicted period)
        d = _dateOnly(cycle.fertileWindowEnd).add(const Duration(days: 1));
        // Wait, the next period is for the NEXT cycle. 
        // Luteal is between THIS fertile window and the NEXT period.
        // Actually `periodStart` here is the period of THIS cycle (the one that just started).
        // So luteal phase is between THIS fertile window and the NEXT cycle's period start.
        // I will calculate Luteal below by iterating again or just handling it by saving previous fertile window.
      }

      // We need a second pass to fill Luteal Phase (between cycle[i].fertileWindowEnd and cycle[i+1].periodStart)
      for (int i = 0; i < prediction.futureCycles.length; i++) {
        final cycle = prediction.futureCycles[i];
        final nextStart = (i + 1 < prediction.futureCycles.length) 
            ? prediction.futureCycles[i+1].periodStart 
            : cycle.periodStart.add(Duration(days: prediction.averageCycleLength.round()));
            
        var d = _dateOnly(cycle.fertileWindowEnd).add(const Duration(days: 1));
        final lutEnd = _dateOnly(nextStart).subtract(const Duration(days: 1));
        while (!d.isAfter(lutEnd)) {
          if (!data.containsKey(d)) data[d] = _DayType.luteal;
          d = d.add(const Duration(days: 1));
        }

        // Set previousEnd for Follicular calculation of the NEXT iteration
        previousEnd = cycle.periodEnd;
      }
    }

    return data;
  }

  void _showDaySheet(
      BuildContext context, DateTime date, _DayType? dayType) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _DayBottomSheet(date: date, dayType: dayType),
    );
  }

  static DateTime _dateOnly(DateTime dt) =>
      DateTime(dt.year, dt.month, dt.day);
}

// ── Day data types ────────────────────────────────────────────────────────────

enum _DayType { period, predictedPeriod, fertile, ovulation, follicular, luteal }

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _WeekdayHeader extends StatelessWidget {
  const _WeekdayHeader({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    const days = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.screenPadding, vertical: AppSpacing.s8),
      child: Row(
        children: days
            .map((d) => Expanded(
                  child: Center(
                    child: Text(
                      d,
                      style: AppTypography.label(isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight),
                    ),
                  ),
                ))
            .toList(),
      ),
    );
  }
}

class _MonthGrid extends StatelessWidget {
  const _MonthGrid({
    required this.month,
    required this.dayData,
    required this.isDark,
    required this.onDayTap,
  });

  final DateTime month;
  final Map<DateTime, _DayType> dayData;
  final bool isDark;
  final ValueChanged<DateTime> onDayTap;

  @override
  Widget build(BuildContext context) {
    final firstDay = DateTime(month.year, month.month, 1);
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final startWeekday = firstDay.weekday % 7; // Sunday = 0
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);

    final cells = <Widget>[];

    // Leading empty cells
    for (int i = 0; i < startWeekday; i++) {
      cells.add(const SizedBox());
    }

    // Day cells
    for (int day = 1; day <= daysInMonth; day++) {
      final date = DateTime(month.year, month.month, day);
      final type = dayData[date];
      final isToday = date == todayDate;
      cells.add(_DayCell(
        day: day,
        type: type,
        isToday: isToday,
        isDark: isDark,
        onTap: () => onDayTap(date),
      ));
    }

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 7,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
      children: cells,
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.type,
    required this.isToday,
    required this.isDark,
    required this.onTap,
  });

  final int day;
  final _DayType? type;
  final bool isToday, isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Color? bgColor;
    Color textColor = isDark ? Colors.white : Colors.black87;
    bool isDashed = false;
    bool showDot = false;
    bool isPeriod = false;

    switch (type) {
      case _DayType.period:
        bgColor = const Color(0xFFE57373); // Solid premium red
        textColor = Colors.white;
        isPeriod = true;
      case _DayType.predictedPeriod:
        isDashed = true;
        textColor = const Color(0xFFE57373);
      case _DayType.fertile:
        bgColor = const Color(0xFF81C784).withValues(alpha: 0.2); // Light green
        textColor = const Color(0xFF81C784);
      case _DayType.ovulation:
        bgColor = const Color(0xFFFFB74D); // Solid orange
        textColor = Colors.white;
        showDot = true;
      case _DayType.follicular:
        bgColor = const Color(0xFF64B5F6).withValues(alpha: 0.2); // Light blue
        textColor = const Color(0xFF64B5F6);
      case _DayType.luteal:
        bgColor = const Color(0xFFBA68C8).withValues(alpha: 0.2); // Light purple
        textColor = const Color(0xFFBA68C8);
      case null:
        break;
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: bgColor,
          shape: BoxShape.circle,
          border: isToday
              ? Border.all(
                  color: isDark ? Colors.white : Colors.black87,
                  width: 2,
                )
              : isDashed
                  ? Border.all(
                      color: const Color(0xFFE57373),
                      strokeAlign: BorderSide.strokeAlignInside,
                    )
                  : null,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (isPeriod)
              const Icon(Icons.water_drop, color: Colors.white, size: 20)
            else
              Text(
                '$day',
                style: AppTypography.bodySmall(textColor).copyWith(fontWeight: FontWeight.bold),
              ),
            if (showDot)
              Positioned(
                bottom: 4,
                child: Container(
                  width: 4,
                  height: 4,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: AppSpacing.s12,
        bottom: 80, // Prevent overlap with FloatingActionButton
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
        child: Row(
          children: [
            _LegendItem(
              color: const Color(0xFFE57373),
              label: 'Period',
            ),
            const SizedBox(width: 8),
            _LegendItem(
              color: const Color(0xFF81C784),
              label: 'Fertile',
            ),
            const SizedBox(width: 8),
            _LegendItem(
              color: const Color(0xFFFFB74D),
              label: 'Ovulation',
            ),
            const SizedBox(width: 8),
            _LegendItem(
              color: const Color(0xFF64B5F6),
              label: 'Follicular',
            ),
            const SizedBox(width: 8),
            _LegendItem(
              color: const Color(0xFFBA68C8),
              label: 'Luteal',
            ),
            const SizedBox(width: 8),
            _LegendItem(
              color: isDark ? Colors.white : Colors.black87,
              label: 'Today',
              outlined: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({
    required this.color,
    required this.label,
    this.outlined = false,
  });

  final Color color;
  final String label;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: outlined ? Colors.transparent : color.withAlpha(isDark ? 30 : 20),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: outlined ? color : color.withAlpha(isDark ? 80 : 60),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: outlined ? Colors.transparent : color,
              border: outlined ? Border.all(color: color, width: 2) : null,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTypography.label(color).copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _DayBottomSheet extends ConsumerWidget {
  const _DayBottomSheet({required this.date, this.dayType});

  final DateTime date;
  final _DayType? dayType;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final surfaceColor = isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final targetDay = DateTime(date.year, date.month, date.day);
    final daysDifference = today.difference(targetDay).inDays;
    
    // Can only log for today or up to 7 days in the past
    final canLog = daysDifference >= 0 && daysDifference <= 7;

    String subtitle = 'No logs for this day';
    String description = 'Track your period to receive accurate cycle predictions.';
    IconData iconData = Icons.calendar_today_outlined;
    Color phaseColor = textSecondary;

    if (dayType == _DayType.period || dayType == _DayType.predictedPeriod) {
      subtitle = dayType == _DayType.period ? 'Period' : 'Predicted Period';
      description = 'Your menstrual phase. Rest and gentle movement can help ease discomfort. It is normal to feel more fatigued.';
      iconData = Icons.water_drop_outlined;
      phaseColor = isDark ? AppColors.signalPeriodDark : AppColors.signalPeriodLight;
    } else if (dayType == _DayType.fertile) {
      subtitle = 'Fertile Window';
      description = 'You are in your fertile window. Pregnancy is most likely to occur if intercourse happens during these days.';
      iconData = Icons.spa_outlined;
      phaseColor = isDark ? AppColors.signalFertileDark : AppColors.signalFertileLight;
    } else if (dayType == _DayType.ovulation) {
      subtitle = 'Ovulation Day';
      description = 'An egg is released from the ovary. Energy tends to peak today. This is the most fertile day of your cycle.';
      iconData = Icons.wb_sunny_outlined;
      phaseColor = isDark ? AppColors.signalOvulationDark : AppColors.signalOvulationLight;
    } else if (dayType == _DayType.follicular) {
      subtitle = 'Follicular Phase';
      description = 'Estrogen begins to rise. Energy tends to increase — a great time for new projects and challenging workouts.';
      iconData = Icons.trending_up_outlined;
      phaseColor = isDark ? Colors.blue.shade200 : Colors.blue.shade700;
    } else if (dayType == _DayType.luteal) {
      subtitle = 'Luteal Phase';
      description = 'Progesterone rises, which may slow you down. You may feel the need for more rest and reflection. That is perfectly normal.';
      iconData = Icons.nightlight_round_outlined;
      phaseColor = isDark ? Colors.purple.shade300 : Colors.purple.shade700;
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s24, vertical: AppSpacing.s16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 48,
                height: 5,
                decoration: BoxDecoration(
                  color: isDark ? AppColors.borderSubtleDark : AppColors.borderSubtleLight,
                  borderRadius: BorderRadius.circular(2.5),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.s24),
            
            // Header Row
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: phaseColor.withAlpha(40),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(iconData, color: phaseColor, size: 28),
                ),
                const SizedBox(width: AppSpacing.s16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        DateFormat('EEEE, MMMM d').format(date),
                        style: AppTypography.h2(textPrimary),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: phaseColor.withAlpha(isDark ? 30 : 20),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: phaseColor.withAlpha(isDark ? 100 : 80)),
                        ),
                        child: Text(
                          subtitle.toUpperCase(),
                          style: AppTypography.label(phaseColor).copyWith(fontSize: 10, letterSpacing: 0.5),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: AppSpacing.s20),
            
            // Description box
            Container(
              padding: const EdgeInsets.all(AppSpacing.cardPadding),
              decoration: BoxDecoration(
                color: surfaceColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: isDark ? AppColors.borderSubtleDark : AppColors.borderSubtleLight),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    description,
                    style: AppTypography.bodySmall(textSecondary).copyWith(height: 1.5),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: AppSpacing.s24),

            // ── Daily Log Integration ──
            Consumer(
              builder: (context, ref, child) {
                final logAsync = ref.watch(dailyLogProvider(targetDay));
                return logAsync.when(
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (e, _) => const SizedBox.shrink(),
                  data: (log) {
                    final hasData = log.symptoms.isNotEmpty || log.moodScore != null || log.waterGlasses > 0 || log.sleepHours != null;
                    if (!hasData) return const SizedBox.shrink();

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('MY LOGS', style: AppTypography.label(textSecondary).copyWith(letterSpacing: 1.1)),
                        const SizedBox(height: AppSpacing.s12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            if (log.flowLevel != null) _buildLogChip('Flow: ${log.flowLevel![0].toUpperCase()}${log.flowLevel!.substring(1)}', Icons.water_drop, Colors.red, isDark),
                            if (log.moodScore != null) _buildLogChip('Mood: ${log.moodScore}/5', Icons.mood, Colors.orange, isDark),
                            if (log.sleepHours != null) _buildLogChip('${log.sleepHours}h Sleep', Icons.bedtime, Colors.indigo, isDark),
                            if (log.waterGlasses > 0) _buildLogChip('${log.waterGlasses} Glasses', Icons.local_drink, Colors.blue, isDark),
                            if (log.bbt != null) _buildLogChip('${log.bbt}° BBT', Icons.thermostat, Colors.teal, isDark),
                            for (final sym in log.symptoms) _buildLogChip(sym, Icons.healing, Colors.purple, isDark),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.s24),
                      ],
                    );
                  },
                );
              },
            ),
            
            if (canLog)
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DailyCheckInScreen(date: date, dayType: dayType),
                      ),
                    );
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('Daily Check-in', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            
            if (canLog) const SizedBox(height: AppSpacing.s8),
          ],
        ),
      ),
    );
  }

  Widget _buildLogChip(String label, IconData icon, Color baseColor, bool isDark) {
    final bgColor = baseColor.withAlpha(isDark ? 30 : 20);
    final fgColor = isDark ? baseColor.withAlpha(200) : baseColor.withAlpha(255);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: baseColor.withAlpha(isDark ? 50 : 40)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: fgColor),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: fgColor,
            ),
          ),
        ],
      ),
    );
  }
}
