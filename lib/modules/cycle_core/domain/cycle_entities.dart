import 'package:equatable/equatable.dart';

// ─────────────────────────────────────────────────────────────────────────────
// ENTITIES — Cycle Core domain layer
// Sourced from PRD §6.4 and workflow.md §2
// ─────────────────────────────────────────────────────────────────────────────

/// Represents one historical or predicted menstrual cycle period.
/// Maps to the `cycles` table in the DB (specs.md §1).
class CycleEntry extends Equatable {
  const CycleEntry({
    this.id,
    required this.startDate,
    this.endDate,
    this.source = CycleSource.manual,
    this.notes,
    this.createdAt,
  });

  final int? id;
  final DateTime startDate;
  final DateTime? endDate;
  final CycleSource source;
  final String? notes;
  final DateTime? createdAt;

  /// Duration of the period bleed in days (null if end date not logged yet)
  int? get periodLengthDays {
    if (endDate == null) return null;
    return endDate!.difference(startDate).inDays + 1;
  }

  CycleEntry copyWith({
    int? id,
    DateTime? startDate,
    DateTime? endDate,
    CycleSource? source,
    String? notes,
    DateTime? createdAt,
  }) =>
      CycleEntry(
        id: id ?? this.id,
        startDate: startDate ?? this.startDate,
        endDate: endDate ?? this.endDate,
        source: source ?? this.source,
        notes: notes ?? this.notes,
        createdAt: createdAt ?? this.createdAt,
      );

  @override
  List<Object?> get props => [id, startDate, endDate, source, notes, createdAt];
}

/// Whether the cycle was logged manually, seeded from onboarding, or was a prediction.
enum CycleSource { manual, predicted, bootstrap }

enum PredictionConfidence { none, bootstrap, low, moderate, stable }

/// A single fully predicted future cycle.
class CyclePrediction extends Equatable {
  const CyclePrediction({
    required this.periodStart,
    required this.periodEnd,
    required this.fertileWindowStart,
    required this.fertileWindowEnd,
    required this.ovulationDate,
  });

  final DateTime periodStart;
  final DateTime periodEnd;
  final DateTime fertileWindowStart;
  final DateTime fertileWindowEnd;
  final DateTime ovulationDate;

  @override
  List<Object?> get props => [periodStart, periodEnd, fertileWindowStart, fertileWindowEnd, ovulationDate];
}

/// Snapshot of prediction results — always derived, never persisted.
/// Recalculated fresh every time cycle history changes (workflow §2.2 step 8).
class PredictionSnapshot extends Equatable {
  const PredictionSnapshot({
    required this.generatedAt,
    required this.futureCycles,
    required this.averageCycleLength,
    required this.averagePeriodLength,
    required this.stdDev,
    required this.irregularFlag,
    required this.confidenceLevel,
    this.isBootstrap = false,
  });

  final DateTime generatedAt;
  
  /// 1-year forward prediction of cycles
  final List<CyclePrediction> futureCycles;


  // Backward compatibility getters for immediate next cycle
  List<DateTime> get predictedPeriodDates {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return futureCycles
        .where((c) => !c.periodStart.isBefore(today))
        .map((c) => c.periodStart)
        .take(3)
        .toList();
  }

  DateTime? get fertileWindowStart {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    try {
      return futureCycles.firstWhere((c) => !c.fertileWindowEnd.isBefore(today)).fertileWindowStart;
    } catch (_) {
      return null;
    }
  }

  DateTime? get fertileWindowEnd {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    try {
      return futureCycles.firstWhere((c) => !c.fertileWindowEnd.isBefore(today)).fertileWindowEnd;
    } catch (_) {
      return null;
    }
  }

  DateTime? get ovulationDate {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    try {
      return futureCycles.firstWhere((c) => !c.ovulationDate.isBefore(today)).ovulationDate;
    } catch (_) {
      return null;
    }
  }

  final double averageCycleLength;
  final double averagePeriodLength;

  /// Standard deviation of cycle lengths — >7 triggers irregular flag (CC-07)
  final double stdDev;

  /// True when stdDev > 7 days — drives soft warning card on home (CC-07)
  final bool irregularFlag;

  final PredictionConfidence confidenceLevel;
  final bool isBootstrap;

  @override
  List<Object?> get props => [
        generatedAt,
        futureCycles,
        averageCycleLength,
        averagePeriodLength,
        stdDev,
        irregularFlag,
        confidenceLevel,
        isBootstrap,
      ];
}

/// Current phase of the menstrual cycle (CC-08, design.md §6.6)
enum CyclePhase {
  menstruation,
  follicular,
  ovulation,
  luteal,
  unknown;

  String get displayName {
    switch (this) {
      case CyclePhase.menstruation:
        return 'Menstruation';
      case CyclePhase.follicular:
        return 'Follicular';
      case CyclePhase.ovulation:
        return 'Ovulation';
      case CyclePhase.luteal:
        return 'Luteal';
      case CyclePhase.unknown:
        return 'Unknown';
    }
  }

  String get tip {
    switch (this) {
      case CyclePhase.menstruation:
        return 'Rest and gentle movement can help ease discomfort.';
      case CyclePhase.follicular:
        return 'Energy tends to rise — good time for new projects.';
      case CyclePhase.ovulation:
        return 'Energy tends to peak today.';
      case CyclePhase.luteal:
        return 'You may feel the need for more rest. That\'s normal.';
      case CyclePhase.unknown:
        return 'Log your first period to see your cycle phase.';
    }
  }
}

