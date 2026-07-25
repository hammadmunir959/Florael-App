import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:florael/core/theme/app_colors.dart';
import 'package:florael/core/theme/app_typography.dart';
import 'package:florael/core/theme/spacing.dart';
import 'package:florael/modules/cycle_core/domain/cycle_entities.dart';
import 'package:florael/modules/cycle_core/presentation/providers/cycle_providers.dart';
import 'package:florael/modules/symptom_mood/domain/symptom_mood_entities.dart';
import 'package:florael/modules/symptom_mood/presentation/providers/symptom_mood_providers.dart';
import 'symptom_collection_sheet.dart';

class DailyCheckInScreen extends ConsumerStatefulWidget {
  const DailyCheckInScreen({super.key, required this.date, this.dayType});

  final DateTime date;
  final dynamic dayType; // Accepting dynamic to avoid importing private enum, though we will rely on CyclePhase.

  @override
  ConsumerState<DailyCheckInScreen> createState() => _DailyCheckInScreenState();
}

class _DailyCheckInScreenState extends ConsumerState<DailyCheckInScreen> {
  DailyLog? _log;
  bool _isLoading = true;
  bool _periodHappened = false;

  @override
  void initState() {
    super.initState();
    // Record that the user opened the check-in screen today
    if (widget.date.year == DateTime.now().year &&
        widget.date.month == DateTime.now().month &&
        widget.date.day == DateTime.now().day) {
      ref.read(dailyLogRepositoryProvider).markCheckinStarted(widget.date);
    }
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    
    // 1. Load DailyLog (symptoms, mood, flowLevel)
    final log = await ref.read(dailyLogProvider(widget.date).future);
    
    // 2. Load Phase to pre-fill toggle if it's empty
    final phase = await ref.read(dailyLogCyclePhaseProvider(widget.date).future);
    
    setState(() {
      _log = log.copyWith();
      // If user previously logged a flow, or if it's currently predicted as menstruation.
      _periodHappened = _log?.flowLevel != null || phase == CyclePhase.menstruation;
      _isLoading = false;
    });
  }

  void _updateLog(DailyLog Function(DailyLog current) updater) {
    if (_log == null) return;
    setState(() {
      _log = updater(_log!);
    });
  }

