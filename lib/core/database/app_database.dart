import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'app_database.g.dart';

// ─────────────────────────────────────────────────────────────────────────────
// TABLE DEFINITIONS
// Each table maps to exactly one module. Cross-module relations use date
// correlation at the app layer — not foreign keys — to keep modules decoupled.
// Exception: Bookmarks → Articles (same module) and PeriodLogs → Cycles.
// ─────────────────────────────────────────────────────────────────────────────

/// Module: Cycle Core — one row per logged period.
class Cycles extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime().nullable()();
  /// 'manual' | 'predicted' | 'bootstrap'
  TextColumn get source => text().withDefault(const Constant('manual'))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().nullable()();
}

/// Module: Cycle Core — one row per day within a logged period.
/// Linked to a cycle via [cycleId] with ON DELETE CASCADE.
/// Authoritative per-day flow record for PDF reports and per-cycle analytics.
@DataClassName('PeriodDayLogData')
class PeriodDayLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get cycleId =>
      integer().references(Cycles, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get logDate => dateTime()();
  /// 'spotting' | 'light' | 'medium' | 'heavy'
  TextColumn get flowLevel => text().nullable()();
  /// 0–10 pain scale (optional, legacy field)
  IntColumn get painLevel => integer().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {cycleId, logDate}, // one record per cycle per day
      ];
}

/// Module: Symptom & Mood — one row per calendar day.
@DataClassName('DailyLogData')
class DailyLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime()();

  // Core fields
  /// 'light' | 'medium' | 'heavy' | 'spotting'
  TextColumn get flowLevel => text().nullable()();
  /// JSON array e.g. '["cramps","headache"]'
  TextColumn get symptoms => text().nullable()();
  /// 1 (very low) to 5 (great)
  IntColumn get moodScore => integer().nullable()();
  /// 'low' | 'medium' | 'high'
  TextColumn get energy => text().nullable()();
  RealColumn get sleepHours => real().nullable()();
  IntColumn get waterGlasses => integer().withDefault(const Constant(0))();
  RealColumn get bbt => real().nullable()(); // Basal Body Temperature °C
  TextColumn get note => text().nullable()();

  // Extended tracking fields (added in migration 9)
  IntColumn get waterTargetGlasses =>
      integer().withDefault(const Constant(8))();
  /// JSON array
  TextColumn get sexActivity => text().nullable()();
  /// JSON array
  TextColumn get dischargeType => text().nullable()();
  /// JSON array
  TextColumn get digestionSymptoms => text().nullable()();
  TextColumn get ovulationTest => text().nullable()();
  TextColumn get pregnancyTest => text().nullable()();
  /// JSON array
  TextColumn get pillsTaken => text().nullable()();
  RealColumn get weightKg => real().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {date}, // one log per calendar day
      ];
}

/// Module: Symptom & Mood — user-created symptom tags.
class CustomSymptomTags extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().unique()();
}

/// Module: Reminders — one row per reminder rule.
class Reminders extends Table {
  IntColumn get id => integer().autoIncrement()();
  /// 'period' | 'ovulation' | 'pill' | 'log_nudge' | 'self_care'
  TextColumn get type => text()();
  TextColumn get fireTime => text().nullable()(); // HH:mm
  IntColumn get offsetDays => integer().withDefault(const Constant(0))();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
  /// 'gentle' | 'motivational' | 'clinical'
  TextColumn get toneStyle => text().nullable()();
}

/// Module: Education Hub — bundled articles.
class Articles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  /// 'cycle_basics' | 'pcos' | 'endometriosis' | 'contraception' | 'myths'
  TextColumn get category => text().nullable()();
  TextColumn get content => text().nullable()();
  TextColumn get tags => text().nullable()(); // comma-separated
  IntColumn get readingTimeMinutes =>
      integer().withDefault(const Constant(3))();
}

