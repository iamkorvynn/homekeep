import '../models/expiring_document.dart';

/// Expiry status of a document.
enum ExpiryStatus {
  expired('Expired'),
  expiringSoon('Expiring soon'),
  active('Active');

  const ExpiryStatus(this.label);
  final String label;
}

/// Pure document-expiry analytics.
abstract final class DocumentExpiryCalculator {
  static int daysUntilExpiry(ExpiringDocumentRecord doc, DateTime now) =>
      DateTime(
        doc.expiresAt.year,
        doc.expiresAt.month,
        doc.expiresAt.day,
      ).difference(DateTime(now.year, now.month, now.day)).inDays;

  static ExpiryStatus statusOf(ExpiringDocumentRecord doc, DateTime now) {
    final days = daysUntilExpiry(doc, now);
    if (days < 0) return ExpiryStatus.expired;
    if (days <= doc.reminderDays) return ExpiryStatus.expiringSoon;
    return ExpiryStatus.active;
  }

  /// Soonest expiry first.
  static List<ExpiringDocumentRecord> sortedByExpiry(
    List<ExpiringDocumentRecord> docs,
  ) {
    return [...docs]..sort((a, b) => a.expiresAt.compareTo(b.expiresAt));
  }

  static Map<ExpiryStatus, List<ExpiringDocumentRecord>> groupByStatus(
    List<ExpiringDocumentRecord> docs,
    DateTime now,
  ) {
    final sorted = sortedByExpiry(docs);
    return {
      for (final status in ExpiryStatus.values)
        status: sorted.where((d) => statusOf(d, now) == status).toList(),
    };
  }

  static int attentionCount(List<ExpiringDocumentRecord> docs, DateTime now) =>
      docs.where((d) => statusOf(d, now) != ExpiryStatus.active).length;

  /// Documents expiring within [days] (including already expired).
  static List<ExpiringDocumentRecord> expiringWithin(
    List<ExpiringDocumentRecord> docs, {
    required DateTime now,
    int days = 90,
  }) {
    return sortedByExpiry(
      docs.where((d) => daysUntilExpiry(d, now) <= days).toList(),
    );
  }

  /// Validity length in days when an issue date is known.
  static int? validityDays(ExpiringDocumentRecord doc) {
    if (doc.issuedAt == null) return null;
    return doc.expiresAt.difference(doc.issuedAt!).inDays;
  }

  /// Fraction of validity remaining (0-1), null without issue date.
  static double? validityRemainingFraction(
    ExpiringDocumentRecord doc,
    DateTime now,
  ) {
    final total = validityDays(doc);
    if (total == null || total <= 0) return null;
    return (daysUntilExpiry(doc, now) / total).clamp(0.0, 1.0);
  }

  static ExpiringDocumentRecord? nextToExpire(
    List<ExpiringDocumentRecord> docs,
    DateTime now,
  ) {
    final upcoming = sortedByExpiry(docs)
        .where((d) => daysUntilExpiry(d, now) >= 0);
    return upcoming.isEmpty ? null : upcoming.first;
  }
}
