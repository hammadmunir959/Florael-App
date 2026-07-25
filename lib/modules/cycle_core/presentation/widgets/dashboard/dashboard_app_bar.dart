import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:florael/core/theme/app_typography.dart';
import 'package:florael/modules/reminders/presentation/screens/reminders_list_screen.dart';

import 'package:florael/modules/cycle_core/presentation/screens/user_profile_edit_screen.dart';

class DashboardAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DashboardAppBar({
    super.key,
    required this.name,
    required this.streakCount,
    this.textColor,
  });

  final String? name;
  final int streakCount;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final color = textColor ?? (isDark ? Colors.white : Colors.white);
    final dateStr = DateFormat('MMMM d').format(DateTime.now());

    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const UserProfileScreen()),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: color, width: 1.5),
              color: color.withValues(alpha: 0.1),
            ),
            alignment: Alignment.center,
            child: Text(
              name != null && name!.isNotEmpty ? name![0].toUpperCase() : 'V',
              style: AppTypography.h2(color),
            ),
          ),
        ),
      ),
      centerTitle: true,
      title: Text(dateStr, style: AppTypography.h2(color)),
      actions: [
        if (streakCount > 0)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                const Icon(Icons.local_fire_department_rounded, color: Colors.orange, size: 20),
                const SizedBox(width: 4),
                Text('$streakCount', style: AppTypography.h2(color)),
              ],
            ),
          ),
        IconButton(
          icon: Icon(Icons.notifications_none_rounded, color: color),
          onPressed: () {
            // Push to reminders/notifications
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const RemindersListScreen()),
            );
          },
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56.0);
}
