import 'package:drift/drift.dart';

import '../domain/models/safety_check.dart';
import 'homekeep_database.dart';
import 'homekeep_repository.dart';

/// Input payload for creating or updating a safety check.
class SafetyCheckDraft {
  const SafetyCheckDraft({
    required this.name,
    required this.safetyType,
    this.roomId,
    this.itemId,
    this.installedAt,
    this.expiresAt,
    this.lastCheckedAt,
    required this.intervalDays,
    this.notes,
  });

  final String name;
  final SafetyType safetyType;
  final int? roomId;
  final int? itemId;
  final DateTime? installedAt;
  final DateTime? expiresAt;
  final DateTime? lastCheckedAt;
  final int intervalDays;
  final String? notes;
}

/// Safety check CRUD plus mark-checked action.
extension SafetyRepository on HomeKeepRepository {
  Stream<List<SafetyCheckRecord>> watchSafetyChecks() =>
      (db.select(db.safetyChecks)..orderBy([(t) => OrderingTerm.asc(t.name)]))
          .watch()
          .map((rows) => rows.map(mapSafetyCheckRow).toList());

  Future<int> createSafetyCheck(SafetyCheckDraft draft) {
    final now = nowForWrite;
    return db
        .into(db.safetyChecks)
        .insert(
          SafetyChecksCompanion.insert(
            name: draft.name.trim(),
            safetyType: Value(draft.safetyType.storageKey),
            roomId: Value(draft.roomId),
            itemId: Value(draft.itemId),
            installedAt: Value(draft.installedAt),
            expiresAt: Value(draft.expiresAt),
            lastCheckedAt: Value(draft.lastCheckedAt),
            intervalDays: Value(
              draft.intervalDays < 1 ? 30 : draft.intervalDays,
            ),
            notes: Value(_blankToNull(draft.notes)),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  Future<void> updateSafetyCheck(int id, SafetyCheckDraft draft) async {
    await (db.update(db.safetyChecks)..where((t) => t.id.equals(id))).write(
      SafetyChecksCompanion(
        name: Value(draft.name.trim()),
        safetyType: Value(draft.safetyType.storageKey),
        roomId: Value(draft.roomId),
        itemId: Value(draft.itemId),
        installedAt: Value(draft.installedAt),
        expiresAt: Value(draft.expiresAt),
        lastCheckedAt: Value(draft.lastCheckedAt),
        intervalDays: Value(draft.intervalDays < 1 ? 30 : draft.intervalDays),
        notes: Value(_blankToNull(draft.notes)),
        updatedAt: Value(nowForWrite),
      ),
    );
  }

  /// Records a test performed now, restarting the interval.
  Future<void> markSafetyChecked(int id) async {
    final now = nowForWrite;
    await (db.update(db.safetyChecks)..where((t) => t.id.equals(id))).write(
      SafetyChecksCompanion(lastCheckedAt: Value(now), updatedAt: Value(now)),
    );
  }

  Future<void> deleteSafetyCheck(int id) async {
    await (db.delete(db.safetyChecks)..where((t) => t.id.equals(id))).go();
  }
}

String? _blankToNull(String? value) {
  final trimmed = value?.trim();
  return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
}

SafetyCheckRecord mapSafetyCheckRow(SafetyCheck row) => SafetyCheckRecord(
  id: row.id,
  name: row.name,
  safetyType: SafetyType.fromStorage(row.safetyType),
  roomId: row.roomId,
  itemId: row.itemId,
  installedAt: row.installedAt,
  expiresAt: row.expiresAt,
  lastCheckedAt: row.lastCheckedAt,
  intervalDays: row.intervalDays,
  notes: row.notes,
  createdAt: row.createdAt,
  updatedAt: row.updatedAt,
);
