import 'package:flutter/material.dart';
import 'package:florael/core/theme/spacing.dart';

class OnboardingScaffold extends StatelessWidget {
  final String title;
  final String? subtitle;
  final double progress;
  final bool showSkip;
  final VoidCallback? onSkip;
  final Widget child;
  final String buttonText;
  final VoidCallback? onNext;
  final bool isNextEnabled;

  const OnboardingScaffold({
    super.key,
    required this.title,
    this.subtitle,
    required this.progress,
    this.showSkip = false,
    this.onSkip,
    required this.child,
    this.buttonText = 'Next',
    this.onNext,
    this.isNextEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: LinearProgressIndicator(
          value: progress,
          backgroundColor: theme.colorScheme.surface,
          valueColor: AlwaysStoppedAnimation<Color>(theme.colorScheme.primary),
        ),
        actions: [
          if (showSkip)
            TextButton(
              onPressed: onSkip,
              child: Text(
                'Skip',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                ),
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: AppSpacing.s24),
                    Text(
                      title,
                      style: theme.textTheme.displayLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 28,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: AppSpacing.s12),
                      Text(
                        subtitle!,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                    const SizedBox(height: AppSpacing.s32),
                    child,
                    const SizedBox(height: AppSpacing.s32),
                  ],
                ),
              ),
            ),
            // Bottom fixed button
            Container(
              padding: const EdgeInsets.all(AppSpacing.s24),
              decoration: BoxDecoration(
                color: theme.scaffoldBackgroundColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: isNextEnabled ? onNext : null,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 56),
                ),
                child: Text(buttonText),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
