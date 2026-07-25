import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/providers.dart';
import '../../data/cycle_dao.dart';
import '../../data/cycle_repository.dart';
import '../../domain/cycle_entities.dart';
import '../../domain/prediction_engine.dart';

// ─────────────────────────────────────────────────────────────────────────────
// CYCLE CORE PROVIDERS — scoped to this module
// Sourced from implementation plan Phase 1, Step 1.3
// ─────────────────────────────────────────────────────────────────────────────

import 'user_profile_provider.dart';

/// CycleDao — wraps the shared DB
final cycleDaoProvider = Provider<CycleDao>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return CycleDao(db);
});

/// CycleRepository — the module's single public interface
final cycleRepositoryProvider = Provider<CycleRepository>((ref) {
  final dao = ref.watch(cycleDaoProvider);
  final profileDao = ref.watch(userProfileDaoProvider);
  return CycleRepository(dao, profileDao);
});

/// Reactive stream of all cycle entries — drives Home + Calendar
final cycleListProvider = StreamProvider<List<CycleEntry>>((ref) {
  final repo = ref.watch(cycleRepositoryProvider);
  return repo.watchAllCycles();
});

/// Reactive prediction snapshot stream — also consumed by Reminders module
final predictionStreamProvider = StreamProvider<PredictionSnapshot?>((ref) {
  final repo = ref.watch(cycleRepositoryProvider);
  return repo.watchNextPredictedPeriod();
});

/// Current cycle day (1-indexed)
final currentCycleDayProvider = Provider<int>((ref) {
  final cycles = ref.watch(cycleListProvider).valueOrNull ?? [];
  return PredictionEngine.currentCycleDay(cycles);
});

/// Current cycle phase (enum)
final currentCyclePhaseProvider = Provider<CyclePhase>((ref) {
  final cycles = ref.watch(cycleListProvider).valueOrNull ?? [];
  final snapshot = ref.watch(predictionStreamProvider).valueOrNull;
  return PredictionEngine.currentPhase(cycles: cycles, snapshot: snapshot);
});

/// TrackingMode — read from UserProfile
final trackingModeProvider = Provider<TrackingMode>((ref) {
  final profile = ref.watch(userProfileStreamProvider).valueOrNull;
  return profile?.trackingMode ?? TrackingMode.justTracking;
});

/// Whether the home should show the irregular cycle warning card (CC-07)
final irregularCycleFlagProvider = Provider<bool>((ref) {
  final snapshot = ref.watch(predictionStreamProvider).valueOrNull;
  return snapshot?.irregularFlag ?? false;
});

/// Whether the user has dismissed the irregular cycle card (session-only)
final irregularCardDismissedProvider = StateProvider<bool>((ref) => false);