  Future<void> _saveLog() async {
    if (_log == null) return;
    
    // If period happened, ensure we have a flow level or at least keep the existing one.
    // We will save to DailyLog repository.
    DailyLog logToSave = _log!;
    if (!_periodHappened) {
      logToSave = logToSave.copyWith(clearFlowLevel: true);
    } else if (logToSave.flowLevel == null) {
      logToSave = logToSave.copyWith(flowLevel: 'medium'); // Default if not selected
    }

    await ref.read(dailyLogRepositoryProvider).saveLog(logToSave);
    
    // Also, if Period Happened, we should insert a PeriodDayLog in Cycle Core
    final cycleRepo = ref.read(cycleRepositoryProvider);
    if (_periodHappened) {
      final cycles = await cycleRepo.getCycleHistory();
      final logDate = DateTime(widget.date.year, widget.date.month, widget.date.day);
      
      CycleEntry? matchedCycle;
      
      for (final c in cycles) {
        final start = DateTime(c.startDate.year, c.startDate.month, c.startDate.day);
        final end = c.endDate != null ? DateTime(c.endDate!.year, c.endDate!.month, c.endDate!.day) : start;
        
        final daysDiffStart = logDate.difference(start).inDays;
        final daysDiffEnd = logDate.difference(end).inDays;
        
        // If logDate is within the cycle or adjacent by 1 day
        if (daysDiffStart >= -1 && daysDiffEnd <= 1) {
          matchedCycle = c;
          break;
        }
      }
      
      if (matchedCycle != null) {
        bool changed = false;
        var newStart = matchedCycle.startDate;
        var newEnd = matchedCycle.endDate ?? matchedCycle.startDate;
        
        final start = DateTime(newStart.year, newStart.month, newStart.day);
        final end = DateTime(newEnd.year, newEnd.month, newEnd.day);
        
        if (logDate.isBefore(start)) {
          newStart = widget.date;
          changed = true;
        }
        if (logDate.isAfter(end)) {
          newEnd = widget.date;
          changed = true;
        }
        
        if (changed) {
          try {
            await cycleRepo.updateCycleEntry(matchedCycle.copyWith(
              startDate: newStart,
              endDate: newEnd,
            ));
          } catch (e) {
            // Overlap might occur if we extend backwards into another cycle.
            // In a real app we'd merge them, but for now we ignore or show error.
          }
        }
      } else {
        // Create new cycle entry
        final entry = CycleEntry(
          startDate: widget.date,
          endDate: widget.date,
          source: CycleSource.manual,
        );
        try {
          await cycleRepo.saveCycleEntry(entry);
        } catch (e) {
          // Might overlap
        }
      }
    }

    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.bgPrimaryDark : AppColors.bgPrimaryLight;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final accentColor = isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight;
    
    final phaseAsync = ref.watch(dailyLogCyclePhaseProvider(widget.date));
    final currentPhase = phaseAsync.valueOrNull ?? CyclePhase.unknown;
    final customSymptoms = ref.watch(customSymptomsProvider).valueOrNull ?? [];

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        title: Text(
          DateFormat('EEEE, MMM d').format(widget.date),
          style: AppTypography.h2(textPrimary),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: TextButton(
              onPressed: _isLoading ? null : _saveLog,
              style: TextButton.styleFrom(
                backgroundColor: _isLoading ? Colors.transparent : accentColor.withValues(alpha: 0.1),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: Text('Save', style: AppTypography.label(_isLoading ? textPrimary.withValues(alpha: 0.5) : accentColor)),
            ),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding, vertical: AppSpacing.s16),
              children: [
                _buildPeriodToggle(isDark, textPrimary, accentColor),
                
                if (_periodHappened) ...[
                  _buildFlowSection(isDark, textPrimary, accentColor),
                ],
                
                _buildSymptomsSection(currentPhase, customSymptoms, isDark, textPrimary),
                _buildSexSection(isDark, textPrimary, accentColor),
                _buildMoodSection(isDark, textPrimary),
                _buildEnergySection(isDark, textPrimary, accentColor),
                _buildSleepSection(isDark, textPrimary, accentColor),
                _buildBbtSection(isDark, textPrimary, accentColor),
                _buildWaterSection(isDark, textPrimary, accentColor),
                _buildNoteSection(isDark, textPrimary, accentColor),
                const SizedBox(height: AppSpacing.s48),
              ],
            ),
    );
  }

  Widget _buildPeriodToggle(bool isDark, Color textPrimary, Color accentColor) {
    final periodColor = isDark ? AppColors.signalPeriodDark : AppColors.signalPeriodLight;

    return _CheckInCard(
      isDark: isDark,
      borderColor: _periodHappened ? periodColor.withValues(alpha: 0.5) : null,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: periodColor.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.water_drop, color: periodColor),
          ),
          const SizedBox(width: AppSpacing.s16),
          Expanded(
            child: Text('Period happened today', style: AppTypography.h2(textPrimary).copyWith(fontSize: 16)),
          ),
          Switch(
            value: _periodHappened,
          activeThumbColor: periodColor,
            onChanged: (val) {
              setState(() => _periodHappened = val);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFlowSection(bool isDark, Color textPrimary, Color accentColor) {
    final periodColor = isDark ? AppColors.signalPeriodDark : AppColors.signalPeriodLight;
    final flows = [
      {'val': 'spotting', 'label': 'Spotting'},
      {'val': 'light', 'label': 'Light'},
      {'val': 'medium', 'label': 'Medium'},
      {'val': 'heavy', 'label': 'Heavy'},
    ];

    return _CheckInCard(
      isDark: isDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('How is your flow today?', style: AppTypography.h2(textPrimary)),
          const SizedBox(height: AppSpacing.s16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: flows.map((f) {
              final isSelected = _log!.flowLevel == f['val'];
              return Expanded(
                child: GestureDetector(
                  onTap: () => _updateLog((l) => l.copyWith(flowLevel: f['val']!)),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? periodColor : (isDark ? AppColors.bgSubtleDark : AppColors.bgSubtleLight),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected ? Colors.transparent : (isDark ? Colors.white12 : Colors.black12),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      f['label']!,
                      style: TextStyle(
                        color: isSelected ? Colors.white : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSymptomsSection(CyclePhase currentPhase, List<String> customSymptoms, bool isDark, Color textPrimary) {
    final accent = isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight;
    final subtle = isDark ? AppColors.bgSubtleDark : AppColors.bgSubtleLight;

    // Intelligent symptoms based on phase
    List<String> suggestedSymptoms = [];
    switch (currentPhase) {
      case CyclePhase.menstruation:
        suggestedSymptoms = ['Cramps', 'Lower Back Pain', 'Fatigue', 'Headache', 'Bloating'];
        break;
      case CyclePhase.follicular:
        suggestedSymptoms = ['High Energy', 'Motivated', 'Focused', 'Glowing Skin'];
        break;
      case CyclePhase.ovulation:
        suggestedSymptoms = ['Ovulation Pain', 'High Libido', 'Increased Mucus', 'Confident'];
        break;
      case CyclePhase.luteal:
        suggestedSymptoms = ['Bloating', 'Breast Tenderness', 'Cravings', 'Brain Fog', 'Mood Swings'];
        break;
      default:
        suggestedSymptoms = ['Cramps', 'Headache', 'Bloating', 'Acne', 'Fatigue'];
    }

    // Merge with custom symptoms and currently selected symptoms so we don't hide them
    final allSymptoms = {...suggestedSymptoms, ...customSymptoms, ..._log!.symptoms}.toList();

    final List<Widget> chips = allSymptoms.map((sym) {
      final isSelected = _log!.symptoms.contains(sym);
      final textColor = isSelected ? Colors.white : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight);
      return GestureDetector(
        onTap: () {
          final newList = List<String>.from(_log!.symptoms);
          if (isSelected) { newList.remove(sym); } else { newList.add(sym); }
          _updateLog((l) => l.copyWith(symptoms: newList));
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? accent : subtle,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(sym, style: AppTypography.bodySmall(textColor)),
        ),
      );
    }).toList();

    // Add + chip
    chips.add(
      GestureDetector(
        onTap: _showAddCustomSymptomDialog,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: subtle.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: accent.withValues(alpha: 0.5)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.add, size: 16, color: accent),
              const SizedBox(width: 4),
              Text('Add', style: AppTypography.bodySmall(accent)),
            ],
          ),
        ),
      ),
    );

    return _CheckInCard(
      isDark: isDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text('Are you experiencing any symptoms?', style: AppTypography.h2(textPrimary).copyWith(fontSize: 16)),
              ),
              TextButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) => SymptomCollectionSheet(
                      initialSymptoms: _log!.symptoms,
                      onSave: (newSymptoms) {
                        _updateLog((l) => l.copyWith(symptoms: newSymptoms));
                      },
                    ),
                  );
                },
                child: Text('Edit', style: AppTypography.label(accent)),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s16),
          Wrap(
            spacing: AppSpacing.s8,
            runSpacing: AppSpacing.s8,
            children: chips,
          ),
        ],
      ),
    );
  }

  Future<void> _showAddCustomSymptomDialog() async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) {
        final isDark = Theme.of(ctx).brightness == Brightness.dark;
        return AlertDialog(
          backgroundColor: isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight,
          title: Text('Add Custom Symptom', style: AppTypography.h2(isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight)),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: InputDecoration(
              hintText: 'e.g. Sugar Craving',
              hintStyle: TextStyle(color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
            ),
            style: TextStyle(color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, controller.text),
              child: const Text('Add'),
            ),
          ],
        );
      },
    );

    if (result != null && result.trim().isNotEmpty) {
      await ref.read(customSymptomsProvider.notifier).addCustomSymptom(result);
      _updateLog((l) => l.copyWith(symptoms: [...l.symptoms, result.trim()]));
    }
  }

  Widget _buildSexSection(bool isDark, Color textPrimary, Color accentColor) {
    final activities = [
      {'val': 'protected', 'label': 'Protected', 'icon': Icons.shield_outlined},
      {'val': 'unprotected', 'label': 'Unprotected', 'icon': Icons.favorite_border},
      {'val': 'high_drive', 'label': 'High Drive', 'icon': Icons.local_fire_department_outlined},
      {'val': 'withdrawal', 'label': 'Withdrawal', 'icon': Icons.undo},
    ];

    return _CheckInCard(
      isDark: isDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.favorite, color: Colors.pinkAccent),
              const SizedBox(width: 8),
              Text('Did you have sex today?', style: AppTypography.h2(textPrimary)),
            ],
          ),
          const SizedBox(height: AppSpacing.s16),
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: activities.map((a) {
              final isSelected = _log!.sexActivity.contains(a['val']);
              return GestureDetector(
                onTap: () {
                  final newList = List<String>.from(_log!.sexActivity);
                  if (isSelected) {
                    newList.remove(a['val']);
                  } else {
                    newList.add(a['val'] as String);
                  }
                  _updateLog((l) => l.copyWith(sexActivity: newList));
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.pinkAccent : (isDark ? AppColors.bgSubtleDark : AppColors.bgSubtleLight),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected ? Colors.transparent : (isDark ? Colors.white12 : Colors.black12),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(a['icon'] as IconData, size: 18, color: isSelected ? Colors.white : textPrimary),
                      const SizedBox(width: 8),
                      Text(
                        a['label'] as String,
                        style: TextStyle(
                          color: isSelected ? Colors.white : textPrimary,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildMoodSection(bool isDark, Color textPrimary) {
    final moods = [
      {'val': 1, 'emoji': '😞'},
      {'val': 2, 'emoji': '🙁'},
      {'val': 3, 'emoji': '😐'},
      {'val': 4, 'emoji': '🙂'},
      {'val': 5, 'emoji': '😄'},
    ];

    return _CheckInCard(
      isDark: isDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("What's your mood today? Pick among the following", style: AppTypography.h2(textPrimary).copyWith(fontSize: 16)),
          const SizedBox(height: AppSpacing.s16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: moods.map((m) {
            final score = m['val'] as int;
            final isSelected = _log!.moodScore == score;
            return GestureDetector(
              onTap: () {
                _updateLog((l) => l.copyWith(moodScore: isSelected ? null : score, clearMoodScore: isSelected));
              },
              child: AnimatedScale(
                scale: isSelected ? 1.3 : 1.0,
                duration: const Duration(milliseconds: 150),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected ? (isDark ? AppColors.bgSubtleDark : AppColors.bgSubtleLight) : Colors.transparent,
                  ),
                  alignment: Alignment.center,
                  child: Text(m['emoji'] as String, style: const TextStyle(fontSize: 24)),
                ),
              ),
            );
          }).toList(),
        ),
        ],
      ),
    );
  }
  Widget _buildBbtSection(bool isDark, Color textPrimary, Color accentColor) {
    return _CheckInCard(
      isDark: isDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        Row(
          children: [
            const Icon(Icons.thermostat, color: Colors.redAccent),
            const SizedBox(width: 8),
            Text('What is your Basal Body Temp?', style: AppTypography.h2(textPrimary).copyWith(fontSize: 15)),
          ],
        ),
        const SizedBox(height: AppSpacing.s16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.remove_circle_outline, size: 32),
              color: textPrimary,
              onPressed: () {
                final current = _log!.bbt ?? 36.5;
                if (current > 35.0) {
                  _updateLog((l) => l.copyWith(bbt: double.parse((current - 0.1).toStringAsFixed(1))));
                }
              },
            ),
            const SizedBox(width: 24),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: isDark ? AppColors.bgSubtleDark : AppColors.bgSubtleLight,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: accentColor.withValues(alpha: 0.3)),
              ),
              child: Text(
                '${(_log!.bbt ?? 36.5).toStringAsFixed(1)}°',
                style: AppTypography.h1(accentColor).copyWith(fontSize: 40),
              ),
            ),
            const SizedBox(width: 24),
            IconButton(
              icon: const Icon(Icons.add_circle_outline, size: 32),
              color: textPrimary,
              onPressed: () {
                final current = _log!.bbt ?? 36.5;
                if (current < 42.0) {
                  _updateLog((l) => l.copyWith(bbt: double.parse((current + 0.1).toStringAsFixed(1))));
                }
              },
            ),
          ],
        ),
        ],
      ),
    );
  }

  Widget _buildWaterSection(bool isDark, Color textPrimary, Color accentColor) {
    return _CheckInCard(
      isDark: isDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        Row(
          children: [
            const Icon(Icons.water_drop_outlined, color: Colors.blue),
            const SizedBox(width: 8),
            Text('How much water did you drink?', style: AppTypography.h2(textPrimary).copyWith(fontSize: 16)),
          ],
        ),
        const SizedBox(height: AppSpacing.s16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.remove_circle_outline, size: 32),
              color: textPrimary,
              onPressed: _log!.waterGlasses > 0 
                  ? () => _updateLog((l) => l.copyWith(waterGlasses: l.waterGlasses - 1))
                  : null,
            ),
            const SizedBox(width: 24),
            Text(
              '${_log!.waterGlasses}',
              style: AppTypography.h1(accentColor).copyWith(fontSize: 48),
            ),
            const SizedBox(width: 24),
            IconButton(
              icon: const Icon(Icons.add_circle_outline, size: 32),
              color: textPrimary,
              onPressed: () => _updateLog((l) => l.copyWith(waterGlasses: l.waterGlasses + 1)),
            ),
          ],
        ),
        ],
      ),
    );
  }

  Widget _buildEnergySection(bool isDark, Color textPrimary, Color accentColor) {
    final energies = [
      {'val': 'low', 'label': 'Low', 'icon': Icons.battery_1_bar},
      {'val': 'medium', 'label': 'Medium', 'icon': Icons.battery_4_bar},
      {'val': 'high', 'label': 'High', 'icon': Icons.battery_full},
    ];

    return _CheckInCard(
      isDark: isDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        Row(
          children: [
            const Icon(Icons.bolt, color: Colors.amber),
            const SizedBox(width: 8),
            Text('How is your energy level?', style: AppTypography.h2(textPrimary).copyWith(fontSize: 16)),
          ],
        ),
        const SizedBox(height: AppSpacing.s16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: energies.map((e) {
            final isSelected = _log!.energy == e['val'];
            return Expanded(
              child: GestureDetector(
                onTap: () => _updateLog((l) => l.copyWith(energy: e['val'] as String)),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: isSelected ? accentColor : (isDark ? AppColors.bgSubtleDark : AppColors.bgSubtleLight),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Icon(e['icon'] as IconData, color: isSelected ? Colors.white : textPrimary, size: 28),
                      const SizedBox(height: 8),
                      Text(
                        e['label'] as String,
                        style: TextStyle(
                          color: isSelected ? Colors.white : textPrimary,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        ],
      ),
    );
  }

  Widget _buildSleepSection(bool isDark, Color textPrimary, Color accentColor) {
    return _CheckInCard(
      isDark: isDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        Row(
          children: [
            const Icon(Icons.bedtime, color: Colors.indigoAccent),
            const SizedBox(width: 8),
            Text('How many hours did you sleep?', style: AppTypography.h2(textPrimary).copyWith(fontSize: 16)),
          ],
        ),
        const SizedBox(height: AppSpacing.s16),
        Row(
          children: [
            Expanded(
              child: Slider(
                value: _log!.sleepHours ?? 7.0,
                min: 0.0,
                max: 14.0,
                divisions: 28,
                label: (_log!.sleepHours ?? 7.0).toStringAsFixed(1),
                activeColor: accentColor,
                onChanged: (val) {
                  _updateLog((l) => l.copyWith(sleepHours: double.parse(val.toStringAsFixed(1))));
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isDark ? AppColors.bgSubtleDark : AppColors.bgSubtleLight,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _log!.sleepHours != null ? '${_log!.sleepHours!.toStringAsFixed(1)}h' : '--',
                style: AppTypography.h2(textPrimary),
              ),
            ),
          ],
        ),
        ],
      ),
    );
  }

  Widget _buildNoteSection(bool isDark, Color textPrimary, Color accentColor) {
    return _CheckInCard(
      isDark: isDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        Row(
          children: [
            const Icon(Icons.edit_note, color: Colors.teal),
            const SizedBox(width: 8),
            Text('Any other notes?', style: AppTypography.h2(textPrimary).copyWith(fontSize: 16)),
          ],
        ),
        const SizedBox(height: AppSpacing.s16),
        TextFormField(
          initialValue: _log!.note,
          style: TextStyle(color: textPrimary),
          maxLines: 4,
          decoration: InputDecoration(
            hintText: 'How are you feeling today?',
            hintStyle: TextStyle(color: isDark ? Colors.white38 : Colors.black38),
            filled: true,
            fillColor: isDark ? AppColors.bgSubtleDark : AppColors.bgSubtleLight,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
          ),
          onChanged: (val) {
            _updateLog((l) => l.copyWith(note: val));
          },
        ),
        ],
      ),
    );
  }
}

class _CheckInCard extends StatelessWidget {
  const _CheckInCard({
    required this.isDark,
    required this.child,
    this.borderColor,
  });

  final bool isDark;
  final Widget child;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final surface = isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;
    
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s16),
      margin: const EdgeInsets.only(bottom: AppSpacing.s16),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: borderColor ?? (isDark ? Colors.white12 : Colors.black12),
          width: borderColor != null ? 1.5 : 1.0,
        ),
      ),
      child: child,
    );
  }
}
