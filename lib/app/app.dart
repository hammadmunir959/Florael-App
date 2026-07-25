import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/theme/app_theme.dart';
import '../core/navigation/app_shell.dart';
import '../modules/settings/settings.dart';
import '../modules/reminders/presentation/providers/reminder_providers.dart';
import '../modules/cycle_core/cycle_core.dart';

/// Composition root — wires ProviderScope, MaterialApp, theming, and AppShell.
/// Theme mode is driven by the settings module's ThemePreference (Phase 4).
/// For Phase 0, defaults to system theme.
final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class FloraelApp extends ConsumerWidget {
  const FloraelApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    
    // Initialize notification scheduler to listen to cycle prediction updates
    ref.watch(notificationSchedulerProvider);

    final profileAsync = ref.watch(userProfileStreamProvider);
    
    Widget homeWidget;
    if (profileAsync.isLoading) {
      homeWidget = const Scaffold(body: Center(child: CircularProgressIndicator()));
    } else {
      final profile = profileAsync.valueOrNull;
      if (profile?.onboardingCompleted == true) {
        homeWidget = const AppShell();
      } else {
        homeWidget = const OnboardingFlowScreen();
      }
    }

    return MaterialApp(
      navigatorKey: appNavigatorKey,
      title: 'Florael',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      home: AppLockOverlay(
        child: homeWidget,
      ),
    );
  }
}