/// Module: Education Hub — user-saved article bookmarks.
class Bookmarks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get articleId => integer().references(Articles, #id)();
  DateTimeColumn get savedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

/// Module: Settings & Privacy — single-row config (id always = 1).
class Settings extends Table {
  IntColumn get id => integer()();
  TextColumn get pinHash => text().nullable()(); // salted hash only — never plaintext
  BoolColumn get biometricEnabled =>
      boolean().withDefault(const Constant(false))();
  /// 'light' | 'dark' | 'system'
  TextColumn get theme => text().withDefault(const Constant('system'))();
  IntColumn get lockTimeoutMinutes =>
      integer().withDefault(const Constant(5))();

  // Preference fields
  /// 'just_tracking' | 'trying_to_conceive' | 'avoid_pregnancy'
  TextColumn get trackingMode =>
      text().withDefault(const Constant('just_tracking'))();
  /// 'kg' | 'lbs'
  TextColumn get unitWeight => text().withDefault(const Constant('kg'))();
  /// 'celsius' | 'fahrenheit'
  TextColumn get unitTemperature =>
      text().withDefault(const Constant('celsius'))();
  /// 'cm' | 'ft'
  TextColumn get unitHeight => text().withDefault(const Constant('cm'))();
  /// 'glasses' | 'ml' | 'oz'
  TextColumn get waterUnit =>
      text().withDefault(const Constant('glasses'))();
  BoolColumn get hideInRecents =>
      boolean().withDefault(const Constant(false))();
  IntColumn get firstDayOfWeek =>
      integer().withDefault(const Constant(1))();
  DateTimeColumn get lastActivityDate => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Module: Cycle Core — user profile and onboarding data (id always = 1).
class UserProfiles extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text().nullable()();
  DateTimeColumn get dateOfBirth => dateTime().nullable()();
  IntColumn get averageCycleLengthManual => integer().nullable()();
  IntColumn get averagePeriodLengthManual => integer().nullable()();
  BoolColumn get hasPcos => boolean().withDefault(const Constant(false))();
  BoolColumn get hasEndometriosis =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get hasThyroidCondition =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get isOnHormonalContraceptive =>
      boolean().withDefault(const Constant(false))();
  /// 'sedentary' | 'light' | 'moderate' | 'active'
  TextColumn get activityLevel => text().nullable()();
  /// 'just_tracking' | 'trying_to_conceive' | 'avoid_pregnancy'
  TextColumn get trackingMode =>
      text().withDefault(const Constant('just_tracking'))();
  /// JSON array of selected goal strings
  TextColumn get primaryGoals => text().nullable()();
  DateTimeColumn get onboardingCompletedAt => dateTime().nullable()();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  DateTimeColumn get lastPeriodDate => dateTime().nullable()();
  IntColumn get lastPeriodDuration => integer().nullable()();
  IntColumn get lutealLength =>
      integer().withDefault(const Constant(14))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Module: Cycle Core — conception specifics (id always = 1).
@DataClassName('ConceptionProfileData')
class ConceptionProfiles extends Table {
  IntColumn get id => integer()();
  TextColumn get emotionalState => text().nullable()();
  TextColumn get conceptionTimeline => text().nullable()();
  TextColumn get tryingDuration => text().nullable()();
  BoolColumn get tracksFertileDays => boolean().nullable()();
  BoolColumn get knowsDischargeSigns => boolean().nullable()();
  TextColumn get pregnancyHistory => text().nullable()();
  TextColumn get prenatalVitamins => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Module: Cycle Core — pregnancy specifics (id always = 1).
@DataClassName('PregnancyProfileData')
class PregnancyProfiles extends Table {
  IntColumn get id => integer()();
  DateTimeColumn get dueDate => dateTime().nullable()();
  TextColumn get pregnancyHistory => text().nullable()();
  TextColumn get symptoms => text().nullable()(); // JSON array

  @override
  Set<Column> get primaryKey => {id};
}

/// Module: Cycle Core — lifestyle specifics (id always = 1).
@DataClassName('LifestyleProfileData')
class LifestyleProfiles extends Table {
  IntColumn get id => integer()();
  TextColumn get dietAssessment => text().nullable()();
  TextColumn get sleepGoals => text().nullable()();
  TextColumn get historicalSymptoms => text().nullable()(); // JSON array
  TextColumn get mentalHealthFlags => text().nullable()(); // JSON array

  @override
  Set<Column> get primaryKey => {id};
}

// ─────────────────────────────────────────────────────────────────────────────
// CACHE & FEED TABLES
// These are computed/derived data — not user-entered. They are treated as
// singletons or time-windowed to prevent unbounded growth.
// ─────────────────────────────────────────────────────────────────────────────

/// Module: Cycle Core — latest prediction snapshot (singleton, id always = 1).
/// Always upserted — never appended. Prevents unbounded cache growth.
@DataClassName('PredictionCacheData')
class PredictionCache extends Table {
  IntColumn get id => integer()();
  DateTimeColumn get generatedAt => dateTime()();
  RealColumn get averageCycleLength =>
      real().withDefault(const Constant(28.0))();
  RealColumn get averagePeriodLength =>
      real().withDefault(const Constant(5.0))();
  RealColumn get stdDev => real().withDefault(const Constant(0.0))();
  BoolColumn get irregularFlag =>
      boolean().withDefault(const Constant(false))();
  /// 'bootstrap' | 'low' | 'moderate' | 'stable'
  TextColumn get confidenceLevel =>
      text().withDefault(const Constant('bootstrap'))();
  BoolColumn get isBootstrap =>
      boolean().withDefault(const Constant(true))();
  /// JSON array of future cycle objects
  TextColumn get futureCyclesJson => text()();
  DateTimeColumn get fertileWindowStart => dateTime().nullable()();
  DateTimeColumn get fertileWindowEnd => dateTime().nullable()();
  DateTimeColumn get ovulationDate => dateTime().nullable()();
  DateTimeColumn get nextPeriodStart => dateTime().nullable()();
  DateTimeColumn get nextPeriodEnd => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Module: Symptom & Mood — daily check-in state, keyed by date.
@DataClassName('DailyCheckinStateData')
class DailyCheckinState extends Table {
  DateTimeColumn get logDate => dateTime()();
  DateTimeColumn get startedAt => dateTime().nullable()();
  DateTimeColumn get completedAt => dateTime().nullable()();
  BoolColumn get skipped => boolean().withDefault(const Constant(false))();
  BoolColumn get promptShown =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {logDate};
}

/// Module: Insights & Reports — static intelligence card definitions.
@DataClassName('IntelligenceCardData')
class IntelligenceCards extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get cardKey => text().unique()();
  TextColumn get title => text()();
  TextColumn get subtitle => text().nullable()();
  TextColumn get bodyText => text().nullable()();
  TextColumn get cardType => text()();
  /// JSON array of tracking mode strings
  TextColumn get trackingModes => text()();
  /// JSON array of phase strings — nullable means "all phases"
  TextColumn get phases => text().nullable()();
  /// JSON array of required feature flag strings
  TextColumn get requiresFlags => text().nullable()();
  /// JSON array of excluded feature flag strings
  TextColumn get excludesFlags => text().nullable()();
  IntColumn get minCyclesLogged =>
      integer().withDefault(const Constant(0))();
  IntColumn get priority => integer().withDefault(const Constant(50))();
  TextColumn get imageAsset => text().nullable()();
  TextColumn get actionRoute => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}

/// Module: Insights & Reports — daily dashboard card feed.
/// Old rows (> 14 days) are pruned on each migration and at app startup.
@DataClassName('DashboardCardFeedData')
class DashboardCardFeed extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get feedDate => dateTime()();
  TextColumn get cardKey =>
      text().references(IntelligenceCards, #cardKey)();
  IntColumn get displayRank => integer()();
  TextColumn get section => text()();
  BoolColumn get dismissed =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get tapped => boolean().withDefault(const Constant(false))();
  DateTimeColumn get generatedAt =>
      dateTime().withDefault(currentDateAndTime)();

  @override
  List<Set<Column>> get uniqueKeys => [{feedDate, cardKey}];
}

/// Module: Insights & Reports — latest computed insights (singleton, id = 1).
/// Always upserted — never appended. Prevents unbounded cache growth.
@DataClassName('InsightsCacheData')
class InsightsCache extends Table {
  IntColumn get id => integer()();
  DateTimeColumn get computedAt => dateTime()();
  IntColumn get cyclesAnalyzed =>
      integer().withDefault(const Constant(0))();
  RealColumn get avgCycleLength => real().nullable()();
  RealColumn get avgPeriodLength => real().nullable()();
  TextColumn get cycleLengthTrend => text().nullable()();
  TextColumn get periodLengthTrend => text().nullable()();
  TextColumn get topSymptomsJson => text().nullable()();
  TextColumn get symptomPhaseMapJson => text().nullable()();
  TextColumn get moodDistributionJson => text().nullable()();
  TextColumn get moodPhaseMapJson => text().nullable()();
  BoolColumn get pmsPatternDetected =>
      boolean().withDefault(const Constant(false))();
  TextColumn get pmsPatternText => text().nullable()();
  IntColumn get irregularCyclesCount =>
      integer().withDefault(const Constant(0))();
  DateTimeColumn get validUntil => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Module: Reminders — OS-scheduled notification records.
@DataClassName('ScheduledNotificationData')
class ScheduledNotifications extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get osNotificationId => integer().unique()();
  IntColumn get reminderId =>
      integer().references(Reminders, #id)();
  DateTimeColumn get firesAt => dateTime()();
  TextColumn get payloadJson => text().nullable()();
  BoolColumn get delivered =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get cancelled =>
      boolean().withDefault(const Constant(false))();
}

// ─────────────────────────────────────────────────────────────────────────────
// DATABASE CLASS
// ─────────────────────────────────────────────────────────────────────────────

@DriftDatabase(tables: [
  Cycles,
  PeriodDayLogs,
  DailyLogs,
  CustomSymptomTags,
  Reminders,
  Articles,
  Bookmarks,
  Settings,
  UserProfiles,
  PredictionCache,
  DailyCheckinState,
  IntelligenceCards,
  DashboardCardFeed,
  InsightsCache,
  ScheduledNotifications,
  ConceptionProfiles,
  PregnancyProfiles,
  LifestyleProfiles,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// In-memory constructor for unit tests.
  AppDatabase.forTesting(super.connection);

  @override
  int get schemaVersion => 15;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
          await _seedSingletonRows();
        },
        onUpgrade: (Migrator m, int from, int to) async {
          if (from < 2) {
            await m.addColumn(settings, settings.trackingMode);
          }
          if (from < 3) {
            await m.createTable(userProfiles);
            // ignore: experimental_member_use
            await m.alterTable(TableMigration(cycles));
            await _insertUserProfileIfMissing();
          }
          if (from < 4) {
            await m.addColumn(userProfiles, userProfiles.name);
          }
          if (from < 5) {
            await m.addColumn(userProfiles, userProfiles.lastPeriodDate);
            await m.addColumn(userProfiles, userProfiles.lastPeriodDuration);
          }
          if (from < 6) {
            await m.addColumn(dailyLogs, dailyLogs.waterGlasses);
            await m.addColumn(dailyLogs, dailyLogs.bbt);
          }
          if (from < 7) {
            await m.addColumn(userProfiles, userProfiles.lutealLength);
          }
          if (from < 8) {
            await m.createTable(customSymptomTags);
          }
          if (from < 9) {
            await m.createTable(predictionCache);
            await m.createTable(dailyCheckinState);
            await m.createTable(intelligenceCards);
            await m.createTable(dashboardCardFeed);
            await m.createTable(insightsCache);
            await m.createTable(scheduledNotifications);

            await m.addColumn(dailyLogs, dailyLogs.waterTargetGlasses);
            await m.addColumn(dailyLogs, dailyLogs.sexActivity);
            await m.addColumn(dailyLogs, dailyLogs.dischargeType);
            await m.addColumn(dailyLogs, dailyLogs.digestionSymptoms);
            await m.addColumn(dailyLogs, dailyLogs.ovulationTest);
            await m.addColumn(dailyLogs, dailyLogs.pregnancyTest);
            await m.addColumn(dailyLogs, dailyLogs.pillsTaken);
            await m.addColumn(dailyLogs, dailyLogs.weightKg);

            await m.addColumn(settings, settings.unitWeight);
            await m.addColumn(settings, settings.unitTemperature);
            await m.addColumn(settings, settings.unitHeight);
            await m.addColumn(settings, settings.waterUnit);
            await m.addColumn(settings, settings.hideInRecents);
            await m.addColumn(settings, settings.firstDayOfWeek);
          }
          if (from < 10) {
            await m.addColumn(userProfiles, userProfiles.primaryGoals);
          }
          if (from < 11) {
            // Add createdAt to user_profiles
            await m.addColumn(userProfiles, userProfiles.createdAt);

            // Rebuild insights_cache to use fixed id=1 (singleton, no autoincrement)
            // ignore: experimental_member_use
            await m.alterTable(TableMigration(insightsCache));

            // Drop the redundant tracking_mode_setting table (trackingMode
            // lives in user_profiles — that is the single source of truth)
            await customStatement('DROP TABLE IF EXISTS tracking_mode_setting');

            // Clean up orphaned prediction_cache rows — keep only the latest
            await customStatement('''
              DELETE FROM prediction_cache
              WHERE id NOT IN (
                SELECT id FROM prediction_cache
                ORDER BY generated_at DESC
                LIMIT 1
              )
            ''');

            // Purge stale dashboard feed rows older than 14 days
            await customStatement('''
              DELETE FROM dashboard_card_feed
              WHERE feed_date < datetime('now', '-14 days')
            ''');

            // NOTE: The period_logs index was removed from here because
            // the period_day_logs table did not exist in schema v11.
            // It is created correctly in migration 12 below.
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_dashboard_card_feed_date'
              ' ON dashboard_card_feed(feed_date)',
            );
          }
          if (from < 12) {
            // Re-create the period_day_logs table to ensure it exists
            await m.createTable(periodDayLogs);
            
            // Re-run the index creations now that the table is guaranteed to exist
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_period_logs_cycle '
              'ON period_day_logs (cycle_id);'
            );
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_period_logs_date '
              'ON period_day_logs (log_date);'
            );
          }
          if (from < 13) {
            // M-2: Migrate DailyLog mood (TEXT) to moodScore (INTEGER).
            // The old table has a `mood` TEXT column; the new schema replaces
            // it with `mood_score` INTEGER. Without a columnTransformer, Drift
            // generates SELECT mood_score FROM daily_logs which fails because
            // the column doesn't exist yet. Map it to NULL explicitly so
            // existing rows get a null score and the old mood column is dropped.
            // ignore: experimental_member_use
            await m.alterTable(
              TableMigration(
                dailyLogs,
                columnTransformer: {
                  dailyLogs.moodScore: const CustomExpression<int>('NULL'),
                },
              ),
            );
          }
          if (from < 14) {
            // S-1: Add new sub-profiles for onboarding branching
            await m.createTable(conceptionProfiles);
            await m.createTable(pregnancyProfiles);
            await m.createTable(lifestyleProfiles);
            await _seedProfileExtensionsIfMissing();
          }
          if (from < 15) {
            // S-3: Add lastActivityDate to settings for no-nag policy
            await m.addColumn(settings, settings.lastActivityDate);
          }
        },
      );

  // ── Private helpers ────────────────────────────────────────────────────────

  Future<void> _seedSingletonRows() async {
    await into(settings).insert(
      SettingsCompanion.insert(id: const Value(1)),
      mode: InsertMode.insertOrIgnore,
    );
    await _insertUserProfileIfMissing();
    await _seedProfileExtensionsIfMissing();
  }

  Future<void> _insertUserProfileIfMissing() async {
    await into(userProfiles).insert(
      UserProfilesCompanion.insert(id: const Value(1)),
      mode: InsertMode.insertOrIgnore,
    );
  }

  Future<void> _seedProfileExtensionsIfMissing() async {
    await into(conceptionProfiles).insert(
      ConceptionProfilesCompanion.insert(id: const Value(1)),
      mode: InsertMode.insertOrIgnore,
    );
    await into(pregnancyProfiles).insert(
      PregnancyProfilesCompanion.insert(id: const Value(1)),
      mode: InsertMode.insertOrIgnore,
    );
    await into(lifestyleProfiles).insert(
      LifestyleProfilesCompanion.insert(id: const Value(1)),
      mode: InsertMode.insertOrIgnore,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// CONNECTION
// ─────────────────────────────────────────────────────────────────────────────

/// Opens the SQLite connection on the device's documents directory.
/// FK enforcement is enabled at the connection level — SQLite requires this
/// pragma for ON DELETE CASCADE and .references() constraints to take effect.
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'florael.db'));
    return NativeDatabase.createInBackground(
      file,
      setup: (rawDb) => rawDb.execute('PRAGMA foreign_keys = ON'),
    );
  });
}
