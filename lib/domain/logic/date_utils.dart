/// Calendar-date helpers avoiding DST off-by-one drift.
abstract final class HomeDateUtils {
  static const List<String> _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  /// Returns a midnight local [DateTime] for calendar comparisons.
  static DateTime dateOnly(DateTime value) =>
      DateTime(value.year, value.month, value.day);

  /// Adds calendar [days] safely across DST boundaries.
  static DateTime addDays(DateTime date, int days) =>
      DateTime(date.year, date.month, date.day + days);

  /// True if [a] and [b] fall on the same local calendar day.
  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// Whole calendar days from [from] to [to] (positive if [to] is later).
  static int daysBetween(DateTime from, DateTime to) {
    final a = DateTime.utc(from.year, from.month, from.day);
    final b = DateTime.utc(to.year, to.month, to.day);
    return b.difference(a).inDays;
  }

  /// First day of the month containing [value].
  static DateTime monthStart(DateTime value) =>
      DateTime(value.year, value.month, 1);

  /// Formats e.g. `26 Dec` (or `26 Dec 2026` when [includeYear] is true).
  static String formatShort(DateTime value, {bool includeYear = false}) {
    final d = dateOnly(value);
    final base = '${d.day} ${_months[d.month - 1]}';
    return includeYear ? '$base ${d.year}' : base;
  }

  /// Formats e.g. `2026-12-26` for compact/accessible labels.
  static String formatIsoDate(DateTime value) {
    final d = dateOnly(value);
    final y = d.year.toString().padLeft(4, '0');
    final m = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return '$y-$m-$day';
  }

  /// Human-friendly age label from [purchaseDate] to [now].
  static String ageLabel(DateTime? purchaseDate, {DateTime? now}) {
    if (purchaseDate == null) return '—';
    final ref = dateOnly(now ?? DateTime.now());
    final start = dateOnly(purchaseDate);
    if (start.isAfter(ref)) return 'New';

    final days = daysBetween(start, ref);
    if (days < 30) return days <= 1 ? '${days}d' : '${days}d';
    if (days < 365) {
      final months = days ~/ 30;
      return '${months}mo';
    }
    final years = days ~/ 365;
    final remMonths = (days % 365) ~/ 30;
    if (remMonths == 0) return '${years}y';
    return '${years}y ${remMonths}m';
  }

  /// Relative label for due dates relative to [now].
  static String relativeDueLabel(DateTime dueDate, {DateTime? now}) {
    final diff = daysBetween(now ?? DateTime.now(), dueDate);
    if (diff < -1) return '${-diff}d overdue';
    if (diff == -1) return '1d overdue';
    if (diff == 0) return 'Due today';
    if (diff == 1) return 'Tomorrow';
    if (diff < 14) return 'In ${diff}d';
    if (diff < 60) return 'In ${(diff / 7).round()}w';
    return formatShort(dueDate, includeYear: dueDate.year != (now ?? DateTime.now()).year);
  }

  /// Human-friendly warranty remaining label.
  static String warrantyDaysLabel(DateTime? expiryDate, {DateTime? now}) {
    if (expiryDate == null) return 'None';
    final diff = daysBetween(now ?? DateTime.now(), expiryDate);
    if (diff < 0) return '${-diff}d ago';
    if (diff == 0) return 'Today';
    if (diff == 1) return '1 day';
    if (diff < 60) return '$diff days';
    if (diff < 730) {
      final months = (diff / 30.4).round();
      return '${months}mo';
    }
    final years = diff ~/ 365;
    return '${years}y';
  }

  /// Human-friendly recurrence interval label.
  static String intervalLabel(int intervalDays) {
    if (intervalDays <= 1) return 'Daily';
    if (intervalDays == 7) return 'Weekly';
    if (intervalDays == 14) return 'Every 2 weeks';
    if (intervalDays == 30) return 'Monthly';
    if (intervalDays == 60) return 'Every 2 months';
    if (intervalDays == 90) return 'Quarterly';
    if (intervalDays == 180) return 'Every 6 months';
    if (intervalDays == 365) return 'Yearly';
    if (intervalDays % 365 == 0) return 'Every ${intervalDays ~/ 365} yrs';
    if (intervalDays % 30 == 0) return 'Every ${intervalDays ~/ 30} mos';
    if (intervalDays % 7 == 0) return 'Every ${intervalDays ~/ 7} wks';
    return 'Every $intervalDays days';
  }

  /// Friendly greeting based on local hour.
  static String greeting(DateTime now) {
    final hour = now.hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }
}
