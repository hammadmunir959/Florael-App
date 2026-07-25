import 'dart:convert';
import 'package:drift/drift.dart';
// Alias the database import so the Drift-generated 'UserProfile' row class and
// our domain 'UserProfile' entity can coexist in the same file.
import '../../../core/database/app_database.dart' as db;
import '../domain/cycle_entities.dart';

/// DAO for the `user_profiles` table.
class UserProfileDao {
  UserProfileDao(this._db);

  final db.AppDatabase _db;

  /// Maps a Drift row [db.UserProfile] to our domain [UserProfile] entity.
  UserProfile _fromRow(db.UserProfile row) => UserProfile(
        name: row.name,
        dateOfBirth: row.dateOfBirth,
        manualCycleLength: row.averageCycleLengthManual,
        manualPeriodLength: row.averagePeriodLengthManual,
        hasPcos: row.hasPcos,
        hasEndometriosis: row.hasEndometriosis,
        hasThyroidCondition: row.hasThyroidCondition,
        isOnHormonalContraceptive: row.isOnHormonalContraceptive,
        activityLevel: row.activityLevel != null
            ? ActivityLevel.values.firstWhere(
                (e) => e.name == row.activityLevel,
                orElse: () => ActivityLevel.moderate)
            : ActivityLevel.moderate,
        trackingMode: TrackingMode.values.firstWhere(
            (e) => e.name == row.trackingMode,
            orElse: () => TrackingMode.justTracking),
        primaryGoals: _parseGoals(row.primaryGoals),
        lastPeriodDate: row.lastPeriodDate,
        lastPeriodDuration: row.lastPeriodDuration,
        lutealLength: row.lutealLength,
        onboardingCompleted: row.onboardingCompletedAt != null,
      );

  db.UserProfilesCompanion _toCompanion(UserProfile profile) =>
      db.UserProfilesCompanion(
        id: const Value(1), // Single-row table
        name: Value(profile.name),
        dateOfBirth: Value(profile.dateOfBirth),
        averageCycleLengthManual: Value(profile.manualCycleLength),
        averagePeriodLengthManual: Value(profile.manualPeriodLength),
        hasPcos: Value(profile.hasPcos),
        hasEndometriosis: Value(profile.hasEndometriosis),
        hasThyroidCondition: Value(profile.hasThyroidCondition),
        isOnHormonalContraceptive: Value(profile.isOnHormonalContraceptive),
        activityLevel: Value(profile.activityLevel.name),
        trackingMode: Value(profile.trackingMode.name),
        primaryGoals: Value(
          profile.primaryGoals.isEmpty
              ? null
              : jsonEncode(profile.primaryGoals),
        ),
        lastPeriodDate: Value(profile.lastPeriodDate),
        lastPeriodDuration: Value(profile.lastPeriodDuration),
        lutealLength: Value(profile.lutealLength),
        onboardingCompletedAt: profile.onboardingCompleted ? Value(DateTime.now()) : const Value.absent(),
        updatedAt: Value(DateTime.now()),
      );

  /// Reactive stream of the user profile.
  Stream<UserProfile> watchProfile() {
    return (_db.select(_db.userProfiles)..where((t) => t.id.equals(1)))
        .watchSingle()
        .map(_fromRow);
  }

  /// Get the user profile.
  Future<UserProfile> getProfile() async {
    final row = await (_db.select(_db.userProfiles)
          ..where((t) => t.id.equals(1)))
        .getSingle();
    return _fromRow(row);
  }

  /// Upsert the user profile.
  Future<void> updateProfile(UserProfile profile) async {
    await _db.into(_db.userProfiles).insertOnConflictUpdate(_toCompanion(profile));
  }

  // ── Private helpers ────────────────────────────────────────────────────────

  /// Parses a primaryGoals JSON string into a list of goal strings.
  /// Falls back to comma-split for rows written before the JSON migration.
  static List<String> _parseGoals(String? raw) {
    if (raw == null || raw.isEmpty) return const [];
    try {
      return List<String>.from(jsonDecode(raw));
    } catch (_) {
      // Graceful fallback for any pre-migration CSV-format rows
      return raw.split(',').where((s) => s.isNotEmpty).toList();
    }
  }
}
