import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/app_widgets.dart';
import '../../domain/cycle_entities.dart';
import '../providers/cycle_providers.dart';
import '../providers/user_profile_provider.dart';

// ─────────────────────────────────────────────────────────────────────────────
// UserProfileScreen — merged view + edit.
// Shows the profile summary by default; tapping "Edit" switches to edit mode
// in-place without navigating to a separate screen.
// ─────────────────────────────────────────────────────────────────────────────

class UserProfileScreen extends ConsumerStatefulWidget {
  const UserProfileScreen({super.key});

  @override
  ConsumerState<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends ConsumerState<UserProfileScreen> {
  bool _editing = false;

  // Edit state — initialised once from the loaded profile
  final _formKey = GlobalKey<FormState>();
  String? _name;
  DateTime? _dob;
  int _cycleLength = 28;
  int _periodLength = 5;
  ActivityLevel _activityLevel = ActivityLevel.moderate;
  bool _hasPcos = false;
  bool _hasEndometriosis = false;
  bool _hasThyroidCondition = false;
  bool _isOnHormonalContraceptive = false;
  TrackingMode _trackingMode = TrackingMode.justTracking;
  bool _initialised = false;
  bool _isSaving = false;

  void _initFromProfile(UserProfile profile) {
    if (_initialised) return;
    _name = profile.name ?? '';
    _dob = profile.dateOfBirth;
    _cycleLength = profile.manualCycleLength ?? 28;
    _periodLength = profile.manualPeriodLength ?? 5;
    _activityLevel = profile.activityLevel;
    _hasPcos = profile.hasPcos;
    _hasEndometriosis = profile.hasEndometriosis;
    _hasThyroidCondition = profile.hasThyroidCondition;
    _isOnHormonalContraceptive = profile.isOnHormonalContraceptive;
    _trackingMode = profile.trackingMode;
    _initialised = true;
  }

  Future<void> _save(UserProfile current) async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();
    setState(() => _isSaving = true);
    try {
      await ref.read(cycleRepositoryProvider).updateProfile(
            current.copyWith(
              name: _name?.trim(),
              dateOfBirth: _dob,
              manualCycleLength: _cycleLength,
              manualPeriodLength: _periodLength,
              activityLevel: _activityLevel,
              hasPcos: _hasPcos,
              hasEndometriosis: _hasEndometriosis,
              hasThyroidCondition: _hasThyroidCondition,
              isOnHormonalContraceptive: _isOnHormonalContraceptive,
              trackingMode: _trackingMode,
            ),
          );
      if (mounted) setState(() => _editing = false);
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(userProfileStreamProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.bgPrimaryDark : AppColors.bgPrimaryLight;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final surfaceColor = isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;
    final accent = isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight;
    final borderColor = isDark ? AppColors.borderSubtleDark : AppColors.borderSubtleLight;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppStandardAppBar(
        title: 'My Profile',
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                if (!_editing) {
                  _initialised = false;
                }
                _editing = !_editing;
              });
            },
            child: Text(
              _editing ? 'Cancel' : 'Edit',
              style: AppTypography.label(accent),
            ),
          ),
        ],
      ),
      body: profileAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => AppErrorState(message: 'Could not load profile.'),
        data: (profile) {
          _initFromProfile(profile);
          return _editing
              ? _EditForm(
                  formKey: _formKey,
                  name: _name,
                  dob: _dob,
                  cycleLength: _cycleLength,
                  periodLength: _periodLength,
                  activityLevel: _activityLevel,
                  hasPcos: _hasPcos,
                  hasEndometriosis: _hasEndometriosis,
                  hasThyroidCondition: _hasThyroidCondition,
                  isOnHormonalContraceptive: _isOnHormonalContraceptive,
                  trackingMode: _trackingMode,
                  isSaving: _isSaving,
                  isDark: isDark,
                  surfaceColor: surfaceColor,
                  textPrimary: textPrimary,
                  textSecondary: textSecondary,
                  accent: accent,
                  borderColor: borderColor,
                  onNameSaved: (v) => _name = v,
                  onDobChanged: (v) => setState(() => _dob = v),
                  onCycleLengthChanged: (v) => setState(() => _cycleLength = v),
                  onPeriodLengthChanged: (v) => setState(() => _periodLength = v),
                  onActivityChanged: (v) => setState(() => _activityLevel = v),
                  onPcosChanged: (v) => setState(() => _hasPcos = v),
                  onEndoChanged: (v) => setState(() => _hasEndometriosis = v),
                  onThyroidChanged: (v) => setState(() => _hasThyroidCondition = v),
                  onContraceptiveChanged: (v) => setState(() => _isOnHormonalContraceptive = v),
                  onTrackingModeChanged: (v) => setState(() => _trackingMode = v),
                  onSave: () => _save(profile),
                )
              : _ProfileView(
                  profile: profile,
                  surfaceColor: surfaceColor,
                  textPrimary: textPrimary,
                  textSecondary: textSecondary,
                  accent: accent,
                  isDark: isDark,
                );
        },
      ),
    );
  }

}

