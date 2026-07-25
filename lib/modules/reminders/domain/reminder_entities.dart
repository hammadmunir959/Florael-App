import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────────────────────────
// ENTITIES — Reminders domain layer
// Sourced from PRD §9 (RM-01 through RM-09) and workflow §5
// ─────────────────────────────────────────────────────────────────────────────

/// Represents a notification rule (e.g., "Remind me 2 days before my period").
class ReminderRule extends Equatable {
  const ReminderRule({
    this.id,
    required this.type,
    this.fireTime,
    this.offsetDays = 0,
    this.enabled = true,
    this.toneStyle,
  });

  final int? id;
  
  /// 'period' | 'ovulation' | 'pill' | 'log_nudge' | 'self_care'
  final String type;
  
  /// Time of day to fire the reminder (e.g., 09:00 AM)
  final TimeOfDay? fireTime;
  
  /// Days before (negative) or after (positive) the target event.
  /// For example, `offsetDays: 2` for a period reminder means 2 days BEFORE period.
  /// (Storing as positive int to mean "days ahead", we subtract this from predicted date).
  final int offsetDays;
  
  final bool enabled;
  
  /// 'gentle' | 'motivational' | 'clinical' (deferred to Phase 7)
  final String? toneStyle;

  ReminderRule copyWith({
    int? id,
    String? type,
    TimeOfDay? fireTime,
    int? offsetDays,
    bool? enabled,
    String? toneStyle,
  }) {
    return ReminderRule(
      id: id ?? this.id,
      type: type ?? this.type,
      fireTime: fireTime ?? this.fireTime,
      offsetDays: offsetDays ?? this.offsetDays,
      enabled: enabled ?? this.enabled,
      toneStyle: toneStyle ?? this.toneStyle,
    );
  }

  @override
  List<Object?> get props => [
        id,
        type,
        fireTime,
        offsetDays,
        enabled,
        toneStyle,
      ];
}

class ScheduledNotificationEntity extends Equatable {
  const ScheduledNotificationEntity({
    this.id,
    required this.osNotificationId,
    required this.reminderId,
    required this.firesAt,
    this.payloadJson,
    this.delivered = false,
    this.cancelled = false,
  });

  final int? id;
  final int osNotificationId;
  final int reminderId;
  final DateTime firesAt;
  final String? payloadJson;
  final bool delivered;
  final bool cancelled;

  @override
  List<Object?> get props => [
        id,
        osNotificationId,
        reminderId,
        firesAt,
        payloadJson,
        delivered,
        cancelled,
      ];
}
