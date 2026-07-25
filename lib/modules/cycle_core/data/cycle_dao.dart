import 'dart:convert';
import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';
import '../domain/cycle_entities.dart';

/// DAO for the `cycles` table — all DB access for Cycle Core.
/// No other module may use this DAO directly (TR-A02).
class CycleDao {
  CycleDao(this._db);

  final AppDatabase _db;

  // ── Mappers ──────────────────────────────────────────────────────────────

  CycleEntry _fromRow(Cycle row) => CycleEntry(
        id: row.id,
        startDate: row.startDate,
        endDate: row.endDate,
        source: switch (row.source) {
          'predicted' => CycleSource.predicted,
          'bootstrap' => CycleSource.bootstrap,
          _ => CycleSource.manual,
        },
        notes: row.notes,
        createdAt: row.createdAt,
      );

  CyclesCompanion _toCompanion(CycleEntry entry) => CyclesCompanion(
        id: entry.id != null ? Value(entry.id!) : const Value.absent(),
        startDate: Value(entry.startDate),
        endDate: Value(entry.endDate),
        source: Value(entry.source.name), // uses enum name: manual/predicted/bootstrap
        notes: Value(entry.notes),
        createdAt: entry.createdAt != null ? Value(entry.createdAt!) : const Value.absent(),
      );

  PeriodDayLog _periodDayFromRow(PeriodDayLogData row) => PeriodDayLog(
        id: row.id,
        cycleId: row.cycleId,
        logDate: row.logDate,
        flowLevel: row.flowLevel != null
            ? FlowLevel.values.firstWhere(
                (f) => f.name == row.flowLevel,
                orElse: () => FlowLevel.medium,
              )
            : null,
        painLevel: row.painLevel,
        notes: row.notes,
      );

  PeriodDayLogsCompanion _periodDayToCompanion(PeriodDayLog log) =>
      PeriodDayLogsCompanion(
        id: log.id != null ? Value(log.id!) : const Value.absent(),
        cycleId: Value(log.cycleId),
        logDate: Value(DateTime(log.logDate.year, log.logDate.month, log.logDate.day)),
        flowLevel: Value(log.flowLevel?.name),
        painLevel: Value(log.painLevel),
        notes: Value(log.notes),
      );



  // ── Queries ──────────────────────────────────────────────────────────────

  /// Reactive stream of all cycles — drives Home Dashboard & Calendar (CC-09)
  Stream<List<CycleEntry>> watchAllCycles() {
    return (_db.select(_db.cycles)
          ..orderBy([(t) => OrderingTerm.asc(t.startDate)]))
        .watch()
        .map((rows) => rows.map(_fromRow).toList());
  }

  Future<List<CycleEntry>> getAllCycles() async {
    final rows = await (_db.select(_db.cycles)
          ..orderBy([(t) => OrderingTerm.asc(t.startDate)]))
        .get();
    return rows.map(_fromRow).toList();
  }

  /// Export all cycles as raw map list (for Settings exportData contract)
  Future<List<Map<String, dynamic>>> exportAll() async {
    final rows = await _db.select(_db.cycles).get();
    return rows
        .map((r) => {
              'id': r.id,
              'startDate': r.startDate.toIso8601String(),
              'endDate': r.endDate?.toIso8601String(),
              'source': r.source,
              'notes': r.notes,
              'createdAt': r.createdAt.toIso8601String(),
            })
        .toList();
  }



  // ── Mutations ────────────────────────────────────────────────────────────

  /// Inserts a new cycle entry. Overlap validation is enforced by CycleRepository.
  Future<int> insertCycle(CycleEntry entry) {
    return _db.into(_db.cycles).insert(_toCompanion(entry));
  }

  /// Updates an existing cycle entry.
  Future<bool> updateCycle(CycleEntry entry) {
    return _db.update(_db.cycles).replace(_toCompanion(entry));
  }

  /// Delete a cycle by id.
  Future<int> deleteCycle(int id) {
    return (_db.delete(_db.cycles)
          ..where((t) => t.id.equals(id)))
        .go();
  }

