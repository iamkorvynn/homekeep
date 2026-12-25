import '../models/due_status.dart';
import '../models/home_records.dart';
import 'date_utils.dart';

/// Pure calculations for warranty alert buckets, remaining days, and ring progress.
abstract final class WarrantyCalculator {
  static const int soonThresholdDays = 30;
  static const int quarterThresholdDays = 90;
  static const int fallbackWindowDays = 365;

  /// Days remaining until [expiryDate] (negative if already expired).
  static int? daysRemaining(DateTime? expiryDate, {DateTime? now}) {
    if (expiryDate == null) return null;
    return HomeDateUtils.daysBetween(now ?? DateTime.now(), expiryDate);
  }

  /// Classifies a warranty expiry date into alert buckets.
  static WarrantyStatus classify(DateTime? expiryDate, {DateTime? now}) {
    final days = daysRemaining(expiryDate, now: now);
    if (days == null) return WarrantyStatus.none;
    if (days < 0) return WarrantyStatus.expired;
    if (days <= soonThresholdDays) return WarrantyStatus.expiringSoon;
    if (days <= quarterThresholdDays) return WarrantyStatus.expiringQuarter;
    return WarrantyStatus.active;
  }

  /// Progress fraction (0.0 expired → 1.0 full warranty left) for the animated ring.
  static double progressFraction({
    DateTime? purchaseDate,
    DateTime? expiryDate,
    DateTime? now,
  }) {
    if (expiryDate == null) return 0.0;
    final ref = HomeDateUtils.dateOnly(now ?? DateTime.now());
    final expiry = HomeDateUtils.dateOnly(expiryDate);
    final remaining = HomeDateUtils.daysBetween(ref, expiry);
    if (remaining <= 0) return 0.0;

    int totalWindow = fallbackWindowDays;
    if (purchaseDate != null) {
      final start = HomeDateUtils.dateOnly(purchaseDate);
      final span = HomeDateUtils.daysBetween(start, expiry);
      if (span > 0) totalWindow = span;
    }
    return (remaining / totalWindow).clamp(0.0, 1.0);
  }

  /// Builds sorted warranty entries for items that have an expiry date.
  static List<WarrantyEntry> buildEntries(
    List<HomeItemRecord> items,
    List<RoomRecord> rooms, {
    DateTime? now,
    bool includeArchived = false,
  }) {
    final ref = now ?? DateTime.now();
    final roomMap = {for (final r in rooms) r.id: r};
    final entries = <WarrantyEntry>[];

    for (final item in items) {
      if (!includeArchived && item.isArchived) continue;
      final expiry = item.warrantyExpiryDate;
      if (expiry == null) continue;
      final days = HomeDateUtils.daysBetween(ref, expiry);
      entries.add(
        WarrantyEntry(
          item: item,
          room: item.roomId == null ? null : roomMap[item.roomId],
          expiryDate: HomeDateUtils.dateOnly(expiry),
          status: classify(expiry, now: ref),
          daysRemaining: days,
          progress: progressFraction(
            purchaseDate: item.purchaseDate,
            expiryDate: expiry,
            now: ref,
          ),
        ),
      );
    }

    entries.sort((a, b) {
      final cmp = a.expiryDate.compareTo(b.expiryDate);
      if (cmp != 0) return cmp;
      return a.item.name.toLowerCase().compareTo(b.item.name.toLowerCase());
    });
    return entries;
  }

  /// Groups warranty entries into ordered status buckets.
  static Map<WarrantyStatus, List<WarrantyEntry>> groupByStatus(
    List<WarrantyEntry> entries,
  ) {
    final grouped = <WarrantyStatus, List<WarrantyEntry>>{
      WarrantyStatus.expired: [],
      WarrantyStatus.expiringSoon: [],
      WarrantyStatus.expiringQuarter: [],
      WarrantyStatus.active: [],
    };
    for (final entry in entries) {
      if (entry.status == WarrantyStatus.none) continue;
      grouped[entry.status]!.add(entry);
    }
    return grouped;
  }

  /// Count of active items whose warranty expires in 0..30 days (inclusive).
  static int expiringSoonCount(List<HomeItemRecord> items, {DateTime? now}) {
    final ref = now ?? DateTime.now();
    var count = 0;
    for (final item in items) {
      if (item.isArchived) continue;
      if (classify(item.warrantyExpiryDate, now: ref) ==
          WarrantyStatus.expiringSoon) {
        count++;
      }
    }
    return count;
  }
}
