import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/claim_calculator.dart';
import 'package:homekeep/domain/models/warranty_claim.dart';

WarrantyClaimRecord claim({
  int id = 1,
  ClaimStatus status = ClaimStatus.filed,
  DateTime? filedAt,
  DateTime? resolvedAt,
  double? claimed,
  double? approved,
}) => WarrantyClaimRecord(
  id: id,
  itemId: 1,
  title: 'Claim $id',
  status: status,
  filedAt: filedAt,
  resolvedAt: resolvedAt,
  amountClaimed: claimed,
  amountApproved: approved,
  createdAt: DateTime(2026, 6, 1),
  updatedAt: DateTime(2026, 6, 1),
);

void main() {
  final now = DateTime(2026, 6, 20);

  test('open/closed status classification', () {
    expect(ClaimStatus.draft.isOpen, isTrue);
    expect(ClaimStatus.inReview.isOpen, isTrue);
    expect(ClaimStatus.approved.isClosed, isTrue);
    expect(ClaimStatus.denied.isClosed, isTrue);
  });

  test('totals, approval rate, recovery ratio', () {
    final claims = [
      claim(id: 1, status: ClaimStatus.approved, claimed: 200, approved: 150),
      claim(id: 2, status: ClaimStatus.denied, claimed: 100, approved: 0),
      claim(id: 3, status: ClaimStatus.filed, claimed: 50),
    ];
    expect(ClaimCalculator.openCount(claims), 1);
    expect(ClaimCalculator.totalClaimed(claims), 350);
    expect(ClaimCalculator.totalApproved(claims), 150);
    expect(ClaimCalculator.approvalRate(claims), 0.5);
    expect(ClaimCalculator.recoveryRatio(claims), 0.5);
  });

  test('rates are null without decided claims', () {
    expect(ClaimCalculator.approvalRate([claim()]), isNull);
    expect(ClaimCalculator.recoveryRatio([claim()]), isNull);
    expect(ClaimCalculator.approvalRate(const []), isNull);
  });

  test('age days uses filed and resolved dates', () {
    expect(
      ClaimCalculator.ageDays(claim(filedAt: DateTime(2026, 6, 10)), now),
      10,
    );
    expect(
      ClaimCalculator.ageDays(
        claim(
          status: ClaimStatus.resolved,
          filedAt: DateTime(2026, 6, 1),
          resolvedAt: DateTime(2026, 6, 11),
        ),
        now,
      ),
      10,
    );
    expect(ClaimCalculator.ageDays(claim(), now), 19);
  });

  test('stale open claims sorted oldest first', () {
    final stale = ClaimCalculator.staleOpenClaims([
      claim(id: 1, filedAt: DateTime(2026, 6, 1)),
      claim(id: 2, filedAt: DateTime(2026, 6, 18)),
      claim(id: 3, status: ClaimStatus.approved, filedAt: DateTime(2026, 5, 1)),
    ], now: now);
    expect(stale.map((c) => c.id), [1]);
  });

  test('grouping includes every status key', () {
    final grouped = ClaimCalculator.groupByStatus(
      ClaimCalculator.views([claim()], const []),
    );
    expect(grouped.keys.length, ClaimStatus.values.length);
    expect(grouped[ClaimStatus.filed]!.length, 1);
    expect(grouped[ClaimStatus.denied], isEmpty);
  });
}
