import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../modules/cycle_core/cycle_core.dart';
import '../../modules/settings/settings.dart';
import '../../modules/symptom_mood/presentation/providers/symptom_mood_providers.dart';

import '../../modules/education/presentation/screens/education_hub_screen.dart';
import 'package:florael/app/presentation/screens/daily_checkin_screen.dart';
import '../../modules/cycle_core/presentation/widgets/dashboard/dashboard_app_bar.dart';

/// Navigation destinations
enum AppDestination {
  home,
  calendar,
  learn,
  settings,
}

final _currentIndexProvider = StateProvider<int>((ref) => 0, name: 'shellCurrentIndexProvider');

/// App navigation shell with bottom navigation bar.
/// Matches the 5-destination layout from design.md §7 with a center FAB-style Log button.
class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key});

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  // Real module screens — replaced per phase per implementation plan
  static const List<Widget> _screens = [
    HomeDashboardScreen(),
    CalendarViewScreen(),
    EducationHubScreen(),
    SettingsHomeScreen(),
  ];

  void _onLogPressed(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DailyCheckInScreen(date: DateTime.now())),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(userProfileStreamProvider);

    return profileAsync.when(
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (err, stack) => Scaffold(body: Center(child: Text('Error loading profile: $err'))),
      data: (profile) {
        final needsOnboarding = !profile.onboardingCompleted;

        if (needsOnboarding) {
          return const OnboardingFlowScreen();
        }

        final currentIndex = ref.watch(_currentIndexProvider);
        final colorScheme = Theme.of(context).colorScheme;
        final isDark = Theme.of(context).brightness == Brightness.dark;
        
        // Define text color for appbar based on current screen
        // Home has gradient so white is good. Learn/Settings have background so use text primary.
        final appBarTextColor = (currentIndex == 0) 
            ? Colors.white 
            : (isDark ? Colors.white : Colors.black87);

        final streakCount = ref.watch(logStreakProvider).valueOrNull ?? 0;

        return Scaffold(
          extendBodyBehindAppBar: true,
          appBar: DashboardAppBar(
            name: profile.name,
            streakCount: streakCount,
            textColor: appBarTextColor,
          ),
          body: _screens[currentIndex],
          bottomNavigationBar: _buildBottomNav(context, currentIndex, colorScheme),
          floatingActionButton: _buildLogFab(context, colorScheme),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
          extendBody: true, // Allow content to go behind transparent nav bar if needed
        );
      },
    );
  }

  Widget _buildBottomNav(
    BuildContext context,
    int currentIndex,
    ColorScheme colorScheme,
  ) {
    return BottomAppBar(
      color: Theme.of(context).brightness == Brightness.dark 
        ? const Color(0xFF2A222C) 
        : const Color(0xFFFFFFFF),
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(
            icon: Icons.home_outlined,
            selectedIcon: Icons.home,
            label: 'Home',
            selected: currentIndex == 0,
            onTap: () => ref.read(_currentIndexProvider.notifier).state = 0,
          ),
          _NavItem(
            icon: Icons.calendar_month_outlined,
            selectedIcon: Icons.calendar_month,
            label: 'Calendar',
            selected: currentIndex == 1,
            onTap: () => ref.read(_currentIndexProvider.notifier).state = 1,
          ),
          // Center spacer for FAB
          const SizedBox(width: 56),
          _NavItem(
            icon: Icons.auto_stories_outlined,
            selectedIcon: Icons.auto_stories,
            label: 'Learn',
            selected: currentIndex == 2,
            onTap: () => ref.read(_currentIndexProvider.notifier).state = 2,
          ),
          _NavItem(
            icon: Icons.settings_outlined,
            selectedIcon: Icons.settings,
            label: 'Settings',
            selected: currentIndex == 3,
            onTap: () => ref.read(_currentIndexProvider.notifier).state = 3,
          ),
        ],
      ),
    );
  }

  Widget _buildLogFab(BuildContext context, ColorScheme colorScheme) {
    return Container(
      margin: const EdgeInsets.only(top: 32),
      height: 64,
      width: 64,
      child: FloatingActionButton(
        onPressed: () => _onLogPressed(context),
        backgroundColor: const Color(0xFFD9A0AE),
        foregroundColor: Colors.white,
        elevation: 4,
        tooltip: 'Log',
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: const Icon(Icons.add, size: 32),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? Theme.of(context).colorScheme.primary
        : Theme.of(context).colorScheme.onSurface.withAlpha(150);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(selected ? selectedIcon : icon, color: color, size: 24),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(fontSize: 11, color: color),
            ),
          ],
        ),
      ),
    );
  }
}

