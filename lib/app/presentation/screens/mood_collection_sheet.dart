import 'package:flutter/material.dart';
import 'package:florael/core/theme/app_typography.dart';
import 'package:florael/core/theme/app_colors.dart';

class MoodCollectionSheet extends StatefulWidget {
  const MoodCollectionSheet({
    super.key,
    required this.initialSymptoms,
    required this.onSave,
  });

  final List<String> initialSymptoms;
  final ValueChanged<List<String>> onSave;

  @override
  State<MoodCollectionSheet> createState() => _MoodCollectionSheetState();
}

class _MoodCollectionSheetState extends State<MoodCollectionSheet> {
  late Set<String> _selectedMoods;

  final List<String> _moodOptions = [
    'Calm', 'Happy', 'Energetic', 'Frisky', 
    'Mood Swings', 'Irritated', 'Sad', 
    'Anxious', 'Depressed', 'Low Energy'
  ];

  @override
  void initState() {
    super.initState();
    // Filter initial symptoms to only include the mood options
    _selectedMoods = widget.initialSymptoms
        .where((s) => _moodOptions.contains(s))
        .toSet();
  }

  void _toggle(String mood) {
    setState(() {
      if (_selectedMoods.contains(mood)) {
        _selectedMoods.remove(mood);
      } else {
        _selectedMoods.add(mood);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final surface = isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final accent = isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight;

    return Container(
      decoration: BoxDecoration(
        color: surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Text('Cancel', style: AppTypography.label(textPrimary.withValues(alpha: 0.6))),
                ),
                Text('Log Mood', style: AppTypography.h2(textPrimary)),
                GestureDetector(
                  onTap: () {
                    // Combine the non-mood symptoms with the new selected moods
                    final otherSymptoms = widget.initialSymptoms
                        .where((s) => !_moodOptions.contains(s))
                        .toList();
                    otherSymptoms.addAll(_selectedMoods);
                    widget.onSave(otherSymptoms);
                    Navigator.pop(context);
                  },
                  child: Text('Save', style: AppTypography.label(accent)),
                ),
              ],
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _moodOptions.map((mood) {
                final isSelected = _selectedMoods.contains(mood);
                return GestureDetector(
                  onTap: () => _toggle(mood),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? accent : (isDark ? AppColors.bgSubtleDark : AppColors.bgSubtleLight),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: isSelected ? Colors.transparent : (isDark ? Colors.white12 : Colors.black12),
                      ),
                    ),
                    child: Text(
                      mood,
                      style: TextStyle(
                        color: isSelected ? Colors.white : textPrimary,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
