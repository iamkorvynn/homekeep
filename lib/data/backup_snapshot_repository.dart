import 'dart:convert';

import 'package:drift/drift.dart';

import '../domain/logic/backup_serializer.dart';
import '../domain/models/backup_snapshot.dart';
import 'homekeep_database.dart';
import 'homekeep_repository.dart';

/// Versioned on-device backup snapshots: save the current export payload
/// under a label, restore it later, or delete it. Restoring goes through
/// the same strict validation as JSON import.
extension BackupSnapshotRepository on HomeKeepRepository {
  Stream<List<BackupSnapshotRecord>> watchBackupSnapshots() =>
      (db.select(db.backupSnapshots)
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .watch()
          .map((rows) => rows.map(mapBackupSnapshotRow).toList());

  Future<int> saveBackupSnapshot(String label) async {
    final payload = await exportBackupJson();
    final decoded = jsonDecode(payload) as Map<String, dynamic>;
    final counts = decoded['recordCounts'] as Map<String, dynamic>?;
    return db
        .into(db.backupSnapshots)
        .insert(
          BackupSnapshotsCompanion.insert(
            label: label.trim().isEmpty ? 'Backup' : label.trim(),
            schemaVersion: BackupSerializer.currentSchemaVersion,
            recordCount: Value((counts?['total'] as int?) ?? 0),
            payload: payload,
            createdAt: nowForWrite,
          ),
        );
  }

  /// Restores a snapshot, replacing current core data after validation.
  Future<void> restoreBackupSnapshot(int id) async {
    final row = await (db.select(
      db.backupSnapshots,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (row == null) {
      throw StateError('Backup snapshot $id no longer exists.');
    }
    await importBackupJson(row.payload);
  }

  Future<void> deleteBackupSnapshot(int id) async {
    await (db.delete(db.backupSnapshots)..where((t) => t.id.equals(id))).go();
  }
}

BackupSnapshotRecord mapBackupSnapshotRow(BackupSnapshot row) =>
    BackupSnapshotRecord(
      id: row.id,
      label: row.label,
      schemaVersion: row.schemaVersion,
      recordCount: row.recordCount,
      payloadBytes: row.payload.length,
      createdAt: row.createdAt,
    );