// ── Profile View ──────────────────────────────────────────────────────────────

class _ProfileView extends StatelessWidget {
  const _ProfileView({
    required this.profile,
    required this.surfaceColor,
    required this.textPrimary,
    required this.textSecondary,
    required this.accent,
    required this.isDark,
  });

  final UserProfile profile;
  final Color surfaceColor, textPrimary, textSecondary, accent;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final dob = profile.dateOfBirth;
    final age = dob != null ? DateTime.now().year - dob.year : null;
    final goalLabels = {
      'TRACK_PERIOD': 'Track my period',
      'GET_PREGNANT': 'Try to conceive',
      'AVOID_PREGNANCY': 'Avoid pregnancy',
      'PREGNANCY_TRACKING': 'Pregnancy tracking',
      'WELL_BEING': 'Improve well-being',
    };

    return ListView(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenPadding,
        vertical: AppSpacing.s16,
      ),
      children: [
        // Avatar hero
        Center(
          child: Column(
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [accent.withValues(alpha: 0.8), accent.withValues(alpha: 0.4)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(color: accent.withValues(alpha: 0.2), blurRadius: 20, offset: const Offset(0, 8)),
                  ],
                ),
                alignment: Alignment.center,
                child: Text(
                  profile.name?.isNotEmpty == true ? profile.name![0].toUpperCase() : '?',
                  style: AppTypography.display(Colors.white),
                ),
              ),
              const SizedBox(height: AppSpacing.s12),
              Text(profile.name ?? 'Unknown', style: AppTypography.h1(textPrimary).copyWith(fontSize: 26)),
              if (age != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text('$age years old', style: AppTypography.body(textSecondary)),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s32),

        // Primary Goals
        if (profile.primaryGoals.isNotEmpty) ...[
          AppSectionHeader(title: 'Primary Goals'),
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.s24),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: profile.primaryGoals.map((g) {
                return Chip(
                  label: Text(goalLabels[g] ?? g, style: AppTypography.bodySmall(textPrimary)),
                  backgroundColor: accent.withValues(alpha: 0.15),
                  side: BorderSide(color: accent.withValues(alpha: 0.3)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                );
              }).toList(),
            ),
          ),
        ],

        // Cycle metrics
        AppSectionHeader(title: 'Cycle Metrics'),
        Row(
          children: [
            Expanded(
              child: _MetricTile(
                icon: Icons.loop_rounded,
                label: 'Cycle Length',
                value: '${profile.manualCycleLength ?? '-'} days',
                iconColor: accent,
                surfaceColor: surfaceColor,
                textPrimary: textPrimary,
                textSecondary: textSecondary,
              ),
            ),
            const SizedBox(width: AppSpacing.s12),
            Expanded(
              child: _MetricTile(
                icon: Icons.water_drop_rounded,
                label: 'Period Length',
                value: '${profile.manualPeriodLength ?? '-'} days',
                iconColor: const Color(0xFFE57373),
                surfaceColor: surfaceColor,
                textPrimary: textPrimary,
                textSecondary: textSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s24),

        // App Goal & Routine
        AppSectionHeader(title: 'App Goal & Routine'),
        AppSettingsGroup(
          children: [
            AppSettingsRow(
              label: 'Tracking Mode',
              subtitle: profile.trackingMode.displayName,
              leading: Icon(Icons.track_changes_rounded, color: accent, size: 22),
            ),
            AppSettingsRow(
              label: 'Activity Level',
              subtitle: profile.activityLevel.name[0].toUpperCase() + profile.activityLevel.name.substring(1),
              leading: Icon(Icons.directions_run_rounded, color: accent, size: 22),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s24),

        // Health flags
        AppSectionHeader(title: 'Health Flags'),
        AppSettingsGroup(
          children: [
            AppSettingsRow(
              label: 'PCOS',
              trailing: Icon(
                profile.hasPcos ? Icons.check_circle : Icons.radio_button_unchecked,
                color: profile.hasPcos ? accent : textSecondary,
                size: 20,
              ),
            ),
            AppSettingsRow(
              label: 'Endometriosis',
              trailing: Icon(
                profile.hasEndometriosis ? Icons.check_circle : Icons.radio_button_unchecked,
                color: profile.hasEndometriosis ? accent : textSecondary,
                size: 20,
              ),
            ),
            AppSettingsRow(
              label: 'Thyroid Condition',
              trailing: Icon(
                profile.hasThyroidCondition ? Icons.check_circle : Icons.radio_button_unchecked,
                color: profile.hasThyroidCondition ? accent : textSecondary,
                size: 20,
              ),
            ),
            AppSettingsRow(
              label: 'Hormonal Contraceptive',
              trailing: Icon(
                profile.isOnHormonalContraceptive ? Icons.check_circle : Icons.radio_button_unchecked,
                color: profile.isOnHormonalContraceptive ? accent : textSecondary,
                size: 20,
              ),
            ),
          ],
        ),
        const SizedBox(height: 80),
      ],
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.iconColor,
    required this.surfaceColor,
    required this.textPrimary,
    required this.textSecondary,
  });

  final IconData icon;
  final String label, value;
  final Color iconColor, surfaceColor, textPrimary, textSecondary;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 26),
          const SizedBox(height: AppSpacing.s12),
          Text(value, style: AppTypography.h2(textPrimary)),
          const SizedBox(height: 4),
          Text(label, style: AppTypography.bodySmall(textSecondary)),
        ],
      ),
    );
  }
}