/// User's tracking intent — drives which predictions surface (CC-10)
enum TrackingMode {
  justTracking,
  tryingToConceive,
  avoidPregnancy;

  String get displayName {
    switch (this) {
      case TrackingMode.justTracking:
        return 'Just Tracking';
      case TrackingMode.tryingToConceive:
        return 'Trying to Conceive';
      case TrackingMode.avoidPregnancy:
        return 'Avoid Pregnancy';
    }
  }
}

/// Flow intensity levels for daily period logging (CC-02)
enum FlowLevel {
  light,
  medium,
  heavy,
  spotting;

  String get displayName {
    switch (this) {
      case FlowLevel.light:
        return 'Light';
      case FlowLevel.medium:
        return 'Medium';
      case FlowLevel.heavy:
        return 'Heavy';
      case FlowLevel.spotting:
        return 'Spotting';
    }
  }
}

enum ActivityLevel {
  sedentary,
  light,
  moderate,
  active,
}

class PeriodDayLog extends Equatable {
  const PeriodDayLog({
    this.id,
    required this.cycleId,
    required this.logDate,
    this.flowLevel,
    this.painLevel,
    this.notes,
  });

  final int? id;
  final int cycleId;
  final DateTime logDate;
  final FlowLevel? flowLevel;
  final int? painLevel; // 0-10
  final String? notes;

  @override
  List<Object?> get props => [id, cycleId, logDate, flowLevel, painLevel, notes];
}

class UserProfile extends Equatable {
  const UserProfile({
    this.name,
    this.dateOfBirth,
    this.manualCycleLength,
    this.manualPeriodLength,
    this.hasPcos = false,
    this.hasEndometriosis = false,
    this.hasThyroidCondition = false,
    this.isOnHormonalContraceptive = false,
    this.activityLevel = ActivityLevel.moderate,
    this.trackingMode = TrackingMode.justTracking,
    this.primaryGoals = const [],
    this.lastPeriodDate,
    this.lastPeriodDuration,
    this.lutealLength = 14,
    this.onboardingCompleted = false,
  });

  final String? name;
  final DateTime? dateOfBirth;
  final int? manualCycleLength;
  final int? manualPeriodLength;
  final bool hasPcos;
  final bool hasEndometriosis;
  final bool hasThyroidCondition;
  final bool isOnHormonalContraceptive;
  final ActivityLevel activityLevel;
  final TrackingMode trackingMode;
  final List<String> primaryGoals;
  final DateTime? lastPeriodDate;
  final int? lastPeriodDuration;
  final int lutealLength;
  final bool onboardingCompleted;

  int? get ageInYears {
    if (dateOfBirth == null) return null;
    final now = DateTime.now();
    int age = now.year - dateOfBirth!.year;
    if (now.month < dateOfBirth!.month ||
        (now.month == dateOfBirth!.month && now.day < dateOfBirth!.day)) {
      age--;
    }
    return age;
  }

  UserProfile copyWith({
    String? name,
    DateTime? dateOfBirth,
    int? manualCycleLength,
    int? manualPeriodLength,
    bool? hasPcos,
    bool? hasEndometriosis,
    bool? hasThyroidCondition,
    bool? isOnHormonalContraceptive,
    ActivityLevel? activityLevel,
    TrackingMode? trackingMode,
    List<String>? primaryGoals,
    DateTime? lastPeriodDate,
    int? lastPeriodDuration,
    int? lutealLength,
    bool? onboardingCompleted,
  }) {
    return UserProfile(
      name: name ?? this.name,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      manualCycleLength: manualCycleLength ?? this.manualCycleLength,
      manualPeriodLength: manualPeriodLength ?? this.manualPeriodLength,
      hasPcos: hasPcos ?? this.hasPcos,
      hasEndometriosis: hasEndometriosis ?? this.hasEndometriosis,
      hasThyroidCondition: hasThyroidCondition ?? this.hasThyroidCondition,
      isOnHormonalContraceptive: isOnHormonalContraceptive ?? this.isOnHormonalContraceptive,
      activityLevel: activityLevel ?? this.activityLevel,
      trackingMode: trackingMode ?? this.trackingMode,
      primaryGoals: primaryGoals ?? this.primaryGoals,
      lastPeriodDate: lastPeriodDate ?? this.lastPeriodDate,
      lastPeriodDuration: lastPeriodDuration ?? this.lastPeriodDuration,
      lutealLength: lutealLength ?? this.lutealLength,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    );
  }

  @override
  List<Object?> get props => [
        name,
        dateOfBirth,
        manualCycleLength,
        manualPeriodLength,
        hasPcos,
        hasEndometriosis,
        hasThyroidCondition,
        isOnHormonalContraceptive,
        activityLevel,
        trackingMode,
        primaryGoals,
        lastPeriodDate,
        lastPeriodDuration,
        lutealLength,
        onboardingCompleted,
      ];
}

class CycleOverlapException implements Exception {
  final String message;
  CycleOverlapException(this.message);
  
  @override
  String toString() => message;
}
