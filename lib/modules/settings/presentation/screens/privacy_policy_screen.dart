import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/spacing.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.bgPrimaryDark : AppColors.bgPrimaryLight;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final surfaceColor = isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        title: const Text('Privacy Policy'),
        backgroundColor: bg,
        foregroundColor: textPrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.s24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Your Data is Yours 🔒', style: AppTypography.h1(textPrimary)),
            const SizedBox(height: AppSpacing.s16),
            Text(
              'Florael is built with an offline-first architecture. This means your data is stored locally on your device and never leaves your phone unless you choose to export it.',
              style: AppTypography.body(textSecondary),
            ),
            const SizedBox(height: AppSpacing.s32),
            
            _buildSection(
              title: '1. Local Storage Only',
              content: 'All your health logs, insights, and predictions are processed and stored entirely on your device using a secure local database.',
              icon: Icons.storage_rounded,
              surfaceColor: surfaceColor,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
              isDark: isDark,
            ),
            const SizedBox(height: AppSpacing.s16),
            
            _buildSection(
              title: '2. No Third-Party Tracking',
              content: 'We do not integrate with third-party trackers, analytics, or ad networks. Your data is not sold or shared with anyone.',
              icon: Icons.block,
              surfaceColor: surfaceColor,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
              isDark: isDark,
            ),
            const SizedBox(height: AppSpacing.s16),
            
            _buildSection(
              title: '3. Built-In Security',
              content: 'For extra privacy, you can enable a PIN code or biometric authentication in Settings to lock the app. This prevents unauthorized access even if your phone is unlocked.',
              icon: Icons.fingerprint,
              surfaceColor: surfaceColor,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
              isDark: isDark,
            ),
            const SizedBox(height: AppSpacing.s16),

            _buildSection(
              title: '4. Complete Control',
              content: 'You can delete your data at any time from the app settings, which irreversibly erases it from your device.',
              icon: Icons.delete_outline,
              surfaceColor: surfaceColor,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
              isDark: isDark,
            ),
            const SizedBox(height: AppSpacing.s32),

            Center(
              child: Text(
                'Last updated: July 2026',
                style: AppTypography.label(textSecondary),
              ),
            ),
            const SizedBox(height: 64.0),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required String content,
    required IconData icon,
    required Color surfaceColor,
    required Color textPrimary,
    required Color textSecondary,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s20),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? AppColors.borderSubtleDark : AppColors.borderSubtleLight),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight, size: 28),
          const SizedBox(width: AppSpacing.s16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTypography.h2(textPrimary)),
                const SizedBox(height: AppSpacing.s8),
                Text(content, style: AppTypography.bodySmall(textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
