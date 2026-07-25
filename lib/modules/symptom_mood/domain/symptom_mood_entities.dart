import 'dart:convert';
import 'package:equatable/equatable.dart';

// ─────────────────────────────────────────────────────────────────────────────
// ENTITIES — Symptom & Mood domain layer
// Sourced from PRD §7 (SM-01 through SM-09) and workflow §3
// ─────────────────────────────────────────────────────────────────────────────

/// Represents a single day's symptom, mood, and lifestyle log.
/// Maps to the `daily_logs` table.
class DailyLog extends Equatable {
  const DailyLog({
    this.id,
    required this.date,
    this.flowLevel,
    this.symptoms = const [],
    this.moodScore,
    this.energy,
    this.sleepHours,
    this.waterGlasses = 0,
    this.waterTargetGlasses = 8,
    this.bbt,
    this.sexActivity = const [],
    this.dischargeType,
    this.digestionSymptoms = const [],
    this.ovulationTest,
    this.pregnancyTest,
    this.pillsTaken = const [],
    this.weightKg,
    this.note,
  });

  final int? id;
  
  /// Normalized to midnight for uniqueness constraints (1 log per day)
  final DateTime date;
  
  /// 'light' | 'medium' | 'heavy' | 'spotting'
  final String? flowLevel;
  
  /// List of symptom tags (e.g. ['Cramps', 'Headache'])
  final List<String> symptoms;
  
  /// 1 (very low) to 5 (great)
  final int? moodScore;

  /// String representation of mood derived from [moodScore]
  String? get mood {
    if (moodScore == null) return null;
    switch (moodScore) {
      case 1:
        return 'Very Low';
      case 2:
        return 'Low';
      case 3:
        return 'Neutral';
      case 4:
        return 'Good';
      case 5:
        return 'Great';
      default:
        return 'Mood $moodScore/5';
    }
  }

  
  /// 'low' | 'medium' | 'high'
  final String? energy;
  
  final double? sleepHours;
  final int waterGlasses;
  final int waterTargetGlasses;
  final double? bbt;
  final List<String> sexActivity;
  final String? dischargeType;
  final List<String> digestionSymptoms;
  final String? ovulationTest;
  final String? pregnancyTest;
  final List<String> pillsTaken;
  final double? weightKg;
  final String? note;

  bool get isEmpty =>
      flowLevel == null &&
      symptoms.isEmpty &&
      moodScore == null &&
      energy == null &&
      sleepHours == null &&
      waterGlasses == 0 &&
      bbt == null &&
      sexActivity.isEmpty &&
      dischargeType == null &&
      digestionSymptoms.isEmpty &&
      ovulationTest == null &&
      pregnancyTest == null &&
      pillsTaken.isEmpty &&
      weightKg == null &&
      (note == null || note!.trim().isEmpty);

  DailyLog copyWith({
    int? id,
    DateTime? date,
    List<String>? symptoms,
    bool clearFlowLevel = false,
    String? flowLevel,
    bool clearMoodScore = false,
    int? moodScore,
    bool clearEnergy = false,
    String? energy,
    bool clearSleepHours = false,
    double? sleepHours,
    int? waterGlasses,
    int? waterTargetGlasses,
    bool clearBbt = false,
    double? bbt,
    List<String>? sexActivity,
    bool clearDischargeType = false,
    String? dischargeType,
    List<String>? digestionSymptoms,
    bool clearOvulationTest = false,
    String? ovulationTest,
    bool clearPregnancyTest = false,
    String? pregnancyTest,
    List<String>? pillsTaken,
    bool clearWeightKg = false,
    double? weightKg,
    bool clearNote = false,
    String? note,
  }) {
    return DailyLog(
      id: id ?? this.id,
      date: date ?? this.date,
      symptoms: symptoms ?? this.symptoms,
      flowLevel: clearFlowLevel ? null : (flowLevel ?? this.flowLevel),
      moodScore: clearMoodScore ? null : (moodScore ?? this.moodScore),
      energy: clearEnergy ? null : (energy ?? this.energy),
      sleepHours: clearSleepHours ? null : (sleepHours ?? this.sleepHours),
      waterGlasses: waterGlasses ?? this.waterGlasses,
      waterTargetGlasses: waterTargetGlasses ?? this.waterTargetGlasses,
      bbt: clearBbt ? null : (bbt ?? this.bbt),
      sexActivity: sexActivity ?? this.sexActivity,
      dischargeType: clearDischargeType ? null : (dischargeType ?? this.dischargeType),
      digestionSymptoms: digestionSymptoms ?? this.digestionSymptoms,
      ovulationTest: clearOvulationTest ? null : (ovulationTest ?? this.ovulationTest),
      pregnancyTest: clearPregnancyTest ? null : (pregnancyTest ?? this.pregnancyTest),
      pillsTaken: pillsTaken ?? this.pillsTaken,
      weightKg: clearWeightKg ? null : (weightKg ?? this.weightKg),
      note: clearNote ? null : (note ?? this.note),
    );
  }

  @override
  List<Object?> get props => [
        id,
        date,
        flowLevel,
        symptoms,
        moodScore,
        energy,
        sleepHours,
        waterGlasses,
        waterTargetGlasses,
        bbt,
        sexActivity,
        dischargeType,
        digestionSymptoms,
        ovulationTest,
        pregnancyTest,
        pillsTaken,
        weightKg,
        note,
      ];
}

class DailyCheckinStateEntity extends Equatable {
  const DailyCheckinStateEntity({
    required this.logDate,
    this.startedAt,
    this.completedAt,
    this.skipped = false,
    this.promptShown = false,
  });

  final DateTime logDate;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final bool skipped;
  final bool promptShown;

  @override
  List<Object?> get props => [logDate, startedAt, completedAt, skipped, promptShown];
}

/// A custom user-defined symptom tag (SM-06).
/// Will be persisted in shared preferences or a simple setting since it's just strings,
/// but keeping it structured here.
class CustomSymptomTag extends Equatable {
  const CustomSymptomTag({required this.label});
  final String label;

  @override
  List<Object?> get props => [label];
}

/// Helper extension to serialize/deserialize symptom lists for Drift JSON storage
extension SymptomListSerialization on List<String> {
  String toJsonString() => jsonEncode(this);
  static List<String> fromJsonString(String? json) {
    if (json == null || json.isEmpty) return [];
    try {
      final List<dynamic> decoded = jsonDecode(json);
      return decoded.map((e) => e.toString()).toList();
    } catch (_) {
      return [];
    }
  }
}
