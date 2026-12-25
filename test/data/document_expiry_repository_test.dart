import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/data/document_expiry_repository.dart';
import 'package:homekeep/data/homekeep_database.dart';
import 'package:homekeep/data/homekeep_repository.dart';
import 'package:homekeep/domain/models/expiring_document.dart';

void main() {
  late HomeKeepDatabase db;
  late HomeKeepRepository repo;

  setUp(() {
    db = HomeKeepDatabase.inMemory();
    repo = HomeKeepRepository(db, clock: () => DateTime(2026, 6, 15));
  });
  tearDown(() async => db.close());

  test('create, renew, delete', () async {
    expect(await repo.watchExpiringDocuments().first, isEmpty);
    final id = await repo.createExpiringDocument(
      ExpiringDocumentDraft(
        title: 'Home insurance',
        docType: ExpiringDocType.insurance,
        issuedAt: DateTime(2025, 7, 1),
        expiresAt: DateTime(2026, 7, 1),
        reminderDays: 45,
      ),
    );
    var saved = (await repo.watchExpiringDocuments().first).single;
    expect(saved.reminderDays, 45);
    await repo.renewExpiringDocument(id, DateTime(2027, 7, 1));
    saved = (await repo.watchExpiringDocuments().first).single;
    expect(saved.expiresAt, DateTime(2027, 7, 1));
    expect(saved.issuedAt, DateTime(2026, 6, 15));
    await repo.deleteExpiringDocument(id);
    expect(await repo.watchExpiringDocuments().first, isEmpty);
  });
}
