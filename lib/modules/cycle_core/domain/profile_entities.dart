class ConceptionProfile {
  final int? id;
  final String? emotionalState;
  final String? conceptionTimeline;
  final String? tryingDuration;
  final bool? tracksFertileDays;
  final bool? knowsDischargeSigns;
  final String? pregnancyHistory;
  final String? prenatalVitamins;

  const ConceptionProfile({
    this.id,
    this.emotionalState,
    this.conceptionTimeline,
    this.tryingDuration,
    this.tracksFertileDays,
    this.knowsDischargeSigns,
    this.pregnancyHistory,
    this.prenatalVitamins,
  });

  ConceptionProfile copyWith({
    int? id,
    String? emotionalState,
    String? conceptionTimeline,
    String? tryingDuration,
    bool? tracksFertileDays,
    bool? knowsDischargeSigns,
    String? pregnancyHistory,
    String? prenatalVitamins,
  }) {
    return ConceptionProfile(
      id: id ?? this.id,
      emotionalState: emotionalState ?? this.emotionalState,
      conceptionTimeline: conceptionTimeline ?? this.conceptionTimeline,
      tryingDuration: tryingDuration ?? this.tryingDuration,
      tracksFertileDays: tracksFertileDays ?? this.tracksFertileDays,
      knowsDischargeSigns: knowsDischargeSigns ?? this.knowsDischargeSigns,
      pregnancyHistory: pregnancyHistory ?? this.pregnancyHistory,
      prenatalVitamins: prenatalVitamins ?? this.prenatalVitamins,
    );
  }
}

class PregnancyProfile {
  final int? id;
  final DateTime? dueDate;
  final String? pregnancyHistory;
  final List<String> symptoms;

  const PregnancyProfile({
    this.id,
    this.dueDate,
    this.pregnancyHistory,
    this.symptoms = const [],
  });

  PregnancyProfile copyWith({
    int? id,
    DateTime? dueDate,
    String? pregnancyHistory,
    List<String>? symptoms,
  }) {
    return PregnancyProfile(
      id: id ?? this.id,
      dueDate: dueDate ?? this.dueDate,
      pregnancyHistory: pregnancyHistory ?? this.pregnancyHistory,
      symptoms: symptoms ?? this.symptoms,
    );
  }
}

class LifestyleProfile {
  final int? id;
  final String? dietAssessment;
  final String? sleepGoals;
  final List<String> historicalSymptoms;
  final List<String> mentalHealthFlags;

  const LifestyleProfile({
    this.id,
    this.dietAssessment,
    this.sleepGoals,
    this.historicalSymptoms = const [],
    this.mentalHealthFlags = const [],
  });

  LifestyleProfile copyWith({
    int? id,
    String? dietAssessment,
    String? sleepGoals,
    List<String>? historicalSymptoms,
    List<String>? mentalHealthFlags,
  }) {
    return LifestyleProfile(
      id: id ?? this.id,
      dietAssessment: dietAssessment ?? this.dietAssessment,
      sleepGoals: sleepGoals ?? this.sleepGoals,
      historicalSymptoms: historicalSymptoms ?? this.historicalSymptoms,
      mentalHealthFlags: mentalHealthFlags ?? this.mentalHealthFlags,
    );
  }
}
