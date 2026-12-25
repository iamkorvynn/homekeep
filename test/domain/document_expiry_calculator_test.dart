import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/document_expiry_calculator.dart';
import 'package:homekeep/domain/models/expiring_document.dart';

ExpiringDocumentRecord doc({
  int id = 1,
  DateTime? issuedAt,
  required DateTime expiresAt,
  int reminderDays = 30,
}) => ExpiringDocumentRecord(
  id: id,
  title: 'Doc $id',
  docType: ExpiringDocType.insurance,
  issuedAt: issuedAt,
  expiresAt: expiresAt,
  reminderDays: reminderDays,
  createdAt: DateTime(2026, 1, 1),
  updatedAt: DateTime(2026, 1, 1),
);

void main() {
  final now = DateTime(2026, 6, 15);

  test('status by reminder window', () {
    expect(
      DocumentExpiryCalculator.statusOf(
        doc(expiresAt: DateTime(2026, 6, 1)),
        now,
      ),
      ExpiryStatus.expired,
    );
    expect(
      DocumentExpiryCalculator.statusOf(
        doc(expiresAt: DateTime(2026, 7, 1)),
        now,
      ),
      ExpiryStatus.expiringSoon,
    );
    expect(
      DocumentExpiryCalculator.statusOf(
        doc(expiresAt: DateTime(2027, 6, 1)),
        now,
      ),
      ExpiryStatus.active,
    );
    expect(
      DocumentExpiryCalculator.statusOf(
        doc(expiresAt: DateTime(2026, 7, 1), reminderDays: 7),
        now,
      ),
      ExpiryStatus.active,
      reason: 'outside the 7-day reminder window',
    );
  });

  test('grouping, attention, next to expire', () {
    final docs = [
      doc(id: 1, expiresAt: DateTime(2026, 6, 1)),
      doc(id: 2, expiresAt: DateTime(2026, 7, 1)),
      doc(id: 3, expiresAt: DateTime(2027, 1, 1)),
    ];
    final grouped = DocumentExpiryCalculator.groupByStatus(docs, now);
    expect(grouped[ExpiryStatus.expired]!.length, 1);
    expect(grouped[ExpiryStatus.expiringSoon]!.length, 1);
    expect(DocumentExpiryCalculator.attentionCount(docs, now), 2);
    expect(DocumentExpiryCalculator.nextToExpire(docs, now)!.id, 2);
    expect(
      DocumentExpiryCalculator.expiringWithin(
        docs,
        now: now,
        days: 30,
      ).map((d) => d.id),
      [1, 2],
    );
  });

  test('validity fraction', () {
    final record = doc(
      issuedAt: DateTime(2026, 1, 1),
      expiresAt: DateTime(2027, 1, 1),
    );
    expect(DocumentExpiryCalculator.validityDays(record), 365);
    expect(
      DocumentExpiryCalculator.validityRemainingFraction(record, now),
      closeTo(200 / 365, 0.01),
    );
    expect(
      DocumentExpiryCalculator.validityRemainingFraction(
        doc(expiresAt: DateTime(2027, 1, 1)),
        now,
      ),
      isNull,
    );
  });
}
