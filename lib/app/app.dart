import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/theme/app_theme.dart';
import '../modules/settings/settings.dart';
import '../modules/reminders/presentation/providers/reminder_providers.dart';
import 'presentation/screens/splash_screen.dart';

/// Composition root — wires ProviderScope, MaterialApp, theming, and AppShell.
/// Theme mode is driven by the settings module's ThemePreference (Phase 4).
final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class FloraelApp extends ConsumerWidget {
  const FloraelApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    
    // Initialize notification scheduler to listen to cycle prediction updates
    ref.watch(notificationSchedulerProvider);

    return MaterialApp(
      navigatorKey: appNavigatorKey,
      title: 'Floreal',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      home: const AppLockOverlay(
        child: SplashScreen(),
      ),
    );
  }
}

