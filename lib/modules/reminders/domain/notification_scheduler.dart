import 'dart:async';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter/material.dart';
import 'package:florael/app/app.dart';
import 'package:florael/app/presentation/screens/daily_checkin_screen.dart';
import '../../cycle_core/cycle_core.dart';

import '../../settings/data/settings_repository.dart';
import '../data/reminder_repository.dart';
import 'background_task_handler.dart';

/// Schedules local notifications for reminders (workflow §5.1, TR-O02).
/// Reacts to changes in cycle predictions to dynamically reschedule alarms.
class NotificationScheduler {
  NotificationScheduler({
    required this.repository,
    required this.settingsRepository,
  }) {
    _initNotifications();
  }

  final ReminderRepository repository;
  final SettingsRepository settingsRepository;
  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();

  StreamSubscription<PredictionSnapshot?>? _subscription;
  Timer? _debounceTimer;

  static const int _periodChannelId = 1001;

  Future<void> _initNotifications() async {
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const darwinInit = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    const initSettings = InitializationSettings(
      android: androidInit,
      iOS: darwinInit,
    );
    await _plugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        if (appNavigatorKey.currentState != null) {
          appNavigatorKey.currentState!.push(
            MaterialPageRoute(
              builder: (_) => DailyCheckInScreen(date: DateTime.now()),
            ),
          );
        }
      },
    );
  }

  void onPredictionUpdated(PredictionSnapshot snapshot) {
    // Debounce to prevent spamming OS APIs during rapid data entry (workflow §5.1)
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      rescheduleAll(snapshot);
    });
  }

  /// Called automatically by the stream, or manually when a rule is toggled/edited.
  Future<void> rescheduleAll(PredictionSnapshot snapshot) async {
    final rules = await repository.getAllRules();
    final settings = await settingsRepository.getSettings();
    
    // Clear all existing OS notifications
    await _plugin.cancelAll();

    // No-nag policy: If inactive for > 3 days, suppress low-priority alerts
    final lastActive = settings.lastActivityDate;
    final isInactive = lastActive != null && DateTime.now().difference(lastActive).inDays > 3;

    final lowPriorityTypes = {'log_nudge', 'self_care', 'breast_exam'};

    if (snapshot.predictedPeriodDates.isEmpty) return;
    
    final nextPeriodDate = snapshot.predictedPeriodDates.first;
    final nextOvulationDate = snapshot.futureCycles.isNotEmpty 
        ? snapshot.futureCycles.first.ovulationDate 
        : null;

    int channelOffset = 1000;

    for (final rule in rules) {
      if (!rule.enabled || rule.fireTime == null) continue;
      
      // No-nag logic
      if (isInactive && lowPriorityTypes.contains(rule.type)) {
        continue;
      }

      DateTime? baseDate;

      // Map 9 types to their anchor dates
      switch (rule.type) {
        case 'period_upcoming':
        case 'period_late':
        case 'pms_warning':
          baseDate = nextPeriodDate;
          break;
        case 'ovulation_upcoming':
        case 'fertile_window':
          baseDate = nextOvulationDate;
          break;
        case 'pill_reminder':
        case 'log_nudge':
        case 'self_care':
        case 'breast_exam':
          // These are often daily or recurring without a dynamic anchor, but for this implementation
          // we schedule them relative to today if they are daily.
          // For simplicity in MVP, we anchor daily rules to 'today' and reschedule them daily.
          baseDate = DateTime.now();
          break;
        default:
          baseDate = nextPeriodDate;
      }

      if (baseDate == null) continue;

      // Calculate the exact date & time to fire
      var scheduleDate = baseDate.subtract(Duration(days: rule.offsetDays));
      scheduleDate = DateTime(
        scheduleDate.year,
        scheduleDate.month,
        scheduleDate.day,
        rule.fireTime!.hour,
        rule.fireTime!.minute,
      );

      // If a daily reminder is in the past for today, schedule for tomorrow
      if (['pill_reminder', 'log_nudge', 'self_care'].contains(rule.type) && scheduleDate.isBefore(DateTime.now())) {
        scheduleDate = scheduleDate.add(const Duration(days: 1));
      } else if (scheduleDate.isBefore(DateTime.now())) {
        continue; // Skip past dynamic reminders
      }

      channelOffset++;

      await _plugin.zonedSchedule(
        channelOffset,
        _getNotificationTitle(rule.type),
        _getNotificationBody(rule.type, rule.offsetDays),
        tz.TZDateTime.from(scheduleDate, tz.local),
        NotificationDetails(
          android: AndroidNotificationDetails(
            'channel_${rule.type}',
            '${rule.type} Reminders',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: const DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );

      // Schedule the 4-hour background fallback check
      BackgroundTaskHandler.scheduleFallbackCheck(scheduleDate);
    }
  }

  String _getNotificationTitle(String type) {
    switch (type) {
      case 'period_upcoming': return 'Period approaching';
      case 'period_late': return 'Period late?';
      case 'ovulation_upcoming': return 'Ovulation approaching';
      case 'fertile_window': return 'Fertile window';
      case 'pill_reminder': return 'Pill Reminder';
      case 'log_nudge': return 'Daily Check-in';
      case 'self_care': return 'Self-care moment';
      case 'pms_warning': return 'PMS Phase';
      case 'breast_exam': return 'Breast Exam';
      default: return 'Florael Reminder';
    }
  }

  String _getNotificationBody(String type, int offsetDays) {
    switch (type) {
      case 'period_upcoming': return 'Your period is predicted to start in $offsetDays days.';
      case 'period_late': return 'Your period seems late. Consider logging any changes.';
      case 'ovulation_upcoming': return 'Ovulation is predicted in $offsetDays days.';
      case 'fertile_window': return 'You are entering your fertile window.';
      case 'pill_reminder': return 'It is time to take your pill.';
      case 'log_nudge': return 'Don\'t forget to log your symptoms today.';
      case 'self_care': return 'Take a moment for yourself today.';
      case 'pms_warning': return 'You may start experiencing PMS symptoms.';
      case 'breast_exam': return 'Monthly reminder to do a breast self-exam.';
      default: return 'You have a reminder from Florael.';
    }
  }

  Future<bool> requestPermissions() async {
    final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin != null) {
      final result = await androidPlugin.requestExactAlarmsPermission();
      final result2 = await androidPlugin.requestNotificationsPermission();
      return (result ?? false) && (result2 ?? false);
    }

    final iosPlugin = _plugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    if (iosPlugin != null) {
      final result = await iosPlugin.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
      return result ?? false;
    }
    return false;
  }

  void dispose() {
    _subscription?.cancel();
    _debounceTimer?.cancel();
  }
}
