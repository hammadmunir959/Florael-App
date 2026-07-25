

// Domain entities (read-only data classes)
export 'domain/symptom_mood_entities.dart' show DailyLog, CustomSymptomTag;

// Public repository interface (read-only methods)
export 'data/daily_log_repository.dart' show DailyLogRepository;

// Riverpod providers consumed by other modules:
// - dailyLogRepositoryProvider (for Reminders, Settings, Insights)
// - logHistoryProvider (for Insights)
export 'presentation/providers/symptom_mood_providers.dart'
    show
        dailyLogRepositoryProvider,
        dailyLogProvider,
        logHistoryProvider;

// Screens (for composition root / navigation wiring)

export 'presentation/screens/log_history_screen.dart';
