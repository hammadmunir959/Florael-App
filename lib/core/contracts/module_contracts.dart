/// Module contracts for Settings' fan-out data export/delete pattern.
/// Sourced from design specs — workflow.md §7.2 and §7.3.
/// Settings module calls these on all modules; it never touches their
/// internal storage directly (PRD §11.6, TRD TR-D04, TR-D05).
library;

/// A module that can export its data for the user.
/// Each module implementing this contract returns its own data subset.
/// Settings merges all results into a single JSON/CSV bundle.
abstract class ExportableModule {
  /// Returns a JSON-serializable map of this module's data.
  /// Key is the module name, value is the data payload.
  /// Example: {'cycles': [{...}, {...}]}
  Future<Map<String, dynamic>> exportData();
}

/// A module that can clear all its own persisted data.
/// Called by Settings during the full data delete flow (workflow §7.3).
/// Each module is responsible for clearing its own tables and in-memory caches.
abstract class ClearableModule {
  /// Clears all persisted data owned by this module.
  /// Must be idempotent — safe to call multiple times.
  Future<void> clearData();
}
