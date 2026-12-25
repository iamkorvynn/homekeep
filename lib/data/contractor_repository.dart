import 'package:drift/drift.dart';

import '../domain/models/contractor.dart';
import 'homekeep_database.dart';
import 'homekeep_repository.dart';

/// Input payload for creating or updating a contractor.
class ContractorDraft {
  const ContractorDraft({
    required this.name,
    required this.trade,
    this.phone,
    this.email,
    this.rating = 0,
    this.isFavorite = false,
    this.notes,
  });

  final String name;
  final ContractorTrade trade;
  final String? phone;
  final String? email;
  final int rating;
  final bool isFavorite;
  final String? notes;
}

/// Input payload for logging a contractor visit.
class ContractorVisitDraft {
  const ContractorVisitDraft({
    required this.contractorId,
    this.itemId,
    this.roomId,
    required this.title,
    required this.visitedAt,
    this.cost,
    this.rating,
    this.notes,
  });

  final int contractorId;
  final int? itemId;
  final int? roomId;
  final String title;
  final DateTime visitedAt;
  final double? cost;
  final int? rating;
  final String? notes;
}

/// Contractor directory and visit-history CRUD.
extension ContractorRepository on HomeKeepRepository {
  Stream<List<ContractorRecord>> watchContractors() =>
      (db.select(db.contractors)..orderBy([(t) => OrderingTerm.asc(t.name)]))
          .watch()
          .map((rows) => rows.map(mapContractorRow).toList());

  Stream<List<ContractorVisitRecord>> watchContractorVisits() =>
      (db.select(db.contractorVisits)
            ..orderBy([(t) => OrderingTerm.desc(t.visitedAt)]))
          .watch()
          .map((rows) => rows.map(mapContractorVisitRow).toList());

  Future<int> createContractor(ContractorDraft draft) {
    final now = nowForWrite;
    return db
        .into(db.contractors)
        .insert(
          ContractorsCompanion.insert(
            name: draft.name.trim(),
            trade: Value(draft.trade.storageKey),
            phone: Value(_blankToNull(draft.phone)),
            email: Value(_blankToNull(draft.email)),
            rating: Value(draft.rating.clamp(0, 5)),
            isFavorite: Value(draft.isFavorite),
            notes: Value(_blankToNull(draft.notes)),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  Future<void> updateContractor(int id, ContractorDraft draft) async {
    await (db.update(db.contractors)..where((t) => t.id.equals(id))).write(
      ContractorsCompanion(
        name: Value(draft.name.trim()),
        trade: Value(draft.trade.storageKey),
        phone: Value(_blankToNull(draft.phone)),
        email: Value(_blankToNull(draft.email)),
        rating: Value(draft.rating.clamp(0, 5)),
        isFavorite: Value(draft.isFavorite),
        notes: Value(_blankToNull(draft.notes)),
        updatedAt: Value(nowForWrite),
      ),
    );
  }

  /// Deleting a contractor cascades to their visit history.
  Future<void> deleteContractor(int id) async {
    await (db.delete(db.contractors)..where((t) => t.id.equals(id))).go();
  }

  Future<int> createContractorVisit(ContractorVisitDraft draft) {
    return db
        .into(db.contractorVisits)
        .insert(
          ContractorVisitsCompanion.insert(
            contractorId: draft.contractorId,
            itemId: Value(draft.itemId),
            roomId: Value(draft.roomId),
            title: draft.title.trim(),
            visitedAt: draft.visitedAt,
            cost: Value(draft.cost),
            rating: Value(draft.rating?.clamp(1, 5)),
            notes: Value(_blankToNull(draft.notes)),
          ),
        );
  }

  Future<void> deleteContractorVisit(int id) async {
    await (db.delete(db.contractorVisits)..where((t) => t.id.equals(id))).go();
  }
}

String? _blankToNull(String? value) {
  final trimmed = value?.trim();
  return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
}

ContractorRecord mapContractorRow(Contractor row) => ContractorRecord(
  id: row.id,
  name: row.name,
  trade: ContractorTrade.fromStorage(row.trade),
  phone: row.phone,
  email: row.email,
  rating: row.rating,
  isFavorite: row.isFavorite,
  notes: row.notes,
  createdAt: row.createdAt,
  updatedAt: row.updatedAt,
);

ContractorVisitRecord mapContractorVisitRow(ContractorVisit row) =>
    ContractorVisitRecord(
      id: row.id,
      contractorId: row.contractorId,
      itemId: row.itemId,
      roomId: row.roomId,
      title: row.title,
      visitedAt: row.visitedAt,
      cost: row.cost,
      rating: row.rating,
      notes: row.notes,
    );
