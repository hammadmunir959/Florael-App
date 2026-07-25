import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/spacing.dart';
import '../providers/settings_providers.dart';
import '../../domain/settings_actions_service.dart';
import '../../../cycle_core/presentation/providers/user_profile_provider.dart';
import '../../../cycle_core/presentation/providers/cycle_providers.dart';
import '../../../cycle_core/domain/cycle_entities.dart';
import 'app_lock_setup_screen.dart';
import 'privacy_policy_screen.dart';
import '../../../cycle_core/presentation/screens/user_profile_edit_screen.dart';

/// Settings Home screen — root tab
class SettingsHomeScreen extends ConsumerWidget {
  const SettingsHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = Colors.transparent; // Let the scaffold background show through
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final surfaceColor = isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;
    final borderColor = isDark ? AppColors.borderSubtleDark : AppColors.borderSubtleLight;

    final settingsAsync = ref.watch(settingsStreamProvider);

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: settingsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Error: $e')),
          data: (settings) {
            final isLocked = settings.pinHash != null;

            return ListView(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenPadding,
                vertical: AppSpacing.s24,
              ),
              children: [
                Text('Settings', style: AppTypography.h1(textPrimary).copyWith(fontSize: 32)),
                const SizedBox(height: AppSpacing.s32),

                // PROFILE SECTION
                Text('PROFILE', style: AppTypography.label(textSecondary).copyWith(letterSpacing: 1.2)),
                const SizedBox(height: AppSpacing.s12),
                
                Consumer(
                  builder: (context, ref, child) {
                    final profileAsync = ref.watch(userProfileStreamProvider);
                    return profileAsync.when(
                      loading: () => const Center(child: CircularProgressIndicator()),
                      error: (e, _) => Center(child: Text('Error: $e')),
                      data: (profile) {
                        return _buildSettingsGroup(
                          surfaceColor: surfaceColor,
                          borderColor: borderColor,
                          children: [
                            _buildSettingsTile(
                              icon: Icons.person_outline_rounded,
                              title: 'My Profile',
                              value: profile.name ?? 'Setup Profile',
                              textPrimary: textPrimary,
                              textSecondary: textSecondary,
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const UserProfileScreen()),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.s32),

                // GENERAL SECTION
                Text('GENERAL', style: AppTypography.label(textSecondary).copyWith(letterSpacing: 1.2)),
                const SizedBox(height: AppSpacing.s12),
                
                // Wrap General Section in profileAsync to fetch from DB
                Consumer(
                  builder: (context, ref, child) {
                    final profileAsync = ref.watch(userProfileStreamProvider);
                    return profileAsync.when(
                      loading: () => const Center(child: CircularProgressIndicator()),
                      error: (e, _) => Center(child: Text('Error: $e')),
                      data: (profile) {
                        return _buildSettingsGroup(
                          surfaceColor: surfaceColor,
                          borderColor: borderColor,
                          children: [
                            _buildSettingsTile(
                              icon: Icons.palette_rounded,
                              title: 'Theme',
                              value: _formatThemeName(settings.theme),
                              textPrimary: textPrimary,
                              textSecondary: textSecondary,
                              onTap: () => _showThemePicker(context, ref, settings.theme),
                            ),
                            _buildDivider(borderColor),
                            _buildSettingsTile(
                              icon: Icons.track_changes_rounded,
                              title: 'App Goals',
                              value: profile.primaryGoals.isNotEmpty 
                                  ? '${profile.primaryGoals.length} selected'
                                  : profile.trackingMode.displayName,
                              textPrimary: textPrimary,
                              textSecondary: textSecondary,
                              onTap: () => _showTrackingModePicker(context, ref, profile),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.s32),

                // PREFERENCES SECTION
                Text('PREFERENCES', style: AppTypography.label(textSecondary).copyWith(letterSpacing: 1.2)),
                const SizedBox(height: AppSpacing.s12),
                _buildSettingsGroup(
                  surfaceColor: surfaceColor,
                  borderColor: borderColor,
                  children: [
                    _buildSettingsTile(
                      icon: Icons.scale_rounded,
                      title: 'Weight Unit',
                      value: settings.unitWeight.toUpperCase(),
                      textPrimary: textPrimary,
                      textSecondary: textSecondary,
                      onTap: () => _showOptionsPicker(
                        context,
                        title: 'Weight Unit',
                        options: ['kg', 'lbs'],
                        currentValue: settings.unitWeight,
                        onChanged: (val) => ref.read(settingsRepositoryProvider).updateSettings(settings.copyWith(unitWeight: val)),
                      ),
                    ),
                    _buildDivider(borderColor),
                    _buildSettingsTile(
                      icon: Icons.thermostat_rounded,
                      title: 'Temperature Unit',
                      value: settings.unitTemperature == 'celsius' ? '°C' : '°F',
                      textPrimary: textPrimary,
                      textSecondary: textSecondary,
                      onTap: () => _showOptionsPicker(
                        context,
                        title: 'Temperature Unit',
                        options: ['celsius', 'fahrenheit'],
                        labels: ['Celsius (°C)', 'Fahrenheit (°F)'],
                        currentValue: settings.unitTemperature,
                        onChanged: (val) => ref.read(settingsRepositoryProvider).updateSettings(settings.copyWith(unitTemperature: val)),
                      ),
                    ),
                    _buildDivider(borderColor),
                    _buildSettingsTile(
                      icon: Icons.height_rounded,
                      title: 'Height Unit',
                      value: settings.unitHeight,
                      textPrimary: textPrimary,
                      textSecondary: textSecondary,
                      onTap: () => _showOptionsPicker(
                        context,
                        title: 'Height Unit',
                        options: ['cm', 'ft'],
                        currentValue: settings.unitHeight,
                        onChanged: (val) => ref.read(settingsRepositoryProvider).updateSettings(settings.copyWith(unitHeight: val)),
                      ),
                    ),
                    _buildDivider(borderColor),
                    _buildSettingsTile(
                      icon: Icons.water_drop_rounded,
                      title: 'Water Unit',
                      value: settings.waterUnit,
                      textPrimary: textPrimary,
                      textSecondary: textSecondary,
                      onTap: () => _showOptionsPicker(
                        context,
                        title: 'Water Unit',
                        options: ['glasses', 'ml', 'oz'],
                        currentValue: settings.waterUnit,
                        onChanged: (val) => ref.read(settingsRepositoryProvider).updateSettings(settings.copyWith(waterUnit: val)),
                      ),
                    ),
                    _buildDivider(borderColor),
                    _buildSettingsTile(
                      icon: Icons.calendar_today_rounded,
                      title: 'First Day of Week',
                      value: settings.firstDayOfWeek == 1 ? 'Monday' : 'Sunday',
                      textPrimary: textPrimary,
                      textSecondary: textSecondary,
                      onTap: () => _showOptionsPicker(
                        context,
                        title: 'First Day of Week',
                        options: ['1', '7'],
                        labels: ['Monday', 'Sunday'],
                        currentValue: settings.firstDayOfWeek.toString(),
                        onChanged: (val) => ref.read(settingsRepositoryProvider).updateSettings(settings.copyWith(firstDayOfWeek: int.parse(val))),
                      ),
                    ),
                    _buildDivider(borderColor),
                    _buildSettingsTile(
                      icon: Icons.visibility_off_rounded,
                      title: 'Hide in Recents',
                      value: settings.hideInRecents ? 'On' : 'Off',
                      textPrimary: textPrimary,
                      textSecondary: textSecondary,
                      onTap: () => _showOptionsPicker(
                        context,
                        title: 'Hide app content in App Switcher',
                        options: ['true', 'false'],
                        labels: ['On', 'Off'],
                        currentValue: settings.hideInRecents.toString(),
                        onChanged: (val) => ref.read(settingsRepositoryProvider).updateSettings(settings.copyWith(hideInRecents: val == 'true')),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.s32),

                // SECURITY SECTION
                Text('SECURITY', style: AppTypography.label(textSecondary).copyWith(letterSpacing: 1.2)),
                const SizedBox(height: AppSpacing.s12),
                _buildSettingsGroup(
                  surfaceColor: surfaceColor,
                  borderColor: borderColor,
                  children: [
                    _buildSettingsTile(
                      icon: Icons.lock_rounded,
                      title: 'App Lock',
                      value: isLocked ? 'Enabled' : 'Off',
                      textPrimary: textPrimary,
                      textSecondary: textSecondary,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const AppLockSetupScreen()),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: AppSpacing.s32),

                // DATA & PRIVACY SECTION
                Text('DATA & PRIVACY', style: AppTypography.label(textSecondary).copyWith(letterSpacing: 1.2)),
                const SizedBox(height: AppSpacing.s12),
                _buildSettingsGroup(
                  surfaceColor: surfaceColor,
                  borderColor: borderColor,
                  children: [
                    _buildSettingsTile(
                      icon: Icons.shield_rounded,
                      title: 'Privacy Policy',
                      textPrimary: textPrimary,
                      textSecondary: textSecondary,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen()),
                      ),
                    ),
                    _buildDivider(borderColor),
                    _buildSettingsTile(
                      icon: Icons.download_rounded,
                      title: 'Export My Data',
                      textPrimary: textPrimary,
                      textSecondary: textSecondary,
                      onTap: () async {
                        try {
                          await ref.read(settingsActionsServiceProvider).exportAllData();
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Export failed: $e')));
                          }
                        }
                      },
                    ),
                    _buildDivider(borderColor),
                    _buildSettingsTile(
                      icon: Icons.delete_forever_rounded,
                      title: 'Delete All Data',
                      textPrimary: const Color(0xFFE57373),
                      textSecondary: textSecondary,
                      iconColor: const Color(0xFFE57373),
                      hideChevron: true,
                      onTap: () => _showDeleteDialog(context, ref),
                    ),
                  ],
                ),
                const SizedBox(height: 80), // padding for bottom nav
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSettingsGroup({required Color surfaceColor, required Color borderColor, required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildDivider(Color borderColor) {
    return Divider(height: 1, indent: 56, endIndent: 16, color: borderColor);
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    String? value,
    required Color textPrimary,
    required Color textSecondary,
    Color? iconColor,
    bool hideChevron = false,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            Icon(icon, color: iconColor ?? textSecondary, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Text(title, style: AppTypography.body(textPrimary).copyWith(fontSize: 16)),
            ),
            if (value != null)
              Text(value, style: AppTypography.bodySmall(textSecondary)),
            if (!hideChevron) ...[
              const SizedBox(width: 8),
              Icon(Icons.chevron_right_rounded, color: textSecondary.withValues(alpha: 0.5), size: 20),
            ]
          ],
        ),
      ),
    );
  }

  String _formatThemeName(String theme) {
    if (theme == 'light') return 'Light Mode';
    if (theme == 'dark') return 'Dark Mode';
    return 'Follow System';
  }

  void _showThemePicker(BuildContext context, WidgetRef ref, String currentTheme) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.withValues(alpha: 0.3), borderRadius: BorderRadius.circular(2))),
                const SizedBox(height: 24),
                const Text('Select Theme', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                _ThemeOption(label: 'Follow System', value: 'system', groupValue: currentTheme, onChanged: (val) { ref.read(settingsRepositoryProvider).setTheme(val); Navigator.pop(context); }),
                _ThemeOption(label: 'Light Mode', value: 'light', groupValue: currentTheme, onChanged: (val) { ref.read(settingsRepositoryProvider).setTheme(val); Navigator.pop(context); }),
                _ThemeOption(label: 'Dark Mode', value: 'dark', groupValue: currentTheme, onChanged: (val) { ref.read(settingsRepositoryProvider).setTheme(val); Navigator.pop(context); }),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showOptionsPicker(
    BuildContext context, {
    required String title,
    required List<String> options,
    required String currentValue,
    required ValueChanged<String> onChanged,
    List<String>? labels,
  }) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.withValues(alpha: 0.3), borderRadius: BorderRadius.circular(2))),
                const SizedBox(height: 24),
                Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                ...List.generate(options.length, (i) {
                  return _ThemeOption(
                    label: labels != null ? labels[i] : options[i].toUpperCase(),
                    value: options[i],
                    groupValue: currentValue,
                    onChanged: (val) {
                      onChanged(val);
                      Navigator.pop(context);
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showTrackingModePicker(BuildContext context, WidgetRef ref, UserProfile profile) {
    final goalsList = [
      {'id': 'TRACK_PERIOD', 'title': 'Track my period'},
      {'id': 'GET_PREGNANT', 'title': 'Get pregnant'},
      {'id': 'TRACK_PREGNANCY', 'title': 'Track my pregnancy'},
      {'id': 'WELL_BEING', 'title': 'Take charge of my well-being'},
      {'id': 'WEIGHT', 'title': 'Manage my weight'},
      {'id': 'SEX_LIFE', 'title': 'Enhance my sex life'},
      {'id': 'DISCHARGE', 'title': 'Decode my discharge'},
      {'id': 'CONTRACEPTION', 'title': 'Explore contraception'},
    ];

    List<String> selectedGoals = List.from(profile.primaryGoals);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
      builder: (_) {
        return SafeArea(
          child: StatefulBuilder(
            builder: (context, setState) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.withValues(alpha: 0.3), borderRadius: BorderRadius.circular(2))),
                    const SizedBox(height: 24),
                    const Text('App Goals', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    Flexible(
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: goalsList.length,
                        itemBuilder: (context, index) {
                          final goal = goalsList[index];
                          final isSelected = selectedGoals.contains(goal['id']);
                          final theme = Theme.of(context);
                          
                          return CheckboxListTile(
                            title: Text(goal['title']!, style: AppTypography.body(theme.textTheme.bodyLarge!.color!)),
                            value: isSelected,
                            activeColor: theme.colorScheme.primary,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            onChanged: (bool? val) {
                              setState(() {
                                if (val == true) {
                                  selectedGoals.add(goal['id']!);
                                } else {
                                  selectedGoals.remove(goal['id']);
                                }
                              });
                            },
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        onPressed: () {
                          TrackingMode derivedMode = TrackingMode.justTracking;
                          if (selectedGoals.contains('GET_PREGNANT')) {
                            derivedMode = TrackingMode.tryingToConceive;
                          } else if (selectedGoals.contains('CONTRACEPTION')) {
                            derivedMode = TrackingMode.avoidPregnancy;
                          }

                          final repo = ref.read(cycleRepositoryProvider);
                          repo.updateProfile(profile.copyWith(
                            primaryGoals: selectedGoals,
                            trackingMode: derivedMode,
                          ));
                          Navigator.pop(context);
                        },
                        child: const Text('Save Goals', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  void _showDeleteDialog(BuildContext context, WidgetRef ref) {
    String typedText = '';
    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              title: const Text('Delete All Data'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('This will permanently delete all your logged periods, symptoms, reminders, and settings. This action cannot be undone.\n\nType DELETE to confirm.'),
                  const SizedBox(height: 16),
                  TextField(
                    onChanged: (val) => setState(() => typedText = val),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      hintText: 'DELETE',
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: typedText == 'DELETE'
                      ? () async {
                          Navigator.pop(ctx);
                          await ref.read(settingsActionsServiceProvider).deleteAllData();
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('All data deleted.')));
                            Navigator.of(context).popUntil((route) => route.isFirst);
                          }
                        }
                      : null,
                  style: TextButton.styleFrom(foregroundColor: Colors.red),
                  child: const Text('Delete Permanently'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _ThemeOption extends StatelessWidget {
  const _ThemeOption({required this.label, required this.value, required this.groupValue, required this.onChanged});
  final String label;
  final String value;
  final String groupValue;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final isSelected = value == groupValue;
    final theme = Theme.of(context);
    return ListTile(
      title: Text(label, style: AppTypography.body(theme.textTheme.bodyLarge!.color!).copyWith(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
      trailing: isSelected ? Icon(Icons.check_circle_rounded, color: theme.colorScheme.primary) : null,
      onTap: () => onChanged(value),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    );
  }
}
