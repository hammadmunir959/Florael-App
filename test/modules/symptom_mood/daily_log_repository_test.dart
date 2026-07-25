import 'package:flutter_test/flutter_test.dart';
import 'package:drift/native.dart';
import 'package:florael/core/database/app_database.dart';
import 'package:florael/modules/symptom_mood/data/daily_log_dao.dart';
import 'package:florael/modules/symptom_mood/data/daily_log_repository.dart';
import 'package:florael/modules/symptom_mood/domain/symptom_mood_entities.dart';

void main() {
  late AppDatabase db;
  late DailyLogDao dao;
  late DailyLogRepository repository;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    dao = DailyLogDao(db);
    repository = DailyLogRepository(dao);
  });

  tearDown(() async {
    await db.close();
  });

  group('DailyLogRepository — upsert behavior', () {
    test('saveLog inserts a new log', () async {
      final date = DateTime(2026, 7, 4);
      final log = DailyLog(
        date: date,
        moodScore: 4,
        symptoms: const ['Cramps'],
      );

      await repository.saveLog(log);
      
      final fetched = await repository.getLogByDate(date);
      expect(fetched, isNotNull);
      expect(fetched!.moodScore, 4);
      expect(fetched.symptoms, ['Cramps']);
    });

    test('saveLog updates existing log on same date instead of duplicating', () async {
      final date = DateTime(2026, 7, 4);
      final log1 = DailyLog(
        date: date,
        moodScore: 4,
        energy: 'low',
      );
      
      await repository.saveLog(log1);
      
      // Update same date
      final log2 = DailyLog(
        date: date,
        moodScore: 5,
        energy: 'high',
      );
      
      await repository.saveLog(log2);

      final logs = await repository.getLogsInRange(
        DateTime(2026, 7, 1),
        DateTime(2026, 7, 30),
      );
      
      expect(logs.length, 1); // No duplicates
      expect(logs.first.moodScore, 5);
      expect(logs.first.energy, 'high');
    });

    test('saveLog deletes log if completely empty', () async {
      final date = DateTime(2026, 7, 4);
      final log1 = DailyLog(date: date, moodScore: 4);
      
      await repository.saveLog(log1);
      
      // Fetch to get the assigned ID
      final savedLog = await repository.getLogByDate(date);
      expect(savedLog, isNotNull);
      
      // Create empty version with same ID
      final emptyLog = savedLog!.copyWith(
        clearMoodScore: true,
        clearEnergy: true,
        clearFlowLevel: true,
        clearNote: true,
        clearSleepHours: true,
        symptoms: const [],
      );
      
      await repository.saveLog(emptyLog);
      
      final fetchedAfter = await repository.getLogByDate(date);
      expect(fetchedAfter, isNull);
    });
  });
}
