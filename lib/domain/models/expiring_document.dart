/// Kind of expiring household document.
enum ExpiringDocType {
  insurance('insurance', 'Insurance'),
  permit('permit', 'Permit'),
  certificate('certificate', 'Certificate'),
  warranty('warranty', 'Warranty'),
  contract('contract', 'Contract'),
  licence('licence', 'Licence'),
  other('other', 'Other');

  const ExpiringDocType(this.storageKey, this.label);
  final String storageKey;
  final String label;

  static ExpiringDocType fromStorage(String? value) {
    for (final type in ExpiringDocType.values) {
      if (type.storageKey == value) return type;
    }
    return ExpiringDocType.other;
  }
}

/// Immutable document with an expiry date and reminder window.
class ExpiringDocumentRecord {
  const ExpiringDocumentRecord({
    required this.id,
    required this.title,
    required this.docType,
    this.itemId,
    this.issuedAt,
    required this.expiresAt,
    required this.reminderDays,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String title;
  final ExpiringDocType docType;
  final int? itemId;
  final DateTime? issuedAt;
  final DateTime expiresAt;
  final int reminderDays;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
}
