import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/spacing.dart';
import '../../domain/cycle_entities.dart';
import '../providers/cycle_providers.dart';
import 'log_period_screen.dart';

/// Cycle History screen — design.md §8.1, wireframe §10.4
/// Vertical list of past cycle entries, swipe-to-delete with confirmation.
class CycleHistoryScreen extends ConsumerWidget {
  const CycleHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cyclesAsync = ref.watch(cycleListProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary =
        isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary =
        isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final bgColor =
        isDark ? AppColors.bgPrimaryDark : AppColors.bgPrimaryLight;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        title: Text('Cycle History', style: AppTypography.h1(textPrimary)),
      ),
      body: cyclesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (cycles) {
          if (cycles.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.water_drop_outlined,
                      size: 56,
                      color: isDark
                          ? AppColors.accentSoftDark
                          : AppColors.accentSoftLight),
                  const SizedBox(height: AppSpacing.s16),
                  Text('No cycles logged yet',
                      style: AppTypography.body(textSecondary)),
                ],
              ),
            );
          }

          // Show most recent first
          final List<CycleEntry> sorted = List<CycleEntry>.from(cycles)
            ..sort((a, b) => b.startDate.compareTo(a.startDate));

          return ListView.separated(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenPadding,
                vertical: AppSpacing.s16),
            itemCount: sorted.length,
            separatorBuilder: (_, _) =>
                const SizedBox(height: AppSpacing.cardGap),
            itemBuilder: (context, index) {
              final cycle = sorted[index];
              return _CycleCard(
                cycle: cycle,
                isDark: isDark,
                textPrimary: textPrimary,
                textSecondary: textSecondary,
                onEdit: () => _openEdit(context, cycle),
                onDelete: () => _confirmDelete(context, ref, cycle),
              );
            },
          );
        },
      ),
    );
  }

  void _openEdit(BuildContext context, CycleEntry cycle) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => LogPeriodScreen(existingEntry: cycle),
    );
  }

  Future<void> _confirmDelete(
      BuildContext context, WidgetRef ref, CycleEntry cycle) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete cycle?'),
        content: const Text(
            'This will remove this entry and recalculate all predictions.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Delete',
                  style: TextStyle(color: Colors.red))),
        ],
      ),
    );

    if (confirmed == true && cycle.id != null) {
      await ref.read(cycleRepositoryProvider).deleteCycleEntry(cycle.id!);
    }
  }
}

class _CycleCard extends StatelessWidget {
  const _CycleCard({
    required this.cycle,
    required this.isDark,
    required this.textPrimary,
    required this.textSecondary,
    required this.onEdit,
    required this.onDelete,
  });

  final CycleEntry cycle;
  final bool isDark;
  final Color textPrimary, textSecondary;
  final VoidCallback onEdit, onDelete;

  @override
  Widget build(BuildContext context) {
    final surfaceColor =
        isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;
    final borderColor =
        isDark ? AppColors.borderSubtleDark : AppColors.borderSubtleLight;
    final fmt = DateFormat('MMM d, yyyy');
    final duration = cycle.periodLengthDays;

    return Dismissible(
      key: Key('cycle_${cycle.id}'),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: AppSpacing.s20),
        decoration: BoxDecoration(
          color: isDark
              ? AppColors.signalErrorDark
              : AppColors.signalErrorLight,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      confirmDismiss: (_) async {
        onDelete();
        return false; // Let our dialog handle the actual delete
      },
      child: GestureDetector(
        onTap: onEdit,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.cardPadding),
          decoration: BoxDecoration(
            color: surfaceColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor),
          ),
          child: Row(
            children: [
              Icon(Icons.water_drop,
                  color: isDark
                      ? AppColors.signalPeriodDark
                      : AppColors.signalPeriodLight,
                  size: 20),
              const SizedBox(width: AppSpacing.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cycle.endDate != null
                          ? '${fmt.format(cycle.startDate)} – ${fmt.format(cycle.endDate!)}'
                          : 'Started ${fmt.format(cycle.startDate)}',
                      style: AppTypography.body(textPrimary),
                    ),
                    if (duration != null)
                      Text(
                        '$duration days · ${cycle.source == CycleSource.predicted ? 'Predicted' : 'Logged'}',
                        style: AppTypography.bodySmall(textSecondary),
                      ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: textSecondary, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
