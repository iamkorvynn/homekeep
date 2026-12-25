import 'package:drift/drift.dart';

import '../domain/models/inspection.dart';
import 'homekeep_database.dart';
import 'homekeep_repository.dart';

/// Input payload for a room inspection. Scores clamp to 1-5.
class InspectionDraft {
  const InspectionDraft({
    this.roomId,
    required this.inspectedAt,
    required this.structureScore,
    required this.cleanlinessScore,
    required this.safetyScore,
    required this.systemsScore,
    this.inspector,
    this.notes,
  });

  final int? roomId;
  final DateTime inspectedAt;
  final int structureScore;
  final int cleanlinessScore;
  final int safetyScore;
  final int systemsScore;
  final String? inspector;
  final String? notes;
}

/// Inspection CRUD.
extension InspectionRepository on HomeKeepRepository {
  Stream<List<InspectionRecord>> watchInspections() =>
      (db.select(db.inspections)
            ..orderBy([(t) => OrderingTerm.desc(t.inspectedAt)]))
          .watch()
          .map((rows) => rows.map(mapInspectionRow).toList());

  Future<int> createInspection(InspectionDraft draft) {
    return db
        .into(db.inspections)
        .insert(
          InspectionsCompanion.insert(
            roomId: Value(draft.roomId),
            inspectedAt: draft.inspectedAt,
            structureScore: Value(draft.structureScore.clamp(1, 5)),
            cleanlinessScore: Value(draft.cleanlinessScore.clamp(1, 5)),
            safetyScore: Value(draft.safetyScore.clamp(1, 5)),
            systemsScore: Value(draft.systemsScore.clamp(1, 5)),
            inspector: Value(_blankToNull(draft.inspector)),
            notes: Value(_blankToNull(draft.notes)),
            createdAt: nowForWrite,
          ),
        );
  }

  Future<void> deleteInspection(int id) async {
    await (db.delete(db.inspections)..where((t) => t.id.equals(id))).go();
  }
}

String? _blankToNull(String? value) {
  final trimmed = value?.trim();
  return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
}

InspectionRecord mapInspectionRow(Inspection row) => InspectionRecord(
  id: row.id,
  roomId: row.roomId,
  inspectedAt: row.inspectedAt,
  structureScore: row.structureScore,
  cleanlinessScore: row.cleanlinessScore,
  safetyScore: row.safetyScore,
  systemsScore: row.systemsScore,
  inspector: row.inspector,
  notes: row.notes,
  createdAt: row.createdAt,
);
