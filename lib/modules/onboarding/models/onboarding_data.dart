import 'package:equatable/equatable.dart';

class OnboardingData extends Equatable {
  final String? name;
  final List<String> primaryGoals;
  final List<String> secondaryGoals;
  
  // Cycle Data
  final DateTime? lastPeriodStartDate;
  final int periodDurationDays;
  final String? periodEmotion;
  
  // Conception Data
  final String? emotionalState;
  final String? conceptionTimeline;
  final String? tryingDuration;
  final String? tracksFertileDays;
  final bool? knowsDischargeSigns;
  final String? pregnancyHistory;
  final String? hadPrePregnancyCheckup;
  final String? takesPrenatalVitamins;
  
  // Health Data
  final double? heightValue;
  final String? heightUnit;
  final double? weightValue;
  final String? weightUnit;
  final String? currentBirthControl;
  final List<String> reproductiveConditions;
  
  // Lifestyle Data
  final List<String> historicalCycleSymptoms;
  final String? dietImpact;
  final String? energyImpact;
  final String? skinImpact;
  final List<String> mentalHealthImpacts;
  final List<String> sleepGoals;
  
  // Sex Data
  final bool optedInToSexQuestions;
  final List<String> sexLifeGoals;

  const OnboardingData({
    this.name,
    this.primaryGoals = const [],
    this.secondaryGoals = const [],
    this.lastPeriodStartDate,
    this.periodDurationDays = 5,
    this.periodEmotion,
    this.emotionalState,
    this.conceptionTimeline,
    this.tryingDuration,
    this.tracksFertileDays,
    this.knowsDischargeSigns,
    this.pregnancyHistory,
    this.hadPrePregnancyCheckup,
    this.takesPrenatalVitamins,
    this.heightValue,
    this.heightUnit,
    this.weightValue,
    this.weightUnit,
    this.currentBirthControl,
    this.reproductiveConditions = const [],
    this.historicalCycleSymptoms = const [],
    this.dietImpact,
    this.energyImpact,
    this.skinImpact,
    this.mentalHealthImpacts = const [],
    this.sleepGoals = const [],
    this.optedInToSexQuestions = false,
    this.sexLifeGoals = const [],
  });

  OnboardingData copyWith({
    String? name,
    List<String>? primaryGoals,
    List<String>? secondaryGoals,
    DateTime? lastPeriodStartDate,
    int? periodDurationDays,
    String? periodEmotion,
    String? emotionalState,
    String? conceptionTimeline,
    String? tryingDuration,
    String? tracksFertileDays,
    bool? knowsDischargeSigns,
    String? pregnancyHistory,
    String? hadPrePregnancyCheckup,
    String? takesPrenatalVitamins,
    double? heightValue,
    String? heightUnit,
    double? weightValue,
    String? weightUnit,
    String? currentBirthControl,
    List<String>? reproductiveConditions,
    List<String>? historicalCycleSymptoms,
    String? dietImpact,
    String? energyImpact,
    String? skinImpact,
    List<String>? mentalHealthImpacts,
    List<String>? sleepGoals,
    bool? optedInToSexQuestions,
    List<String>? sexLifeGoals,
  }) {
    return OnboardingData(
      name: name ?? this.name,
      primaryGoals: primaryGoals ?? this.primaryGoals,
      secondaryGoals: secondaryGoals ?? this.secondaryGoals,
      lastPeriodStartDate: lastPeriodStartDate ?? this.lastPeriodStartDate,
      periodDurationDays: periodDurationDays ?? this.periodDurationDays,
      periodEmotion: periodEmotion ?? this.periodEmotion,
      emotionalState: emotionalState ?? this.emotionalState,
      conceptionTimeline: conceptionTimeline ?? this.conceptionTimeline,
      tryingDuration: tryingDuration ?? this.tryingDuration,
      tracksFertileDays: tracksFertileDays ?? this.tracksFertileDays,
      knowsDischargeSigns: knowsDischargeSigns ?? this.knowsDischargeSigns,
      pregnancyHistory: pregnancyHistory ?? this.pregnancyHistory,
      hadPrePregnancyCheckup: hadPrePregnancyCheckup ?? this.hadPrePregnancyCheckup,
      takesPrenatalVitamins: takesPrenatalVitamins ?? this.takesPrenatalVitamins,
      heightValue: heightValue ?? this.heightValue,
      heightUnit: heightUnit ?? this.heightUnit,
      weightValue: weightValue ?? this.weightValue,
      weightUnit: weightUnit ?? this.weightUnit,
      currentBirthControl: currentBirthControl ?? this.currentBirthControl,
      reproductiveConditions: reproductiveConditions ?? this.reproductiveConditions,
      historicalCycleSymptoms: historicalCycleSymptoms ?? this.historicalCycleSymptoms,
      dietImpact: dietImpact ?? this.dietImpact,
      energyImpact: energyImpact ?? this.energyImpact,
      skinImpact: skinImpact ?? this.skinImpact,
      mentalHealthImpacts: mentalHealthImpacts ?? this.mentalHealthImpacts,
      sleepGoals: sleepGoals ?? this.sleepGoals,
      optedInToSexQuestions: optedInToSexQuestions ?? this.optedInToSexQuestions,
      sexLifeGoals: sexLifeGoals ?? this.sexLifeGoals,
    );
  }

  @override
  List<Object?> get props => [
        name,
        primaryGoals,
        secondaryGoals,
        lastPeriodStartDate,
        periodDurationDays,
        periodEmotion,
        emotionalState,
        conceptionTimeline,
        tryingDuration,
        tracksFertileDays,
        knowsDischargeSigns,
        pregnancyHistory,
        hadPrePregnancyCheckup,
        takesPrenatalVitamins,
        heightValue,
        heightUnit,
        weightValue,
        weightUnit,
        currentBirthControl,
        reproductiveConditions,
        historicalCycleSymptoms,
        dietImpact,
        energyImpact,
        skinImpact,
        mentalHealthImpacts,
        sleepGoals,
        optedInToSexQuestions,
        sexLifeGoals,
      ];
}
