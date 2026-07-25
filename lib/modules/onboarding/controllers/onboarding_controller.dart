import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/onboarding_data.dart';

class OnboardingController extends Notifier<OnboardingData> {
  @override
  OnboardingData build() {
    return const OnboardingData();
  }

  void updatePrimaryGoals(List<String> goals) {
    state = state.copyWith(primaryGoals: goals);
  }

  void updateSecondaryGoals(List<String> goals) {
    state = state.copyWith(secondaryGoals: goals);
  }
  
  // Future methods for other schema updates will go here
  // e.g., updateCycleData(DateTime? startDate, int duration)
  
  void updateData(OnboardingData newData) {
    state = newData;
  }
}

final onboardingControllerProvider = NotifierProvider<OnboardingController, OnboardingData>(() {
  return OnboardingController();
});
