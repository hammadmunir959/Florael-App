import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/spacing.dart';

import '../../domain/cycle_entities.dart';
import '../providers/cycle_providers.dart';
import 'package:florael/modules/symptom_mood/domain/symptom_mood_entities.dart';
import 'package:florael/modules/symptom_mood/presentation/providers/symptom_mood_providers.dart';

/// Log Period Entry screen — design.md §8.1, wireframe §10.3
/// Presented as a bottom sheet (or full screen on small devices).
class LogPeriodScreen extends ConsumerStatefulWidget {
  const LogPeriodScreen({super.key, this.existingEntry});

  /// If provided, screen pre-fills with existing entry data (edit mode)
  final CycleEntry? existingEntry;

  @override
  ConsumerState<LogPeriodScreen> createState() => _LogPeriodScreenState();
}

class _LogPeriodScreenState extends ConsumerState<LogPeriodScreen> {
  DateTime? _startDate;
  DateTime? _endDate;
  FlowLevel? _flowLevel;
  int _painLevel = 0; // 0-10
  bool _isSaving = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    if (widget.existingEntry != null) {
      _startDate = widget.existingEntry!.startDate;
      _endDate = widget.existingEntry!.endDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary =
        isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary =
        isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final accentColor =
        isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight;
    final bgColor =
        isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;

    return Container(
      color: bgColor,
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s24),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              // ── Drag handle ──────────────────────────────────────────────
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.borderSubtleDark
                        : AppColors.borderSubtleLight,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.s16),

