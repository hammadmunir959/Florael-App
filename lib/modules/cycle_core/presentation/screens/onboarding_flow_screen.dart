import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/spacing.dart';
import 'package:florael/modules/symptom_mood/domain/symptom_mood_entities.dart';
import 'package:florael/modules/symptom_mood/presentation/providers/symptom_mood_providers.dart';
import '../../domain/cycle_entities.dart';
import '../../domain/profile_entities.dart';
import '../providers/cycle_providers.dart';
import '../providers/user_profile_provider.dart';
import '../../../settings/presentation/providers/settings_providers.dart';

class OnboardingFlowScreen extends ConsumerStatefulWidget {
  const OnboardingFlowScreen({super.key, this.profile});
  final UserProfile? profile;

  @override
  ConsumerState<OnboardingFlowScreen> createState() => _OnboardingFlowScreenState();
}

class _OnboardingFlowScreenState extends ConsumerState<OnboardingFlowScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  bool _isSaving = false;
  bool _shouldAskName = true;

  // Universal State
  String _name = '';
  DateTime? _dob;
  List<String> _primaryGoals = [];

  // Convergent State
  ActivityLevel _activityLevel = ActivityLevel.moderate;
  bool _hasPcos = false;
  bool _hasEndometriosis = false;
  bool _hasThyroidCondition = false;
  bool _isOnHormonalContraceptive = false;
  final String? _sleepGoals = null;
  final String? _dietAssessment = null;
  final List<String> _mentalHealthFlags = const [];

  // Path A (Tracking) State
  int _cycleLength = 28;
  DateTime? _lastPeriodDate;
  int _lastPeriodDuration = 5;

  // Path B (TTC) State
  String? _emotionalState;
  String? _conceptionTimeline;
  final String? _tryingDuration = null;
  final bool? _tracksFertileDays = null;
  final bool? _knowsDischargeSigns = null;
  final String? _pregnancyHistory = null;
  final String? _prenatalVitamins = null;

  // Path C (Pregnancy) State
  DateTime? _dueDate;
  
  // App Setup
  final String _theme = 'system';
  final String _pin = '';

  late final TextEditingController _nameController;
  late final FocusNode _nameFocusNode;

  @override
  void initState() {
    super.initState();
    final p = widget.profile;
    if (p != null) {
      _name = p.name ?? '';
      _dob = p.dateOfBirth;
      _primaryGoals = List<String>.from(p.primaryGoals);
      _cycleLength = p.manualCycleLength ?? 28;
      _lastPeriodDuration = p.manualPeriodLength ?? p.lastPeriodDuration ?? 5;
      _lastPeriodDate = p.lastPeriodDate;
      _activityLevel = p.activityLevel;
      _hasPcos = p.hasPcos;
      _hasEndometriosis = p.hasEndometriosis;
      _hasThyroidCondition = p.hasThyroidCondition;
      _isOnHormonalContraceptive = p.isOnHormonalContraceptive;
    }
    _shouldAskName = _name.trim().isEmpty;
    _nameController = TextEditingController(text: _name);
    _nameFocusNode = FocusNode();
    _nameController.addListener(() {
      if (_name != _nameController.text) {
        setState(() {
          _name = _nameController.text;
        });
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nameFocusNode.dispose();
    _pageController.dispose();
    super.dispose();
  }


  // --- Dynamic Pathing Logic ---

  List<Widget Function(Color, Color, Color)> get _activeBuilders {
    final list = <Widget Function(Color, Color, Color)>[];
    
    // 1. Universal Start
    if (_shouldAskName) {
      list.add((p, s, a) => _buildNamePage(p, s));
    }
    list.add((p, s, a) => _buildPrivacyPage(p, s, a));
    list.add((p, s, a) => _buildDobPage(p, s, a));
    list.add((p, s, a) => _buildPrimaryGoalsPage(p, s, a));

    // 2. Branching Paths
    if (_primaryGoals.contains('GET_PREGNANT')) {
      // Path B: TTC
      list.add((p, s, a) => _buildTtcEmotionalStatePage(p, s, a));
      list.add((p, s, a) => _buildTtcTimelinePage(p, s, a));
      list.add((p, s, a) => _buildLastPeriodPage(p, s, a));
    } else if (_primaryGoals.contains('PREGNANCY_TRACKING')) {
      // Path C: Pregnancy
      list.add((p, s, a) => _buildDueDatePage(p, s, a));
    } else {
      // Path A, D, E (Defaulting to Period Tracking)
      list.add((p, s, a) => _buildLastPeriodPage(p, s, a));
      list.add((p, s, a) => _buildCycleLengthPage(p, s));
    }

    // 3. Convergent End
    list.add((p, s, a) => _buildActivityPage(p, s, a));
    list.add((p, s, a) => _buildMedicalPage(p, s, a));
    list.add((p, s, a) => _buildSetupPage(p, s, a));
    
    return list;
  }

  List<bool Function()> get _activeValidators {
    final list = <bool Function()>[];
    
    if (_shouldAskName) {
      list.add(() => _name.trim().isNotEmpty);
    }
    list.add(() => true); // Privacy
    list.add(() => _dob != null);
    list.add(() => _primaryGoals.isNotEmpty);

    if (_primaryGoals.contains('GET_PREGNANT')) {
      list.add(() => _emotionalState != null);
      list.add(() => _conceptionTimeline != null);
      list.add(() => _lastPeriodDate != null);
    } else if (_primaryGoals.contains('PREGNANCY_TRACKING')) {
      list.add(() => _dueDate != null);
    } else {
      list.add(() => _lastPeriodDate != null);
      list.add(() => true);
    }

    list.add(() => true); // Activity
    list.add(() => true); // Medical
    list.add(() => true); // Setup
    
    return list;
  }

  int get _totalPages => _activeBuilders.length;

  bool get _canContinue {
    if (_activeValidators.isEmpty) return true;
    if (_currentIndex >= _activeValidators.length) return true;
    return _activeValidators[_currentIndex]();
  }

  void _nextPage() {
    if (_currentIndex < _totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _finishOnboarding();
    }
  }

  void _prevPage() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _finishOnboarding() async {
    setState(() => _isSaving = true);
    try {
      final profileRepo = ref.read(cycleRepositoryProvider);
      final subProfileDao = ref.read(profileDaoProvider);

      // Determine Tracking Mode from Goals
      TrackingMode trackingMode = TrackingMode.justTracking;
      if (_primaryGoals.contains('GET_PREGNANT')) {
        trackingMode = TrackingMode.tryingToConceive;
      } else if (_primaryGoals.contains('AVOID_PREGNANCY')) {
        trackingMode = TrackingMode.avoidPregnancy;
      }

      // 1. Save Core User Profile
      final profile = UserProfile(
        name: _name.isEmpty ? null : _name.trim(),
        dateOfBirth: _dob,
        manualCycleLength: _cycleLength,
        manualPeriodLength: _lastPeriodDuration,
        activityLevel: _activityLevel,
        hasPcos: _hasPcos,
        hasEndometriosis: _hasEndometriosis,
        hasThyroidCondition: _hasThyroidCondition,
        isOnHormonalContraceptive: _isOnHormonalContraceptive,
        trackingMode: trackingMode,
        primaryGoals: _primaryGoals,
        lastPeriodDate: _lastPeriodDate,
        lastPeriodDuration: _lastPeriodDuration,
        onboardingCompleted: true,
      );
      await profileRepo.updateProfile(profile);

      // 2. Save Sub-Profiles (S-1)
      if (trackingMode == TrackingMode.tryingToConceive) {
        await subProfileDao.upsertConceptionProfile(ConceptionProfile(
          emotionalState: _emotionalState,
          conceptionTimeline: _conceptionTimeline,
          tryingDuration: _tryingDuration,
          tracksFertileDays: _tracksFertileDays,
          knowsDischargeSigns: _knowsDischargeSigns,
          pregnancyHistory: _pregnancyHistory,
          prenatalVitamins: _prenatalVitamins,
        ));
      } else if (_primaryGoals.contains('PREGNANCY_TRACKING')) {
        await subProfileDao.upsertPregnancyProfile(PregnancyProfile(
          dueDate: _dueDate,
          pregnancyHistory: _pregnancyHistory,
        ));
      }
      
      await subProfileDao.upsertLifestyleProfile(LifestyleProfile(
        dietAssessment: _dietAssessment,
        sleepGoals: _sleepGoals,
        mentalHealthFlags: _mentalHealthFlags,
      ));

      // 3. Inject the baseline period data into Cycle Engine
      if (_lastPeriodDate != null) {
        final endDate = _lastPeriodDate!.add(Duration(days: _lastPeriodDuration - 1));
        final entry = CycleEntry(
          startDate: _lastPeriodDate!,
          endDate: endDate,
          source: CycleSource.bootstrap, // M-3: Using bootstrap source for seeded cycle
        );
        await profileRepo.saveCycleEntry(entry);
        
        final dailyRepo = ref.read(dailyLogRepositoryProvider);
        for (int i = 0; i < _lastPeriodDuration; i++) {
          final logDate = _lastPeriodDate!.add(Duration(days: i));
          final log = DailyLog(date: logDate, flowLevel: 'medium');
          await dailyRepo.saveLog(log);
        }
      }

      // 4. Save Settings
      final settingsRepo = ref.read(settingsRepositoryProvider);
      await settingsRepo.setTheme(_theme);
      if (_pin.isNotEmpty) {
        await settingsRepo.setBiometricEnabled(true);
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }


  void _showInfoModal(String title, String description) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.info_outline, color: isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight),
                  const SizedBox(width: 8),
                  Expanded(child: Text(title, style: AppTypography.h2(isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight))),
                ],
              ),
              const SizedBox(height: 16),
              Text(description, style: AppTypography.body(isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight)),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Got it'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Page Builders ---

  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
      child: child,
    );
  }

  Widget _buildNamePage(Color textPrimary, Color textSecondary) {
    return Center(
      child: _buildCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome to Florael 🌱', style: AppTypography.h1(textPrimary)),
            const SizedBox(height: 8),
            Text('To get started, what should we call you?', style: AppTypography.body(textSecondary)),
            const SizedBox(height: 24),
            TextField(
              controller: _nameController,
              focusNode: _nameFocusNode,
              textInputAction: TextInputAction.next,
              style: AppTypography.h2(textPrimary),
              decoration: InputDecoration(
                hintText: 'Your name',
                hintStyle: AppTypography.h2(textSecondary.withValues(alpha: 0.5)),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onEditingComplete: () {
                if (_canContinue) {
                  _nameFocusNode.unfocus();
                  _nextPage();
                }
              },
            ),

          ],
        ),
      ),
    );
  }

  Widget _buildPrivacyPage(Color textPrimary, Color textSecondary, Color accent) {
    return Center(
      child: _buildCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Your Data is Yours 🔒', style: AppTypography.h1(textPrimary)),
            const SizedBox(height: 8),
            Text('Florael stores all your intimate health data securely on your device. We do not sell your data.', style: AppTypography.body(textSecondary)),
          ],
        ),
      ),
    );
  }

  Widget _buildDobPage(Color textPrimary, Color textSecondary, Color accent) {
    return Center(
      child: _buildCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('When were you born? 🎂', style: AppTypography.h1(textPrimary)),
            const SizedBox(height: 8),
            Text('Age helps Florael tailor health insights.', style: AppTypography.body(textSecondary)),
            const SizedBox(height: 32),
            InkWell(
              onTap: () async {
                final now = DateTime.now();
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _dob ?? DateTime(now.year - 25, 1, 1),
                  firstDate: DateTime(now.year - 60),
                  lastDate: now,
                );
                if (picked != null) setState(() => _dob = picked);
              },
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                decoration: BoxDecoration(
                  border: Border.all(color: accent),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.calendar_month, color: accent),
                    const SizedBox(width: 16),
                    Text(
                      _dob != null ? '${_dob!.year}-${_dob!.month.toString().padLeft(2, '0')}-${_dob!.day.toString().padLeft(2, '0')}' : 'Select your birthday',
                      style: AppTypography.h2(textPrimary),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrimaryGoalsPage(Color textPrimary, Color textSecondary, Color accent) {
    Widget buildGoalChip(String goalId, String label) {
      final isSelected = _primaryGoals.contains(goalId);
      return FilterChip(
        label: Text(label),
        selected: isSelected,
        selectedColor: accent.withValues(alpha: 0.2),
        checkmarkColor: accent,
        onSelected: (selected) {
          setState(() {
            if (selected) {
              _primaryGoals.add(goalId);
            } else {
              _primaryGoals.remove(goalId);
            }
          });
        },
      );
    }
    return Center(
      child: _buildCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('What brings you here? 🎯', style: AppTypography.h1(textPrimary)),
            const SizedBox(height: 8),
            Text('Select your primary goals so we can tailor your experience.', style: AppTypography.body(textSecondary)),
            const SizedBox(height: 24),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                buildGoalChip('TRACK_PERIOD', 'Track my period'),
                buildGoalChip('GET_PREGNANT', 'Try to conceive'),
                buildGoalChip('AVOID_PREGNANCY', 'Avoid pregnancy'),
                buildGoalChip('PREGNANCY_TRACKING', 'Pregnancy tracking'),
                buildGoalChip('WELL_BEING', 'Improve well-being'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCycleLengthPage(Color textPrimary, Color textSecondary) {
    return Center(
      child: _buildCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Cycle Length ⏳', style: AppTypography.h1(textPrimary)),
            const SizedBox(height: 8),
            Text('Usually, how many days pass between the start of one period and the next?', style: AppTypography.body(textSecondary)),
            const SizedBox(height: 32),
            Center(
              child: Text('$_cycleLength days', style: AppTypography.display(textPrimary).copyWith(fontSize: 48)),
            ),
            const SizedBox(height: 16),
            Slider(
              value: _cycleLength.toDouble(),
              min: 20, max: 45, divisions: 25,
              onChanged: (val) => setState(() => _cycleLength = val.toInt()),
            ),
            Center(
              child: Text('Slide to adjust', style: AppTypography.label(textSecondary)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLastPeriodPage(Color textPrimary, Color textSecondary, Color accent) {
    return Center(
      child: _buildCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Recent Period 📅', style: AppTypography.h1(textPrimary)),
            const SizedBox(height: 8),
            Text('When did your last period start?', style: AppTypography.body(textSecondary)),
            const SizedBox(height: 24),
            InkWell(
              onTap: () async {
                final now = DateTime.now();
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _lastPeriodDate ?? now.subtract(const Duration(days: 14)),
                  firstDate: DateTime(now.year - 1),
                  lastDate: now,
                );
                if (picked != null) setState(() => _lastPeriodDate = picked);
              },
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                decoration: BoxDecoration(
                  border: Border.all(color: accent),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.calendar_month, color: accent),
                    const SizedBox(width: 16),
                    Text(
                      _lastPeriodDate != null ? '${_lastPeriodDate!.year}-${_lastPeriodDate!.month.toString().padLeft(2, '0')}-${_lastPeriodDate!.day.toString().padLeft(2, '0')}' : 'Select start date',
                      style: AppTypography.h2(textPrimary),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text('How many days did it last?', style: AppTypography.body(textSecondary)),
            const SizedBox(height: 16),
            Center(
              child: Text('$_lastPeriodDuration days', style: AppTypography.display(textPrimary).copyWith(fontSize: 32)),
            ),
            Slider(
              value: _lastPeriodDuration.toDouble(),
              min: 1, max: 15, divisions: 14,
              onChanged: (val) => setState(() => _lastPeriodDuration = val.toInt()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTtcEmotionalStatePage(Color textPrimary, Color textSecondary, Color accent) {
    Widget buildOption(String val, String title) {
      final isSelected = _emotionalState == val;
      return InkWell(
        onTap: () => setState(() => _emotionalState = val),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: isSelected ? accent : Colors.transparent, width: 2),
            borderRadius: BorderRadius.circular(12),
            color: isSelected ? accent.withValues(alpha: 0.1) : Colors.grey.withValues(alpha: 0.05),
          ),
          child: Row(
            children: [
              Icon(isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked, color: isSelected ? accent : textSecondary),
              const SizedBox(width: 16),
              Expanded(child: Text(title, style: AppTypography.h2(textPrimary))),
            ],
          ),
        ),
      );
    }
    return Center(
      child: _buildCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('How are you feeling? 💭', style: AppTypography.h1(textPrimary)),
            const SizedBox(height: 8),
            Text('Trying to conceive can be a lot. How are you feeling about it?', style: AppTypography.body(textSecondary)),
            const SizedBox(height: 24),
            buildOption('optimistic', 'Optimistic & excited'),
            buildOption('anxious', 'A bit anxious or worried'),
            buildOption('neutral', 'Just taking it day by day'),
            buildOption('exhausted', 'Exhausted from the process'),
          ],
        ),
      ),
    );
  }

  Widget _buildTtcTimelinePage(Color textPrimary, Color textSecondary, Color accent) {
    Widget buildOption(String val, String title) {
      final isSelected = _conceptionTimeline == val;
      return InkWell(
        onTap: () => setState(() => _conceptionTimeline = val),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: isSelected ? accent : Colors.transparent, width: 2),
            borderRadius: BorderRadius.circular(12),
            color: isSelected ? accent.withValues(alpha: 0.1) : Colors.grey.withValues(alpha: 0.05),
          ),
          child: Row(
            children: [
              Icon(isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked, color: isSelected ? accent : textSecondary),
              const SizedBox(width: 16),
              Expanded(child: Text(title, style: AppTypography.h2(textPrimary))),
            ],
          ),
        ),
      );
    }
    return Center(
      child: _buildCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Timeline ⏳', style: AppTypography.h1(textPrimary)),
            const SizedBox(height: 8),
            Text('When are you hoping to conceive?', style: AppTypography.body(textSecondary)),
            const SizedBox(height: 24),
            buildOption('asap', 'As soon as possible'),
            buildOption('soon', 'In the next few months'),
            buildOption('eventually', 'Not in a rush, just trying'),
          ],
        ),
      ),
    );
  }

  Widget _buildDueDatePage(Color textPrimary, Color textSecondary, Color accent) {
    return Center(
      child: _buildCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Due Date 👶', style: AppTypography.h1(textPrimary)),
            const SizedBox(height: 8),
            Text('When is your expected due date?', style: AppTypography.body(textSecondary)),
            const SizedBox(height: 32),
            InkWell(
              onTap: () async {
                final now = DateTime.now();
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _dueDate ?? now.add(const Duration(days: 280)),
                  firstDate: now.subtract(const Duration(days: 300)),
                  lastDate: now.add(const Duration(days: 300)),
                );
                if (picked != null) setState(() => _dueDate = picked);
              },
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                decoration: BoxDecoration(
                  border: Border.all(color: accent),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.calendar_month, color: accent),
                    const SizedBox(width: 16),
                    Text(
                      _dueDate != null ? '${_dueDate!.year}-${_dueDate!.month.toString().padLeft(2, '0')}-${_dueDate!.day.toString().padLeft(2, '0')}' : 'Select due date',
                      style: AppTypography.h2(textPrimary),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityPage(Color textPrimary, Color textSecondary, Color accent) {
    Widget buildOption(ActivityLevel level, String title, String desc) {
      final isSelected = _activityLevel == level;
      return InkWell(
        onTap: () => setState(() => _activityLevel = level),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: isSelected ? accent : Colors.transparent, width: 2),
            borderRadius: BorderRadius.circular(12),
            color: isSelected ? accent.withValues(alpha: 0.1) : Colors.grey.withValues(alpha: 0.05),
          ),
          child: Row(
            children: [
              Icon(isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked, color: isSelected ? accent : textSecondary),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTypography.h2(textPrimary)),
                    Text(desc, style: AppTypography.bodySmall(textSecondary)),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }
    return Center(
      child: _buildCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Daily Routine 🏃‍♀️', style: AppTypography.h1(textPrimary)),
            const SizedBox(height: 8),
            Text('How would you describe your physical activity level?', style: AppTypography.body(textSecondary)),
            const SizedBox(height: 24),
            buildOption(ActivityLevel.sedentary, 'Sedentary', 'Mostly sitting, desk job.'),
            buildOption(ActivityLevel.light, 'Light', 'Occasional walks or light exercise.'),
            buildOption(ActivityLevel.moderate, 'Moderate', 'Regular exercise a few times a week.'),
            buildOption(ActivityLevel.active, 'Active', 'Daily intense workouts or highly active job.'),
          ],
        ),
      ),
    );
  }

  Widget _buildMedicalPage(Color textPrimary, Color textSecondary, Color accent) {
    Widget buildToggle(String title, bool value, ValueChanged<bool> onChanged, String infoTitle, String infoDesc) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8.0),
        child: Row(
          children: [
            Expanded(child: Text(title, style: AppTypography.h2(textPrimary))),
            IconButton(
              icon: Icon(Icons.info_outline, color: textSecondary, size: 20),
              onPressed: () => _showInfoModal(infoTitle, infoDesc),
            ),
            Switch(value: value, onChanged: onChanged, activeThumbColor: accent),
          ],
        ),
      );
    }

    return Center(
      child: _buildCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Medical Context 🩺', style: AppTypography.h1(textPrimary)),
            const SizedBox(height: 8),
            Text('Do you have any of the following? This helps Florael understand your patterns.', style: AppTypography.body(textSecondary)),
            const SizedBox(height: 24),
            buildToggle(
              'PCOS', _hasPcos, (val) => setState(() => _hasPcos = val),
              'Polycystic Ovary Syndrome (PCOS)',
              'PCOS is a hormonal disorder common among women of reproductive age.'
            ),
            buildToggle(
              'Endometriosis', _hasEndometriosis, (val) => setState(() => _hasEndometriosis = val),
              'Endometriosis',
              'A condition where tissue similar to the lining of the uterus grows outside the uterus.'
            ),
            buildToggle(
              'Thyroid Condition', _hasThyroidCondition, (val) => setState(() => _hasThyroidCondition = val),
              'Thyroid Condition',
              'Conditions like hypothyroidism or hyperthyroidism can impact cycle regularity.'
            ),
            buildToggle(
              'Hormonal Contraceptives', _isOnHormonalContraceptive, (val) => setState(() => _isOnHormonalContraceptive = val),
              'Hormonal Contraceptives',
              'Includes the pill, patch, ring, or hormonal IUD.'
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildSetupPage(Color textPrimary, Color textSecondary, Color accent) {
    final goalLabels = {
      'TRACK_PERIOD': 'Track my period',
      'GET_PREGNANT': 'Try to conceive',
      'AVOID_PREGNANCY': 'Avoid pregnancy',
      'PREGNANCY_TRACKING': 'Pregnancy tracking',
      'WELL_BEING': 'Improve well-being',
    };

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(top: 16.0),
        child: _buildCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Final Setup 🎯', style: AppTypography.h1(textPrimary)),
              const SizedBox(height: 8),
              Text('Here is a summary of your Florael setup.', style: AppTypography.body(textSecondary)),
              const SizedBox(height: 24),
              Text('SELECTED GOALS', style: AppTypography.label(textSecondary)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _primaryGoals.map((g) {
                  return Chip(
                    label: Text(goalLabels[g] ?? g, style: AppTypography.bodySmall(textPrimary)),
                    backgroundColor: accent.withValues(alpha: 0.15),
                    side: BorderSide(color: accent.withValues(alpha: 0.3)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
              Text('SECURITY & PRIVACY', style: AppTypography.label(textSecondary)),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: accent.withValues(alpha: 0.2)),
                ),
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.shield_outlined, color: accent, size: 32),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('100% On-Device & Private', style: AppTypography.h2(textPrimary)),
                          const SizedBox(height: 4),
                          Text('Your intimate health data never leaves your device.', style: AppTypography.bodySmall(textSecondary)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.bgPrimaryDark : AppColors.bgPrimaryLight;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final accent = isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s24, vertical: AppSpacing.s16),
              child: Row(
                children: [
                  if (_currentIndex > 0)
                    IconButton(
                      icon: Icon(Icons.arrow_back_ios, color: textSecondary, size: 20),
                      onPressed: _prevPage,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    )
                  else
                    const SizedBox(width: 20),
                  Expanded(
                    child: Center(
                      child: Text(
                        'Step ${_currentIndex + 1} of $_totalPages',
                        style: AppTypography.label(textSecondary),
                      ),
                    ),
                  ),
                    const SizedBox(width: 40),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s24),
              child: LinearProgressIndicator(
                value: (_currentIndex + 1) / _totalPages,
                backgroundColor: isDark ? Colors.grey[800] : Colors.grey[200],
                color: accent,
                borderRadius: BorderRadius.circular(4),
                minHeight: 6,
              ),
            ),
            const SizedBox(height: AppSpacing.s32),
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (idx) => setState(() => _currentIndex = idx),
                children: _activeBuilders.map((builder) => builder(textPrimary, textSecondary, accent)).toList(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.s24),
              child: SizedBox(
                width: double.infinity,
                height: AppSpacing.minTapTarget,
                child: ElevatedButton(
                  onPressed: (_isSaving || !_canContinue) ? null : _nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: _isSaving
                      ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                      : Text(_currentIndex == _totalPages - 1 ? 'Finish & Save' : 'Continue', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