// ── Edit Form ─────────────────────────────────────────────────────────────────

class _EditForm extends StatelessWidget {
  const _EditForm({
    required this.formKey,
    required this.name,
    required this.dob,
    required this.cycleLength,
    required this.periodLength,
    required this.activityLevel,
    required this.hasPcos,
    required this.hasEndometriosis,
    required this.hasThyroidCondition,
    required this.isOnHormonalContraceptive,
    required this.trackingMode,
    required this.isSaving,
    required this.isDark,
    required this.surfaceColor,
    required this.textPrimary,
    required this.textSecondary,
    required this.accent,
    required this.borderColor,
    required this.onNameSaved,
    required this.onDobChanged,
    required this.onCycleLengthChanged,
    required this.onPeriodLengthChanged,
    required this.onActivityChanged,
    required this.onPcosChanged,
    required this.onEndoChanged,
    required this.onThyroidChanged,
    required this.onContraceptiveChanged,
    required this.onTrackingModeChanged,
    required this.onSave,
  });

  final GlobalKey<FormState> formKey;
  final String? name;
  final DateTime? dob;
  final int cycleLength, periodLength;
  final ActivityLevel activityLevel;
  final bool hasPcos, hasEndometriosis, hasThyroidCondition, isOnHormonalContraceptive, isSaving, isDark;
  final TrackingMode trackingMode;
  final Color surfaceColor, textPrimary, textSecondary, accent, borderColor;
  final void Function(String?) onNameSaved;
  final void Function(DateTime) onDobChanged;
  final void Function(int) onCycleLengthChanged;
  final void Function(int) onPeriodLengthChanged;
  final void Function(ActivityLevel) onActivityChanged;
  final void Function(bool) onPcosChanged;
  final void Function(bool) onEndoChanged;
  final void Function(bool) onThyroidChanged;
  final void Function(bool) onContraceptiveChanged;
  final void Function(TrackingMode) onTrackingModeChanged;
  final VoidCallback onSave;