              // ── Title row ────────────────────────────────────────────────
              Row(
                children: [
                  Text(
                    widget.existingEntry != null
                        ? 'Edit Period'
                        : 'Log Period',
                    style: AppTypography.h1(textPrimary),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.close, color: textSecondary),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.s24),

              // ── Error message ─────────────────────────────────────────────
              if (_errorMessage != null) ...[
                Container(
                  padding: const EdgeInsets.all(AppSpacing.s12),
                  decoration: BoxDecoration(
                    color: (isDark
                            ? AppColors.signalErrorDark
                            : AppColors.signalErrorLight)
                        .withAlpha(25),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isDark
                          ? AppColors.signalErrorDark
                          : AppColors.signalErrorLight,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.error_outline,
                          color: isDark
                              ? AppColors.signalErrorDark
                              : AppColors.signalErrorLight,
                          size: 18),
                      const SizedBox(width: AppSpacing.s8),
                      Expanded(
                        child: Text(
                          _errorMessage!,
                          style: AppTypography.bodySmall(isDark
                              ? AppColors.signalErrorDark
                              : AppColors.signalErrorLight),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.s16),
              ],

              // ── Period Date ────────────────────────────────────────────────
              Text('Start Date', style: AppTypography.label(textSecondary)),
              const SizedBox(height: AppSpacing.s8),
              _DatePickerChip(
                date: _startDate,
                placeholder: 'Select start date',
                onTap: () => _pickDate(context, isStart: true),
                accentColor: accentColor,
                textPrimary: textPrimary,
                textSecondary: textSecondary,
                isDark: isDark,
              ),
              const SizedBox(height: AppSpacing.s16),
              Text('End Date (Optional)', style: AppTypography.label(textSecondary)),
              const SizedBox(height: AppSpacing.s8),
              _DatePickerChip(
                date: _endDate,
                placeholder: 'Select end date',
                onTap: () => _pickDate(context, isStart: false),
                accentColor: accentColor,
                textPrimary: textPrimary,
                textSecondary: textSecondary,
                isDark: isDark,
              ),
              const SizedBox(height: AppSpacing.s20),

              // ── Flow intensity ────────────────────────────────────────────
              Text('Flow intensity', style: AppTypography.label(textSecondary)),
              const SizedBox(height: AppSpacing.s8),
              _FlowSelector(
                selected: _flowLevel,
                onSelected: (level) => setState(() => _flowLevel = level),
                accentColor: accentColor,
                textPrimary: textPrimary,
                isDark: isDark,
              ),
              const SizedBox(height: AppSpacing.s20),

              // ── Pain Level ────────────────────────────────────────────────
              Text('Pain / Cramps (0-10)', style: AppTypography.label(textSecondary)),
              Slider(
                value: _painLevel.toDouble(),
                min: 0,
                max: 10,
                divisions: 10,
                activeColor: accentColor,
                inactiveColor: isDark ? AppColors.bgSubtleDark : AppColors.bgSubtleLight,
                label: _painLevel.toString(),
                onChanged: (val) {
                  setState(() {
                    _painLevel = val.toInt();
                  });
                },
              ),
              const SizedBox(height: AppSpacing.s32),

              // ── Save button ───────────────────────────────────────────────
              SizedBox(
                width: double.infinity,
                height: AppSpacing.minTapTarget,
                child: ElevatedButton(
                  onPressed: _startDate == null || _isSaving ? null : _save,
                  child: _isSaving
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2),
                        )
                      : Text(
                          widget.existingEntry != null
                              ? 'Update Period'
                              : 'Save Period',
                        ),
                ),
              ),
              const SizedBox(height: AppSpacing.s16),
            ],
          ),
        ),
      ),
    ),
  );
}

  Future<void> _pickDate(BuildContext context, {required bool isStart}) async {
    final now = DateTime.now();
    final initial = isStart
        ? (_startDate ?? now)
        : (_endDate ?? (_startDate ?? now));
    final first = isStart ? DateTime(2010) : (_startDate ?? DateTime(2010));
    final last = now;

    final picked = await showDatePicker(
      context: context,
      initialDate: initial.isAfter(last) ? last : initial,
      firstDate: first,
      lastDate: last,
    );
    if (picked == null) return;

    setState(() {
      _errorMessage = null;
      if (isStart) {
        _startDate = picked;
        // Clear end date if it's before new start date
        if (_endDate != null && _endDate!.isBefore(picked)) {
          _endDate = null;
        }
      } else {
        _endDate = picked;
      }
    });
  }

  Future<void> _save() async {
    if (_startDate == null) return;

    setState(() {
      _isSaving = true;
      _errorMessage = null;
    });

    final entry = CycleEntry(
      id: widget.existingEntry?.id,
      startDate: _startDate!,
      endDate: _endDate,
      source: CycleSource.manual,
    );

    final repo = ref.read(cycleRepositoryProvider);

    try {
      if (widget.existingEntry != null) {
        await repo.updateCycleEntry(entry);
      } else {
        await repo.saveCycleEntry(entry);
      }
      
      // Save logs
      if (_flowLevel != null || _painLevel > 0) {
        final end = _endDate ?? _startDate!;
        int days = end.difference(_startDate!).inDays + 1;
        final dailyRepo = ref.read(dailyLogRepositoryProvider);
        for (int i = 0; i < days; i++) {
          final logDate = _startDate!.add(Duration(days: i));
          
          final symptoms = <String>[];
          if (_painLevel >= 8) {
            symptoms.add('severe_cramps');
          } else if (_painLevel >= 5) {
            symptoms.add('cramps');
          } else if (_painLevel > 0) {
            symptoms.add('mild_cramps');
          }
          
          final log = DailyLog(
            date: logDate,
            flowLevel: _flowLevel?.name,
            symptoms: symptoms,
          );
          await dailyRepo.saveLog(log);
        }
      }

      if (mounted) Navigator.pop(context);
    } on CycleOverlapException catch (e) {
      setState(() {
        _errorMessage = e.message;
        _isSaving = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'Something went wrong. Please try again.';
        _isSaving = false;
      });
    }
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _DatePickerChip extends StatelessWidget {
  const _DatePickerChip({
    required this.date,
    required this.placeholder,
    required this.onTap,
    required this.accentColor,
    required this.textPrimary,
    required this.textSecondary,
    required this.isDark,
  });

  final DateTime? date;
  final String placeholder;
  final VoidCallback? onTap;
  final Color accentColor, textPrimary, textSecondary;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final borderColor =
        isDark ? AppColors.borderSubtleDark : AppColors.borderSubtleLight;
    final bgColor =
        isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: AppSpacing.minTapTarget,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: date != null ? accentColor : borderColor,
            width: date != null ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.calendar_today_outlined,
              size: 18,
              color: date != null ? accentColor : textSecondary,
            ),
            const SizedBox(width: AppSpacing.s12),
            Text(
              date != null
                  ? DateFormat('MMM d, yyyy').format(date!)
                  : placeholder,
              style: AppTypography.body(
                  date != null ? textPrimary : textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}

class _FlowSelector extends StatelessWidget {
  const _FlowSelector({
    required this.selected,
    required this.onSelected,
    required this.accentColor,
    required this.textPrimary,
    required this.isDark,
  });

  final FlowLevel? selected;
  final ValueChanged<FlowLevel> onSelected;
  final Color accentColor, textPrimary;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: FlowLevel.values.map((level) {
        final isSelected = selected == level;
        return Expanded(
          child: GestureDetector(
            onTap: () => onSelected(level),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              height: AppSpacing.minTapTarget,
              decoration: BoxDecoration(
                color: isSelected
                    ? accentColor
                    : (isDark
                        ? AppColors.bgSubtleDark
                        : AppColors.bgSubtleLight),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isSelected
                      ? accentColor
                      : (isDark
                          ? AppColors.borderSubtleDark
                          : AppColors.borderSubtleLight),
                ),
              ),
              child: Center(
                child: Text(
                  level.displayName,
                  style: AppTypography.label(
                    isSelected
                        ? Colors.white
                        : (isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
