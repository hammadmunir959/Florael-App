/// Cycle Core module — public barrel file.
/// OTHER MODULES MAY ONLY IMPORT THIS FILE, never internal files.
/// Enforces TR-A02: no module imports another module's internal classes.
library;

// Domain entities (read-only data classes)
export 'domain/cycle_entities.dart';
export 'domain/prediction_engine.dart';
export 'domain/intelligence/health_alert.dart';
export 'domain/intelligence/advice_card.dart';
export 'domain/intelligence/intelligence_report.dart';

// Public repository interface (read-only methods + stream)
export 'data/cycle_repository.dart' show CycleRepository;

// Riverpod providers consumed by other modules:
// - cycleRepositoryProvider (for Reminders, Settings)
// - predictionStreamProvider (for Reminders auto-reschedule)
// - cycleListProvider (for Insights)
export 'presentation/providers/cycle_providers.dart'
    show
        cycleRepositoryProvider,
        cycleListProvider,
        predictionStreamProvider,
        currentCycleDayProvider,
        currentCyclePhaseProvider,
        trackingModeProvider,
        irregularCycleFlagProvider;
export 'presentation/providers/user_profile_provider.dart' show userProfileStreamProvider;
export 'presentation/providers/intelligence_provider.dart' show intelligenceReportProvider;
export 'presentation/providers/period_log_provider.dart' show allPeriodLogsProvider, cyclePeriodLogsProvider;

// Screens (for composition root / navigation wiring)
export 'presentation/screens/home_dashboard_screen.dart';
export 'presentation/screens/calendar_view_screen.dart';
export 'presentation/screens/cycle_history_screen.dart';
export 'presentation/screens/log_period_screen.dart';
export 'presentation/screens/onboarding_flow_screen.dart';
