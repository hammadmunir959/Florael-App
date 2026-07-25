import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:florael/core/theme/spacing.dart';
import '../../cycle_core/presentation/providers/user_profile_provider.dart';
import '../../cycle_core/domain/cycle_entities.dart';
import '../../../core/navigation/app_shell.dart';
import '../controllers/onboarding_controller.dart';


class ProcessingScreen extends ConsumerStatefulWidget {
  const ProcessingScreen({super.key});

  @override
  ConsumerState<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends ConsumerState<ProcessingScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3), // Simulates processing time
    );

    _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOutCubic,
      ),
    );

    _animationController.forward();

    // Trigger data save and navigation
    _finalizeOnboarding();
  }

  Future<void> _finalizeOnboarding() async {
    // Wait for the animation to finish
    await Future.delayed(const Duration(seconds: 3));
    
    if (!mounted) return;

    // Save state to the Drift database
    try {
      final dao = ref.read(userProfileDaoProvider);
      final profile = await dao.getProfile();
      final data = ref.read(onboardingControllerProvider);
      
      final updatedProfile = UserProfile(
        name: data.name ?? profile.name,
        dateOfBirth: profile.dateOfBirth,
        manualCycleLength: profile.manualCycleLength,
        manualPeriodLength: profile.manualPeriodLength,
        hasPcos: profile.hasPcos,
        hasEndometriosis: profile.hasEndometriosis,
        hasThyroidCondition: profile.hasThyroidCondition,
        isOnHormonalContraceptive: profile.isOnHormonalContraceptive,
        activityLevel: profile.activityLevel,
        trackingMode: profile.trackingMode,
        primaryGoals: data.primaryGoals.isNotEmpty ? data.primaryGoals : profile.primaryGoals,
        lastPeriodDate: profile.lastPeriodDate,
        lastPeriodDuration: profile.lastPeriodDuration,
        lutealLength: profile.lutealLength,
        onboardingCompleted: true, // Mark onboarding as done!
      );
      
      await dao.updateProfile(updatedProfile);
    } catch (e) {
      debugPrint('Error saving onboarding data: $e');
    }
    
    debugPrint('🎉 Onboarding Complete! Routing to Dashboard...');

    // Guard against widget being unmounted during async operations
    if (!mounted) return;

    // Pop everything off the stack and re-enter the main app shell
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const AppShell()),
      (route) => false,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedBuilder(
                animation: _progressAnimation,
                builder: (context, child) {
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 150,
                        height: 150,
                        child: CircularProgressIndicator(
                          value: _progressAnimation.value,
                          strokeWidth: 8,
                          backgroundColor: theme.colorScheme.surface,
                          valueColor: AlwaysStoppedAnimation<Color>(theme.colorScheme.primary),
                          strokeCap: StrokeCap.round,
                        ),
                      ),
                      Text(
                        '${(_progressAnimation.value * 100).toInt()}%',
                        style: theme.textTheme.displaySmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: AppSpacing.s48),
              Text(
                'Personalizing your experience',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.s12),
              Text(
                'Florael is configuring your unique insights and cycle prediction engine based on your goals.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
