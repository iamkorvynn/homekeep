import '../models/home_records.dart';
import '../models/warranty_claim.dart';

/// Claim joined with its item for display.
class ClaimView {
  const ClaimView({required this.claim, this.item});
  final WarrantyClaimRecord claim;
  final HomeItemRecord? item;
}

/// Pure warranty-claim analytics.
abstract final class ClaimCalculator {
  static List<ClaimView> views(
    List<WarrantyClaimRecord> claims,
    List<HomeItemRecord> items,
  ) {
    final byId = {for (final i in items) i.id: i};
    return claims.map((c) => ClaimView(claim: c, item: byId[c.itemId])).toList()
      ..sort((a, b) {
        if (a.claim.status.isOpen != b.claim.status.isOpen) {
          return a.claim.status.isOpen ? -1 : 1;
        }
        return b.claim.updatedAt.compareTo(a.claim.updatedAt);
      });
  }

  static Map<ClaimStatus, List<ClaimView>> groupByStatus(
    List<ClaimView> views,
  ) {
    return {
      for (final status in ClaimStatus.values)
        status: views.where((v) => v.claim.status == status).toList(),
    };
  }

  static int openCount(List<WarrantyClaimRecord> claims) =>
      claims.where((c) => c.status.isOpen).length;

  static double totalClaimed(List<WarrantyClaimRecord> claims) =>
      claims.fold(0.0, (sum, c) => sum + (c.amountClaimed ?? 0));

  static double totalApproved(List<WarrantyClaimRecord> claims) => claims
      .where(
        (c) =>
            c.status == ClaimStatus.approved ||
            c.status == ClaimStatus.resolved,
      )
      .fold(0.0, (sum, c) => sum + (c.amountApproved ?? 0));

  /// Share of decided claims that were approved/resolved (0-1), null if none.
  static double? approvalRate(List<WarrantyClaimRecord> claims) {
    final decided = claims.where((c) => c.status.isClosed).toList();
    if (decided.isEmpty) return null;
    final approved = decided
        .where(
          (c) =>
              c.status == ClaimStatus.approved ||
              c.status == ClaimStatus.resolved,
        )
        .length;
    return approved / decided.length;
  }

  /// Days a claim has been open (filed or created to now/resolution).
  static int ageDays(WarrantyClaimRecord claim, DateTime now) {
    final start = claim.filedAt ?? claim.createdAt;
    final end = claim.resolvedAt ?? now;
    final days = DateTime(
      end.year,
      end.month,
      end.day,
    ).difference(DateTime(start.year, start.month, start.day)).inDays;
    return days < 0 ? 0 : days;
  }

  /// Open claims older than [thresholdDays] need a follow-up nudge.
  static List<WarrantyClaimRecord> staleOpenClaims(
    List<WarrantyClaimRecord> claims, {
    required DateTime now,
    int thresholdDays = 14,
  }) {
    return claims
        .where((c) => c.status.isOpen && ageDays(c, now) >= thresholdDays)
        .toList()
      ..sort((a, b) => ageDays(b, now).compareTo(ageDays(a, now)));
  }

  /// Recovery ratio: approved / claimed for decided claims with amounts.
  static double? recoveryRatio(List<WarrantyClaimRecord> claims) {
    final decided = claims.where(
      (c) =>
          c.status.isClosed &&
          (c.amountClaimed ?? 0) > 0 &&
          c.amountApproved != null,
    );
    if (decided.isEmpty) return null;
    final claimed = decided.fold(0.0, (s, c) => s + c.amountClaimed!);
    final approved = decided.fold(0.0, (s, c) => s + c.amountApproved!);
    return claimed <= 0 ? null : approved / claimed;
  }

  static List<WarrantyClaimRecord> claimsForItem(
    int itemId,
    List<WarrantyClaimRecord> claims,
  ) =>
      claims.where((c) => c.itemId == itemId).toList()
        ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
}
