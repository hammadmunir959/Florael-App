import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/app.dart';

import 'package:timezone/data/latest_all.dart' as tz;
import 'modules/reminders/domain/background_task_handler.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await BackgroundTaskHandler.initialize();
  tz.initializeTimeZones();
  runApp(
    const ProviderScope(
      child: FloraelApp(),
    ),
  );
}
