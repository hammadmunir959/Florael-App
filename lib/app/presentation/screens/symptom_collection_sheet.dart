import 'package:flutter/material.dart';
import 'package:florael/core/theme/app_typography.dart';
import 'package:florael/core/theme/app_colors.dart';

class SymptomCollectionSheet extends StatefulWidget {
  const SymptomCollectionSheet({
    super.key,
    required this.initialSymptoms,
    required this.onSave,
  });

  final List<String> initialSymptoms;
  final ValueChanged<List<String>> onSave;

  @override
  State<SymptomCollectionSheet> createState() => _SymptomCollectionSheetState();
}

class _SymptomCollectionSheetState extends State<SymptomCollectionSheet> {
  late Set<String> _selectedSymptoms;

  final Map<String, List<String>> _categories = {
    'Physical': ['Cramps', 'Tender Breasts', 'Headache', 'Acne', 'Backache', 'Fatigue', 'Cravings', 'Insomnia', 'Bloating', 'Nausea'],
    'Vaginal': ['Dryness', 'Itching', 'Unusual Odor', 'Spotting'],
    'Digestion': ['Nausea', 'Constipation', 'Diarrhea', 'Gassy'],
  };

  @override
  void initState() {
    super.initState();
    _selectedSymptoms = Set.from(widget.initialSymptoms);
  }

  void _toggle(String sym) {
    setState(() {
      if (_selectedSymptoms.contains(sym)) {
        _selectedSymptoms.remove(sym);
      } else {
        _selectedSymptoms.add(sym);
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
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: BoxDecoration(
        color: surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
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
                Text('Log Symptoms', style: AppTypography.h2(textPrimary)),
                GestureDetector(
                  onTap: () {
                    widget.onSave(_selectedSymptoms.toList());
                    Navigator.pop(context);
                  },
                  child: Text('Save', style: AppTypography.label(accent)),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              children: _categories.entries.map((entry) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 32.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(entry.key, style: AppTypography.h2(textPrimary)),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: entry.value.map((sym) {
                          final isSelected = _selectedSymptoms.contains(sym);
                          return GestureDetector(
                            onTap: () => _toggle(sym),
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
                                sym,
                                style: TextStyle(
                                  color: isSelected ? Colors.white : textPrimary,
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
