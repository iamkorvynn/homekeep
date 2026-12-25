/// Lifecycle status of a warranty claim.
enum ClaimStatus {
  draft('draft', 'Draft'),
  filed('filed', 'Filed'),
  inReview('in_review', 'In review'),
  approved('approved', 'Approved'),
  denied('denied', 'Denied'),
  resolved('resolved', 'Resolved');

  const ClaimStatus(this.storageKey, this.label);
  final String storageKey;
  final String label;

  bool get isOpen =>
      this == ClaimStatus.draft ||
      this == ClaimStatus.filed ||
      this == ClaimStatus.inReview;

  bool get isClosed => !isOpen;

  static ClaimStatus fromStorage(String? value) {
    for (final status in ClaimStatus.values) {
      if (status.storageKey == value) return status;
    }
    return ClaimStatus.draft;
  }
}

/// Immutable warranty claim filed against an item.
class WarrantyClaimRecord {
  const WarrantyClaimRecord({
    required this.id,
    required this.itemId,
    required this.title,
    required this.status,
    this.claimNumber,
    this.filedAt,
    this.resolvedAt,
    this.amountClaimed,
    this.amountApproved,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final int itemId;
  final String title;
  final ClaimStatus status;
  final String? claimNumber;
  final DateTime? filedAt;
  final DateTime? resolvedAt;
  final double? amountClaimed;
  final double? amountApproved;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
}