  String _formatDate(DateTime? d) => d == null
      ? 'Select date'
      : '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.input),
      borderSide: BorderSide(color: borderColor),
    );

    return Form(
      key: formKey,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.s24),
        children: [
          // ── Basic info ──
          AppSectionHeader(title: 'Basic Info'),
          AppSettingsGroup(
            children: [
              // Name field
              Padding(
                padding: const EdgeInsets.all(AppSpacing.cardPadding),
                child: TextFormField(
                  initialValue: name,
                  decoration: InputDecoration(
                    labelText: 'Name',
                    border: inputBorder,
                    enabledBorder: inputBorder,
                  ),
                  validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                  onSaved: onNameSaved,
                ),
              ),
              // DOB picker
              AppSettingsRow(
                label: 'Date of Birth',
                subtitle: _formatDate(dob),
                leading: Icon(Icons.cake_outlined, color: textSecondary, size: 20),
                onTap: () async {
                  final now = DateTime.now();
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: dob ?? DateTime(now.year - 25),
                    firstDate: DateTime(now.year - 60),
                    lastDate: now,
                  );
                  if (picked != null) onDobChanged(picked);
                },
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s24),

          // ── Cycle settings ──
          AppSectionHeader(title: 'Cycle Settings'),
          AppSettingsGroup(
            children: [
              AppSettingsRow(
                label: 'Cycle Length',
                subtitle: '$cycleLength days',
                trailing: SizedBox(
                  width: 120,
                  child: Slider(
                    value: cycleLength.toDouble(),
                    min: 20, max: 45, divisions: 25,
                    activeColor: accent,
                    onChanged: (v) => onCycleLengthChanged(v.toInt()),
                  ),
                ),
              ),
              AppSettingsRow(
                label: 'Period Length',
                subtitle: '$periodLength days',
                trailing: SizedBox(
                  width: 120,
                  child: Slider(
                    value: periodLength.toDouble(),
                    min: 1, max: 10, divisions: 9,
                    activeColor: accent,
                    onChanged: (v) => onPeriodLengthChanged(v.toInt()),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s24),

          // ── App goal ──
          AppSectionHeader(title: 'App Goal & Activity'),
          AppSettingsGroup(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.cardPadding),
                child: DropdownButtonFormField<TrackingMode>(
                  initialValue: trackingMode,
                  decoration: InputDecoration(labelText: 'Tracking Mode', border: inputBorder, enabledBorder: inputBorder),
                  items: TrackingMode.values
                      .map((m) => DropdownMenuItem(value: m, child: Text(m.displayName)))
                      .toList(),
                  onChanged: (v) { if (v != null) onTrackingModeChanged(v); },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.cardPadding, vertical: 8.0),
                child: DropdownButtonFormField<ActivityLevel>(
                  initialValue: activityLevel,
                  decoration: InputDecoration(labelText: 'Activity Level', border: inputBorder, enabledBorder: inputBorder),
                  items: ActivityLevel.values
                      .map((l) => DropdownMenuItem(value: l, child: Text(l.name[0].toUpperCase() + l.name.substring(1))))
                      .toList(),
                  onChanged: (v) { if (v != null) onActivityChanged(v); },
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s24),

          // ── Health ──
          AppSectionHeader(title: 'Health Flags'),
          AppSettingsGroup(
            children: [
              AppSettingsRow(
                label: 'PCOS',
                trailing: Switch(value: hasPcos, activeThumbColor: accent, onChanged: onPcosChanged),
              ),
              AppSettingsRow(
                label: 'Endometriosis',
                trailing: Switch(value: hasEndometriosis, activeThumbColor: accent, onChanged: onEndoChanged),
              ),
              AppSettingsRow(
                label: 'Thyroid Condition',
                trailing: Switch(value: hasThyroidCondition, activeThumbColor: accent, onChanged: onThyroidChanged),
              ),
              AppSettingsRow(
                label: 'Hormonal Contraceptive',
                trailing: Switch(value: isOnHormonalContraceptive, activeThumbColor: accent, onChanged: onContraceptiveChanged),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s32),

          AppPrimaryButton(label: 'Save Changes', isLoading: isSaving, onPressed: onSave),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

