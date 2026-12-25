import '../models/safety_check.dart';

/// Safety status of a device.
enum SafetyStatus {
  expired('Expired'),
  overdue('Test overdue'),
  dueSoon('Due soon'),
  ok('OK'),
  neverChecked('Never checked');

  const SafetyStatus(this.label);
  final String label;

  bool get needsAttention => this != SafetyStatus.ok;
}

/// Pure safety schedule analytics.
abstract final class SafetyCalculator {
  static int _daysBetween(DateTime from, DateTime to) => DateTime(
    to.year,
    to.month,
    to.day,
  ).difference(DateTime(from.year, from.month, from.day)).inDays;

  static SafetyStatus statusOf(
    SafetyCheckRecord check, {
    required DateTime now,
    int dueSoonDays = 7,
  }) {
    if (check.expiresAt != null && _daysBetween(now, check.expiresAt!) < 0) {
      return SafetyStatus.expired;
    }
    if (check.lastCheckedAt == null) return SafetyStatus.neverChecked;
    final dueIn = _daysBetween(now, check.nextDueAt!);
    if (dueIn < 0) return SafetyStatus.overdue;
    if (dueIn <= dueSoonDays) return SafetyStatus.dueSoon;
    return SafetyStatus.ok;
  }

  static int? daysUntilDue(SafetyCheckRecord check, DateTime now) {
    final due = check.nextDueAt;
    if (due == null) return null;
    return _daysBetween(now, due);
  }

  static int? daysUntilExpiry(SafetyCheckRecord check, DateTime now) {
    if (check.expiresAt == null) return null;
    return _daysBetween(now, check.expiresAt!);
  }

  /// Most urgent first: expired, never checked, overdue, due soon, OK.
  static List<SafetyCheckRecord> sortedByUrgency(
    List<SafetyCheckRecord> checks, {
    required DateTime now,
  }) {
    int rank(SafetyCheckRecord c) {
      switch (statusOf(c, now: now)) {
        case SafetyStatus.expired:
          return 0;
        case SafetyStatus.neverChecked:
          return 1;
        case SafetyStatus.overdue:
          return 2;
        case SafetyStatus.dueSoon:
          return 3;
        case SafetyStatus.ok:
          return 4;
      }
    }

    return [...checks]..sort((a, b) {
      final byRank = rank(a).compareTo(rank(b));
      if (byRank != 0) return byRank;
      final ad = daysUntilDue(a, now) ?? -9999;
      final bd = daysUntilDue(b, now) ?? -9999;
      return ad.compareTo(bd);
    });
  }

  static int attentionCount(
    List<SafetyCheckRecord> checks, {
    required DateTime now,
  }) => checks.where((c) => statusOf(c, now: now).needsAttention).length;

  static Map<SafetyStatus, int> statusCounts(
    List<SafetyCheckRecord> checks, {
    required DateTime now,
  }) {
    return {
      for (final status in SafetyStatus.values)
        status: checks.where((c) => statusOf(c, now: now) == status).length,
    };
  }

  /// Share of devices currently OK (0-1), null when none tracked.
  static double? complianceRate(
    List<SafetyCheckRecord> checks, {
    required DateTime now,
  }) {
    if (checks.isEmpty) return null;
    final ok = checks
        .where((c) => statusOf(c, now: now) == SafetyStatus.ok)
        .length;
    return ok / checks.length;
  }
}
