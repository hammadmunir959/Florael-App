import 'package:equatable/equatable.dart';

// ─────────────────────────────────────────────────────────────────────────────
// ENTITIES — Settings domain layer
// Sourced from PRD §11 (ST-01, ST-02) and workflow §7.1, §7.4
// ─────────────────────────────────────────────────────────────────────────────

/// Represents user configuration and privacy settings.
class AppSettings extends Equatable {
  const AppSettings({
    this.pinHash,
    this.biometricEnabled = false,
    this.theme = 'system',
    this.lockTimeoutMinutes = 5,
    this.trackingMode = 'tracking',
    this.unitWeight = 'kg',
    this.unitTemperature = 'celsius',
    this.unitHeight = 'cm',
    this.waterUnit = 'glasses',
    this.hideInRecents = false,
    this.firstDayOfWeek = 1,
    this.lastActivityDate,
  });

  /// The user's PIN stored as a salted hash (null if no PIN set)
  final String? pinHash;
  
  /// Whether Face ID / Fingerprint is enabled
  final bool biometricEnabled;
  
  /// 'light' | 'dark' | 'system'
  final String theme;
  
  /// Inactivity timeout before app lock triggers
  final int lockTimeoutMinutes;

  /// 'tracking' | 'ttc' | 'avoid_pregnancy'
  final String trackingMode;

  final String unitWeight;
  final String unitTemperature;
  final String unitHeight;
  final String waterUnit;
  final bool hideInRecents;
  final int firstDayOfWeek;
  final DateTime? lastActivityDate;

  AppSettings copyWith({
    String? pinHash,
    bool clearPin = false,
    bool? biometricEnabled,
    String? theme,
    int? lockTimeoutMinutes,
    String? trackingMode,
    String? unitWeight,
    String? unitTemperature,
    String? unitHeight,
    String? waterUnit,
    bool? hideInRecents,
    int? firstDayOfWeek,
    DateTime? lastActivityDate,
  }) {
    return AppSettings(
      pinHash: clearPin ? null : (pinHash ?? this.pinHash),
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      theme: theme ?? this.theme,
      lockTimeoutMinutes: lockTimeoutMinutes ?? this.lockTimeoutMinutes,
      trackingMode: trackingMode ?? this.trackingMode,
      unitWeight: unitWeight ?? this.unitWeight,
      unitTemperature: unitTemperature ?? this.unitTemperature,
      unitHeight: unitHeight ?? this.unitHeight,
      waterUnit: waterUnit ?? this.waterUnit,
      hideInRecents: hideInRecents ?? this.hideInRecents,
      firstDayOfWeek: firstDayOfWeek ?? this.firstDayOfWeek,
      lastActivityDate: lastActivityDate ?? this.lastActivityDate,
    );
  }

  @override
  List<Object?> get props => [
        pinHash,
        biometricEnabled,
        theme,
        lockTimeoutMinutes,
        trackingMode,
        unitWeight,
        unitTemperature,
        unitHeight,
        waterUnit,
        hideInRecents,
        firstDayOfWeek,
        lastActivityDate,
      ];
}
