import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../cycle_core/cycle_core.dart';

/// Reactive stream that outputs a list of generated HealthAlerts based on the user's latest data.
final healthAlertsProvider = FutureProvider<List<HealthAlert>>((ref) async {
  final report = await ref.watch(intelligenceReportProvider.future);
  return report.healthAlerts;
});

