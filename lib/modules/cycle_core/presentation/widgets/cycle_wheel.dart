import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/cycle_entities.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';


/// The interactive circular cycle wheel hero component
class CycleWheel extends StatefulWidget {
  const CycleWheel({
    super.key,
    required this.cycleDay,
    required this.phase,
    required this.totalCycleDays,
    this.lastCycleStart,
  });

  final int cycleDay;
  final CyclePhase phase;
  final int totalCycleDays;
  final DateTime? lastCycleStart;

  @override
  State<CycleWheel> createState() => _CycleWheelState();
}

class _CycleWheelState extends State<CycleWheel>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _progressAnim;
  
  CyclePhase? _tappedPhase;
  DateTime? _tappedStart;
  DateTime? _tappedEnd;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _progressAnim = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  
  void _handleTap(Offset localPosition, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final dx = localPosition.dx - center.dx;
    final dy = localPosition.dy - center.dy;
    
    // Tap in center resets the view
    final distance = math.sqrt(dx * dx + dy * dy);
    if (distance < size.width / 2 - 30) {
      setState(() {
        _tappedPhase = null;
      });
      return;
    }

    var angle = math.atan2(dy, dx);
    angle = angle + math.pi / 2;
    if (angle < 0) angle += 2 * math.pi;
    
    final fraction = angle / (2 * math.pi);
    final tappedDay = (fraction * widget.totalCycleDays).ceil().clamp(1, widget.totalCycleDays);

    final ovulationDay = widget.totalCycleDays - 13;
    CyclePhase tappedPhase;
    int startD = 1;
    int endD = 1;
    
    if (tappedDay <= 5) {
      tappedPhase = CyclePhase.menstruation;
      startD = 1; endD = 5;
    } else if (tappedDay >= ovulationDay - 5 && tappedDay <= ovulationDay + 1) {
      tappedPhase = CyclePhase.ovulation; // Using ovulation to represent fertile window here
      startD = ovulationDay - 5; endD = ovulationDay + 1;
    } else if (tappedDay < ovulationDay - 5) {
      tappedPhase = CyclePhase.follicular;
      startD = 6; endD = ovulationDay - 6;
    } else {
      tappedPhase = CyclePhase.luteal;
      startD = ovulationDay + 2; endD = widget.totalCycleDays;
    }

    setState(() {
      _tappedPhase = tappedPhase;
      if (widget.lastCycleStart != null) {
        _tappedStart = widget.lastCycleStart!.add(Duration(days: startD - 1));
        _tappedEnd = widget.lastCycleStart!.add(Duration(days: endD - 1));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    String centerTitle = _tappedPhase != null ? _tappedPhase!.displayName : widget.phase.displayName;
    if (_tappedPhase == CyclePhase.ovulation) centerTitle = 'Fertile Window';
    if (widget.phase == CyclePhase.ovulation && _tappedPhase == null) centerTitle = 'Fertile Window';

    return SizedBox(
      width: 240,
      height: 240,
      child: GestureDetector(
        onTapUp: (details) => _handleTap(details.localPosition, const Size(240, 240)),
        child: AnimatedBuilder(
          animation: _progressAnim,
          builder: (context, _) {
            return CustomPaint(
              painter: _WheelPainter(
                cycleDay: widget.cycleDay,
                phase: widget.phase,
                totalCycleDays: widget.totalCycleDays,
                progress: _progressAnim.value,
                isDark: isDark,
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      centerTitle,
                      style: AppTypography.display(
                        isDark
                            ? AppColors.textPrimaryDark
                            : AppColors.textPrimaryLight,
                      ).copyWith(fontSize: 28, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.bgSubtleDark : AppColors.bgSubtleLight,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: _tappedPhase != null && _tappedStart != null
                        ? Text(
                            '${DateFormat('MMM d').format(_tappedStart!)} - ${DateFormat('MMM d').format(_tappedEnd!)}',
                            style: AppTypography.body(
                              isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                            ).copyWith(fontWeight: FontWeight.bold),
                          )
                        : Text(
                            widget.cycleDay > widget.totalCycleDays ? 'Late' : 'Day ${widget.cycleDay}',
                            style: AppTypography.bodySmall(
                              isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                            ).copyWith(
                              color: widget.cycleDay > widget.totalCycleDays 
                                ? (isDark ? AppColors.signalErrorDark : AppColors.signalErrorLight)
                                : null,
                            ),
                          ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _WheelPainter extends CustomPainter {
  const _WheelPainter({
    required this.cycleDay,
    required this.phase,
    required this.totalCycleDays,
    required this.progress,
    required this.isDark,
  });

  final int cycleDay;
  final CyclePhase phase;
  final int totalCycleDays;
  final double progress;
  final bool isDark;

  Color get _accentColor => isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight;

  Color _getColorForDay(int day, int totalDays, int periodDays) {
    final ovulationDay = totalDays - 13;
    if (day <= periodDays) {
      return (isDark ? AppColors.signalPeriodDark : AppColors.signalPeriodLight).withAlpha(180);
    }
    if (day == ovulationDay) {
      return (isDark ? AppColors.signalOvulationDark : AppColors.signalOvulationLight).withAlpha(180);
    }
    if (day >= ovulationDay - 5 && day <= ovulationDay + 1) {
      return (isDark ? AppColors.signalFertileDark : AppColors.signalFertileLight).withAlpha(180);
    }
    if (day < ovulationDay - 5) {
      return (isDark ? Colors.blue.shade900 : Colors.blue.shade200).withAlpha(120);
    }
    return (isDark ? Colors.purple.shade900 : Colors.purple.shade200).withAlpha(120);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 24;
    const strokeWidth = 18.0;

    final total = totalCycleDays;
    final arcSweep = 2 * math.pi / total;
    
    for (int i = 1; i <= total; i++) {
      final paint = Paint()
        ..color = _getColorForDay(i, total, 5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;
      
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2 + (i - 1) * arcSweep + 0.02,
        arcSweep - 0.04,
        false,
        paint,
      );
    }

    // Clock hand / Marker dot
    final fraction = ((cycleDay - 0.5) / totalCycleDays).clamp(0.0, 1.0) * progress;
    final angle = -math.pi / 2 + 2 * math.pi * fraction;
    
    final dotOffset = Offset(
      center.dx + radius * math.cos(angle),
      center.dy + radius * math.sin(angle),
    );
    
    // Draw an elegant "pin" pointing to today
    final pinPaint = Paint()
      ..color = (isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight)
      ..style = PaintingStyle.fill;
      
    canvas.drawCircle(dotOffset, 14, pinPaint);
    
    final innerPin = Paint()
      ..color = _accentColor
      ..style = PaintingStyle.fill;
      
    canvas.drawCircle(dotOffset, 9, innerPin);
    
    // Draw 'Today' text outside the pin
    final textPainter = TextPainter(
      text: TextSpan(
        text: 'Today',
        style: TextStyle(
          color: (isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: ui.TextDirection.ltr,
    );
    textPainter.layout();
    
    // Offset the text further out
    final textOffsetRadius = radius + 28;
    final textDx = center.dx + textOffsetRadius * math.cos(angle) - textPainter.width / 2;
    final textDy = center.dy + textOffsetRadius * math.sin(angle) - textPainter.height / 2;
    
    textPainter.paint(canvas, Offset(textDx, textDy));
  }

  @override
  bool shouldRepaint(_WheelPainter old) =>
      old.progress != progress ||
      old.cycleDay != cycleDay ||
      old.phase != phase;
}

class CycleWheelEmpty extends StatelessWidget {
  const CycleWheelEmpty({super.key, required this.onLogPressed});

  final VoidCallback onLogPressed;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor =
        isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final accentColor =
        isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight;

    return SizedBox(
      width: 240,
      height: 240,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isDark ? Colors.white.withValues(alpha: 0.2) : Colors.black.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.water_drop_outlined, color: accentColor, size: 48),
            const SizedBox(height: 16),
            Text(
              'Log your\nfirst period',
              textAlign: TextAlign.center,
              style: AppTypography.bodySmall(textColor.withValues(alpha: 0.8)),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: onLogPressed,
              child: Text('+ Log now',
                  style: AppTypography.label(accentColor)),
            ),
          ],
        ),
      ),
    );
  }
}
