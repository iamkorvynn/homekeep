import 'package:drift/drift.dart';

import '../domain/models/expiring_document.dart';
import 'homekeep_database.dart';
import 'homekeep_repository.dart';

/// Input payload for an expiring document.
class ExpiringDocumentDraft {
  const ExpiringDocumentDraft({
    required this.title,
    required this.docType,
    this.itemId,
    this.issuedAt,
    required this.expiresAt,
    this.reminderDays = 30,
    this.notes,
  });

  final String title;
  final ExpiringDocType docType;
  final int? itemId;
  final DateTime? issuedAt;
  final DateTime expiresAt;
  final int reminderDays;
  final String? notes;
}

/// Expiring-document CRUD.
extension DocumentExpiryRepository on HomeKeepRepository {
  Stream<List<ExpiringDocumentRecord>> watchExpiringDocuments() =>
      (db.select(db.expiringDocuments)
            ..orderBy([(t) => OrderingTerm.asc(t.expiresAt)]))
          .watch()
          .map((rows) => rows.map(mapExpiringDocumentRow).toList());

  Future<int> createExpiringDocument(ExpiringDocumentDraft draft) {
    final now = nowForWrite;
    return db
        .into(db.expiringDocuments)
        .insert(
          ExpiringDocumentsCompanion.insert(
            title: draft.title.trim(),
            docType: Value(draft.docType.storageKey),
            itemId: Value(draft.itemId),
            issuedAt: Value(draft.issuedAt),
            expiresAt: draft.expiresAt,
            reminderDays: Value(
              draft.reminderDays < 0 ? 30 : draft.reminderDays,
            ),
            notes: Value(_blankToNull(draft.notes)),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  Future<void> updateExpiringDocument(
    int id,
    ExpiringDocumentDraft draft,
  ) async {
    await (db.update(
      db.expiringDocuments,
    )..where((t) => t.id.equals(id))).write(
      ExpiringDocumentsCompanion(
        title: Value(draft.title.trim()),
        docType: Value(draft.docType.storageKey),
        itemId: Value(draft.itemId),
        issuedAt: Value(draft.issuedAt),
        expiresAt: Value(draft.expiresAt),
        reminderDays: Value(draft.reminderDays < 0 ? 30 : draft.reminderDays),
        notes: Value(_blankToNull(draft.notes)),
        updatedAt: Value(nowForWrite),
      ),
    );
  }

  /// Renews a document to a new expiry date.
  Future<void> renewExpiringDocument(int id, DateTime newExpiry) async {
    final now = nowForWrite;
    await (db.update(
      db.expiringDocuments,
    )..where((t) => t.id.equals(id))).write(
      ExpiringDocumentsCompanion(
        issuedAt: Value(now),
        expiresAt: Value(newExpiry),
        updatedAt: Value(now),
      ),
    );
  }

  Future<void> deleteExpiringDocument(int id) async {
    await (db.delete(db.expiringDocuments)..where((t) => t.id.equals(id))).go();
  }
}

String? _blankToNull(String? value) {
  final trimmed = value?.trim();
  return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
}

ExpiringDocumentRecord mapExpiringDocumentRow(ExpiringDocument row) =>
    ExpiringDocumentRecord(
      id: row.id,
      title: row.title,
      docType: ExpiringDocType.fromStorage(row.docType),
      itemId: row.itemId,
      issuedAt: row.issuedAt,
      expiresAt: row.expiresAt,
      reminderDays: row.reminderDays,
      notes: row.notes,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
