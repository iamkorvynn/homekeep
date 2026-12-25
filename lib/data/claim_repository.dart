import 'package:drift/drift.dart';

import '../domain/models/warranty_claim.dart';
import 'homekeep_database.dart';
import 'homekeep_repository.dart';

/// Input payload for creating or updating a warranty claim.
class WarrantyClaimDraft {
  const WarrantyClaimDraft({
    required this.itemId,
    required this.title,
    required this.status,
    this.claimNumber,
    this.filedAt,
    this.resolvedAt,
    this.amountClaimed,
    this.amountApproved,
    this.notes,
  });

  final int itemId;
  final String title;
  final ClaimStatus status;
  final String? claimNumber;
  final DateTime? filedAt;
  final DateTime? resolvedAt;
  final double? amountClaimed;
  final double? amountApproved;
  final String? notes;
}

/// Warranty claim CRUD.
extension ClaimRepository on HomeKeepRepository {
  Stream<List<WarrantyClaimRecord>> watchWarrantyClaims() =>
      (db.select(db.warrantyClaims)
            ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
          .watch()
          .map((rows) => rows.map(mapClaimRow).toList());

  Future<int> createWarrantyClaim(WarrantyClaimDraft draft) {
    final now = nowForWrite;
    return db
        .into(db.warrantyClaims)
        .insert(
          WarrantyClaimsCompanion.insert(
            itemId: draft.itemId,
            title: draft.title.trim(),
            status: Value(draft.status.storageKey),
            claimNumber: Value(_blankToNull(draft.claimNumber)),
            filedAt: Value(draft.filedAt),
            resolvedAt: Value(draft.resolvedAt),
            amountClaimed: Value(draft.amountClaimed),
            amountApproved: Value(draft.amountApproved),
            notes: Value(_blankToNull(draft.notes)),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  Future<void> updateWarrantyClaim(int id, WarrantyClaimDraft draft) async {
    await (db.update(db.warrantyClaims)..where((t) => t.id.equals(id))).write(
      WarrantyClaimsCompanion(
        itemId: Value(draft.itemId),
        title: Value(draft.title.trim()),
        status: Value(draft.status.storageKey),
        claimNumber: Value(_blankToNull(draft.claimNumber)),
        filedAt: Value(draft.filedAt),
        resolvedAt: Value(draft.resolvedAt),
        amountClaimed: Value(draft.amountClaimed),
        amountApproved: Value(draft.amountApproved),
        notes: Value(_blankToNull(draft.notes)),
        updatedAt: Value(nowForWrite),
      ),
    );
  }

  /// Advances a claim to [status], stamping filed/resolved dates as needed.
  Future<void> advanceClaimStatus(int id, ClaimStatus status) async {
    final row = await (db.select(
      db.warrantyClaims,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (row == null) return;
    final now = nowForWrite;
    await (db.update(db.warrantyClaims)..where((t) => t.id.equals(id))).write(
      WarrantyClaimsCompanion(
        status: Value(status.storageKey),
        filedAt: Value(
          row.filedAt ?? (status == ClaimStatus.draft ? null : now),
        ),
        resolvedAt: Value(status.isClosed ? (row.resolvedAt ?? now) : null),
        updatedAt: Value(now),
      ),
    );
  }

  Future<void> deleteWarrantyClaim(int id) async {
    await (db.delete(db.warrantyClaims)..where((t) => t.id.equals(id))).go();
  }
}

String? _blankToNull(String? value) {
  final trimmed = value?.trim();
  return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
}

WarrantyClaimRecord mapClaimRow(WarrantyClaim row) => WarrantyClaimRecord(
  id: row.id,
  itemId: row.itemId,
  title: row.title,
  status: ClaimStatus.fromStorage(row.status),
  claimNumber: row.claimNumber,
  filedAt: row.filedAt,
  resolvedAt: row.resolvedAt,
  amountClaimed: row.amountClaimed,
  amountApproved: row.amountApproved,
  notes: row.notes,
  createdAt: row.createdAt,
  updatedAt: row.updatedAt,
);
