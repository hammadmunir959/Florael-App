import 'package:flutter/material.dart';
import 'package:florael/core/theme/app_typography.dart';
import 'package:florael/core/theme/app_colors.dart';

class SexCollectionSheet extends StatefulWidget {
  const SexCollectionSheet({
    super.key,
    required this.initialActivity,
    required this.onSave,
  });

  final List<String> initialActivity;
  final ValueChanged<List<String>> onSave;

  @override
  State<SexCollectionSheet> createState() => _SexCollectionSheetState();
}

class _SexCollectionSheetState extends State<SexCollectionSheet> {
  late Set<String> _selectedActivities;

  final List<Map<String, dynamic>> _activities = [
    {'val': 'protected', 'label': 'Protected', 'icon': Icons.shield_outlined},
    {'val': 'unprotected', 'label': 'Unprotected', 'icon': Icons.favorite_border},
    {'val': 'high_drive', 'label': 'High Drive', 'icon': Icons.local_fire_department_outlined},
    {'val': 'withdrawal', 'label': 'Withdrawal', 'icon': Icons.undo},
  ];

  @override
  void initState() {
    super.initState();
    _selectedActivities = Set.from(widget.initialActivity);
  }

  void _toggle(String sym) {
    setState(() {
      if (_selectedActivities.contains(sym)) {
        _selectedActivities.remove(sym);
      } else {
        _selectedActivities.add(sym);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final surface = isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final accent = Colors.pinkAccent;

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
                Text('Did you have sex today?', style: AppTypography.h2(textPrimary)),
                GestureDetector(
                  onTap: () {
                    widget.onSave(_selectedActivities.toList());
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
              children: _activities.map((a) {
                final isSelected = _selectedActivities.contains(a['val']);
                return GestureDetector(
                  onTap: () => _toggle(a['val'] as String),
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
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
