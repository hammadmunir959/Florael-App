import 'dart:async';
import '../../../core/contracts/module_contracts.dart';
import '../data/cycle_dao.dart';
import '../data/user_profile_dao.dart';
import '../domain/cycle_entities.dart';
import '../domain/prediction_engine.dart';

// ─────────────────────────────────────────────────────────────────────────────
// CYCLE REPOSITORY
// The single public interface for Cycle Core.
// Other modules ONLY import this via the barrel file — never the DAO.
// Implements ExportableModule + ClearableModule for Settings fan-out.
// Sourced from PRD §6.3 (CC-11), workflow.md §2.1.
// ─────────────────────────────────────────────────────────────────────────────

class CycleRepository implements ExportableModule, ClearableModule {
  CycleRepository(this._dao, this._profileDao);

  final CycleDao _dao;
  final UserProfileDao _profileDao;

  // Internal cache — prediction recomputed whenever cycles change
  PredictionSnapshot? _cachedSnapshot;

  // ── Read-only interface (CC-11) — consumed by Symptom, Insights, Reminders ─

  /// Reactive stream of all cycles.
  /// Used by: Home Dashboard, Calendar, and any module watching the cycle wheel.
  Stream<List<CycleEntry>> watchAllCycles() => _dao.watchAllCycles();

  /// Reactive stream of the latest prediction snapshot.
  /// Used by: Reminders module to auto-reschedule (workflow §5.1 event bus).
  Stream<PredictionSnapshot?> watchNextPredictedPeriod() async* {
    await for (final cycles in _dao.watchAllCycles()) {
      final profile = await _profileDao.getProfile();
      final result = PredictionEngine.calculate(cycles, profile: profile);
      _cachedSnapshot = result.snapshot;
      if (_cachedSnapshot != null) {
        await _dao.savePredictionSnapshot(_cachedSnapshot!);
      } else {
        await _dao.clearPredictionCache();
      }
      yield _cachedSnapshot;
    }
  }

  /// One-shot read of all cycles.
  Future<List<CycleEntry>> getCycleHistory() => _dao.getAllCycles();

  /// Current cycle phase derived from today's date + latest snapshot.
  Future<CyclePhase> getCurrentPhase() async {
    final cycles = await _dao.getAllCycles();
    return PredictionEngine.currentPhase(
      cycles: cycles,
      snapshot: _cachedSnapshot,
    );
  }

  /// Current cycle day (1-indexed from last period start).
  Future<int> getCurrentCycleDay() async {
    final cycles = await _dao.getAllCycles();
    return PredictionEngine.currentCycleDay(cycles);
  }

  /// Latest prediction snapshot (null when < 2 cycles logged).
  Future<PredictionSnapshot?> getNextPredictedPeriod() async {
    final cycles = await _dao.getAllCycles();
    final profile = await _profileDao.getProfile();
    final result = PredictionEngine.calculate(cycles, profile: profile);
    _cachedSnapshot = result.snapshot;
    if (_cachedSnapshot != null) {
      await _dao.savePredictionSnapshot(_cachedSnapshot!);
    } else {
      await _dao.clearPredictionCache();
    }
    return _cachedSnapshot;
  }

  // ── User Profile ─────────────────────────────────────────────────────────
  
  Stream<UserProfile> watchProfile() => _profileDao.watchProfile();
  
  Future<UserProfile> getProfile() => _profileDao.getProfile();
  
  Future<void> updateProfile(UserProfile profile) async {
    await _profileDao.updateProfile(profile);
    await _refreshCache();
  }

  // ── Write operations — each triggers prediction recalculation (workflow §2.1) ─

  /// Save a new cycle entry.
  /// Throws [CycleOverlapException] if dates overlap an existing entry (PRD §6.6).
  Future<int> saveCycleEntry(CycleEntry entry) async {
    await _validateNoOverlap(entry);
    final id = await _dao.insertCycle(entry);
    await _refreshCache();
    return id;
  }

  /// Update an existing cycle entry.
  Future<void> updateCycleEntry(CycleEntry entry) async {
    await _validateNoOverlap(entry);
    await _dao.updateCycle(entry);
    await _refreshCache();
  }

  /// Delete a cycle entry — recalculates all predictions downstream (workflow §2.3).
  Future<void> deleteCycleEntry(int id) async {
    await _dao.deleteCycle(id);
    await _refreshCache();
  }

  // ── Module contracts (Settings fan-out pattern, workflow §7.2–7.3) ───────

  @override
  Future<Map<String, dynamic>> exportData() async {
    final rows = await _dao.exportAll();
    return {'cycles': rows};
  }

  @override
  Future<void> clearData() async {
    await _dao.deleteAll();
    await _profileDao.updateProfile(const UserProfile());
    _cachedSnapshot = null;
  }

  // ── Private ──────────────────────────────────────────────────────────────

  Future<void> _refreshCache() async {
    final cycles = await _dao.getAllCycles();
    final profile = await _profileDao.getProfile();
    final result = PredictionEngine.calculate(cycles, profile: profile);
    _cachedSnapshot = result.snapshot;
    if (_cachedSnapshot != null) {
      await _dao.savePredictionSnapshot(_cachedSnapshot!);
    } else {
      await _dao.clearPredictionCache();
    }
  }

  Future<void> _validateNoOverlap(CycleEntry entry) async {
    final allCycles = await _dao.getAllCycles();
    for (final c in allCycles) {
      if (c.id == entry.id) continue;
      
      final cStart = DateTime(c.startDate.year, c.startDate.month, c.startDate.day);
      final cEnd = c.endDate != null ? DateTime(c.endDate!.year, c.endDate!.month, c.endDate!.day) : cStart;
      
      final eStart = DateTime(entry.startDate.year, entry.startDate.month, entry.startDate.day);
      final eEnd = entry.endDate != null ? DateTime(entry.endDate!.year, entry.endDate!.month, entry.endDate!.day) : eStart;
      
      if (!eStart.isAfter(cEnd) && !eEnd.isBefore(cStart)) {
        throw CycleOverlapException('The selected dates overlap with an existing period.');
      }
    }
  }
}