  /// Delete all cycles (for Settings clearData contract).
  /// Cascade FK automatically removes associated period_day_logs rows.
  Future<void> deleteAll() async {
    await _db.delete(_db.cycles).go();
    await _db.delete(_db.predictionCache).go();
  }

  // ── Period Day Logs ───────────────────────────────────────────────────────

  /// Upserts a single day's flow record within a cycle.
  /// Keyed on (cycleId, logDate) — one record per cycle per day.
  Future<void> upsertPeriodDayLog(PeriodDayLog log) async {
    await _db.into(_db.periodDayLogs).insertOnConflictUpdate(
      _periodDayToCompanion(log),
    );
  }

  /// Returns all period-day records for a given cycle.
  Future<List<PeriodDayLog>> getPeriodDayLogsForCycle(int cycleId) async {
    final rows = await (_db.select(_db.periodDayLogs)
          ..where((t) => t.cycleId.equals(cycleId))
          ..orderBy([(t) => OrderingTerm.asc(t.logDate)]))
        .get();
    return rows.map(_periodDayFromRow).toList();
  }

  /// Reactive stream of period-day records for a cycle (used by calendar heat-map).
  Stream<List<PeriodDayLog>> watchPeriodDayLogsForCycle(int cycleId) {
    return (_db.select(_db.periodDayLogs)
          ..where((t) => t.cycleId.equals(cycleId))
          ..orderBy([(t) => OrderingTerm.asc(t.logDate)]))
        .watch()
        .map((rows) => rows.map(_periodDayFromRow).toList());
  }



  // ── Prediction Cache ─────────────────────────────────────────────────────

  Future<PredictionCacheData?> getLatestPredictionCache() {
    return (_db.select(_db.predictionCache)..where((t) => t.id.equals(1)))
        .getSingleOrNull();
  }

  Stream<PredictionCacheData?> watchLatestPredictionCache() {
    return (_db.select(_db.predictionCache)..where((t) => t.id.equals(1)))
        .watchSingleOrNull();
  }

  /// Saves the latest prediction as a singleton row (id = 1).
  /// Using upsert prevents unbounded cache growth — only one row ever exists.
  Future<void> savePredictionSnapshot(PredictionSnapshot snapshot) async {
    final nextCycle = snapshot.futureCycles.firstOrNull;
    final futureCyclesJson = jsonEncode(
      snapshot.futureCycles
          .map((c) => {
                'periodStart': c.periodStart.toIso8601String(),
                'periodEnd': c.periodEnd.toIso8601String(),
                'fertileWindowStart': c.fertileWindowStart.toIso8601String(),
                'fertileWindowEnd': c.fertileWindowEnd.toIso8601String(),
                'ovulationDate': c.ovulationDate.toIso8601String(),
              })
          .toList(),
    );

    await _db.into(_db.predictionCache).insertOnConflictUpdate(
      PredictionCacheCompanion(
        id: const Value(1),
        generatedAt: Value(snapshot.generatedAt),
        averageCycleLength: Value(snapshot.averageCycleLength),
        averagePeriodLength: Value(snapshot.averagePeriodLength),
        stdDev: Value(snapshot.stdDev),
        irregularFlag: Value(snapshot.irregularFlag),
        confidenceLevel: Value(snapshot.confidenceLevel.name),
        isBootstrap: Value(snapshot.isBootstrap),
        futureCyclesJson: Value(futureCyclesJson),
        fertileWindowStart: Value(nextCycle?.fertileWindowStart),
        fertileWindowEnd: Value(nextCycle?.fertileWindowEnd),
        ovulationDate: Value(nextCycle?.ovulationDate),
        nextPeriodStart: Value(nextCycle?.periodStart),
        nextPeriodEnd: Value(nextCycle?.periodEnd),
      ),
    );
  }

  Future<void> clearPredictionCache() {
    return _db.delete(_db.predictionCache).go();
  }
}
