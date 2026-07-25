import 'dart:convert';
import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';
import '../domain/profile_entities.dart';

class ProfileDao {
  ProfileDao(this._db);

  final AppDatabase _db;

  // ── Conception Profile ───────────────────────────────────────────────────

  ConceptionProfile _conceptionFromRow(ConceptionProfileData row) =>
      ConceptionProfile(
        id: row.id,
        emotionalState: row.emotionalState,
        conceptionTimeline: row.conceptionTimeline,
        tryingDuration: row.tryingDuration,
        tracksFertileDays: row.tracksFertileDays,
        knowsDischargeSigns: row.knowsDischargeSigns,
        pregnancyHistory: row.pregnancyHistory,
        prenatalVitamins: row.prenatalVitamins,
      );

  ConceptionProfilesCompanion _conceptionToCompanion(ConceptionProfile p) =>
      ConceptionProfilesCompanion(
        id: p.id != null ? Value(p.id!) : const Value.absent(),
        emotionalState: Value(p.emotionalState),
        conceptionTimeline: Value(p.conceptionTimeline),
        tryingDuration: Value(p.tryingDuration),
        tracksFertileDays: Value(p.tracksFertileDays),
        knowsDischargeSigns: Value(p.knowsDischargeSigns),
        pregnancyHistory: Value(p.pregnancyHistory),
        prenatalVitamins: Value(p.prenatalVitamins),
      );

  Future<ConceptionProfile?> getConceptionProfile() async {
    final row = await (_db.select(_db.conceptionProfiles)..where((t) => t.id.equals(1)))
        .getSingleOrNull();
    return row != null ? _conceptionFromRow(row) : null;
  }

  Future<void> upsertConceptionProfile(ConceptionProfile profile) async {
    await _db.into(_db.conceptionProfiles).insertOnConflictUpdate(
      _conceptionToCompanion(profile.copyWith(id: 1)),
    );
  }

  // ── Pregnancy Profile ────────────────────────────────────────────────────

  PregnancyProfile _pregnancyFromRow(PregnancyProfileData row) => PregnancyProfile(
        id: row.id,
        dueDate: row.dueDate,
        pregnancyHistory: row.pregnancyHistory,
        symptoms: row.symptoms != null ? List<String>.from(jsonDecode(row.symptoms!)) : [],
      );

  PregnancyProfilesCompanion _pregnancyToCompanion(PregnancyProfile p) =>
      PregnancyProfilesCompanion(
        id: p.id != null ? Value(p.id!) : const Value.absent(),
        dueDate: Value(p.dueDate),
        pregnancyHistory: Value(p.pregnancyHistory),
        symptoms: Value(jsonEncode(p.symptoms)),
      );

  Future<PregnancyProfile?> getPregnancyProfile() async {
    final row = await (_db.select(_db.pregnancyProfiles)..where((t) => t.id.equals(1)))
        .getSingleOrNull();
    return row != null ? _pregnancyFromRow(row) : null;
  }

  Future<void> upsertPregnancyProfile(PregnancyProfile profile) async {
    await _db.into(_db.pregnancyProfiles).insertOnConflictUpdate(
      _pregnancyToCompanion(profile.copyWith(id: 1)),
    );
  }

  // ── Lifestyle Profile ────────────────────────────────────────────────────

  LifestyleProfile _lifestyleFromRow(LifestyleProfileData row) => LifestyleProfile(
        id: row.id,
        dietAssessment: row.dietAssessment,
        sleepGoals: row.sleepGoals,
        historicalSymptoms: row.historicalSymptoms != null ? List<String>.from(jsonDecode(row.historicalSymptoms!)) : [],
        mentalHealthFlags: row.mentalHealthFlags != null ? List<String>.from(jsonDecode(row.mentalHealthFlags!)) : [],
      );

  LifestyleProfilesCompanion _lifestyleToCompanion(LifestyleProfile p) =>
      LifestyleProfilesCompanion(
        id: p.id != null ? Value(p.id!) : const Value.absent(),
        dietAssessment: Value(p.dietAssessment),
        sleepGoals: Value(p.sleepGoals),
        historicalSymptoms: Value(jsonEncode(p.historicalSymptoms)),
        mentalHealthFlags: Value(jsonEncode(p.mentalHealthFlags)),
      );

  Future<LifestyleProfile?> getLifestyleProfile() async {
    final row = await (_db.select(_db.lifestyleProfiles)..where((t) => t.id.equals(1)))
        .getSingleOrNull();
    return row != null ? _lifestyleFromRow(row) : null;
  }

  Future<void> upsertLifestyleProfile(LifestyleProfile profile) async {
    await _db.into(_db.lifestyleProfiles).insertOnConflictUpdate(
      _lifestyleToCompanion(profile.copyWith(id: 1)),
    );
  }
}
