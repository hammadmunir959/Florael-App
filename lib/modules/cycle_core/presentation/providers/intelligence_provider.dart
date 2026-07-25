import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/intelligence/intelligence_engine.dart';
import '../../domain/intelligence/intelligence_report.dart';
import '../../domain/intelligence/medical_rules.dart';
import '../../domain/intelligence/age_adjusted_rules.dart';
import '../../domain/intelligence/advice_generator.dart';
import 'cycle_providers.dart';
import 'user_profile_provider.dart';
import '../../../symptom_mood/presentation/providers/symptom_mood_providers.dart';

/// Provides the singleton IntelligenceEngine configured with rules.
final intelligenceEngineProvider = Provider<IntelligenceEngine>((ref) {
  final rules = <MedicalRule>[
    ShortCycleRule(),
    LongCycleRule(),
    ProlongedMenstruationRule(),
    HeavyBleedingRule(),
    DysmenorrheaRule(),
    AgeAdjustedCycleLengthRule(),
    PcosContextRule(),
    HormonalContraceptiveContextRule(),
  ];
  final adviceGen = AdviceGenerator();
  return IntelligenceEngine(rules, adviceGen);
});

/// Reactive stream of the IntelligenceReport.
/// Re-computes anytime cycles, daily logs, user profile, or predictions change.
/// Uses DailyLog (SymptomMood module) for PMS pattern detection — not PeriodDayLog.
final intelligenceReportProvider = FutureProvider<IntelligenceReport>((ref) async {
  final engine = ref.watch(intelligenceEngineProvider);

  final cycles = await ref.watch(cycleListProvider.future);
  // Read all daily logs via SymptomMood's published provider (one-way dependency)
  final allLogs = await ref.watch(allDailyLogsProvider.future);
  final profile = ref.watch(userProfileStreamProvider).valueOrNull;
  final snapshot = ref.watch(predictionStreamProvider).valueOrNull;

  return engine.generateReport(cycles, allLogs, profile, snapshot);
});
