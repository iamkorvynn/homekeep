import '../models/app_preferences.dart';

/// One line in the daily reminder digest.
class DigestEntry {
  const DigestEntry({
    required this.category,
    required this.title,
    required this.detail,
    required this.urgency,
  });

  /// Grouping label, e.g. Tasks, Safety, Documents.
  final String category;
  final String title;
  final String detail;

  /// 0 = most urgent. Entries sort ascending.
  final int urgency;
}

/// Built digest ready to display or schedule.
class ReminderDigest {
  const ReminderDigest({
    required this.entries,
    required this.generatedAt,
    required this.suppressedByQuietHours,
    required this.nextDeliveryAt,
  });

  final List<DigestEntry> entries;
  final DateTime generatedAt;
  final bool suppressedByQuietHours;
  final DateTime nextDeliveryAt;

  bool get isEmpty => entries.isEmpty;
  int get totalCount => entries.length;

  Map<String, List<DigestEntry>> get grouped {
    final result = <String, List<DigestEntry>>{};
    for (final entry in entries) {
      result.putIfAbsent(entry.category, () => []).add(entry);
    }
    return result;
  }

  /// Plain-text digest, suitable for a notification body or sharing.
  String toPlainText() {
    if (entries.isEmpty) return 'HomeKeep: nothing needs attention today.';
    final lines = ['HomeKeep daily digest (${entries.length})'];
    grouped.forEach((category, group) {
      lines.add('');
      lines.add(category);
      for (final entry in group) {
        lines.add('- ${entry.title}: ${entry.detail}');
      }
    });
    return lines.join('\n');
  }
}

/// Quiet-hours and digest scheduling logic.
abstract final class ReminderScheduler {
  /// True when [time]'s hour falls inside the quiet window. Windows may
  /// wrap past midnight (e.g. 22 -> 7). Equal start/end disables quiet.
  static bool isQuietAt(DateTime time, UserPreferences prefs) {
    final start = prefs.quietStartHour;
    final end = prefs.quietEndHour;
    if (start == end) return false;
    final hour = time.hour;
    if (start < end) return hour >= start && hour < end;
    return hour >= start || hour < end;
  }

  /// Next time a digest may be delivered at/after [now]: today's digest
  /// hour if still ahead and not quiet, otherwise the next valid slot.
  static DateTime nextDelivery(DateTime now, UserPreferences prefs) {
    var candidate = DateTime(now.year, now.month, now.day, prefs.digestHour);
    if (!candidate.isAfter(now)) {
      candidate = candidate.add(const Duration(days: 1));
    }
    // Advance hour by hour out of quiet windows (bounded for safety).
    var guard = 0;
    while (isQuietAt(candidate, prefs) && guard < 48) {
      candidate = candidate.add(const Duration(hours: 1));
      guard++;
    }
    return candidate;
  }

  static String formatHour(int hour) {
    final h = hour % 24;
    final suffix = h < 12 ? 'AM' : 'PM';
    final display = h % 12 == 0 ? 12 : h % 12;
    return '$display $suffix';
  }
}

/// Builds a digest from already-derived counts and titles, keeping this
/// logic pure and testable without the database.
abstract final class DigestBuilder {
  static ReminderDigest build({
    required DateTime now,
    required UserPreferences prefs,
    required List<String> overdueTasks,
    required List<String> dueTodayTasks,
    required List<String> warrantiesExpiringSoon,
    required List<String> safetyAttention,
    required List<String> documentsAttention,
    required List<String> staleClaims,
    required List<String> lowStock,
    required List<String> overBudget,
  }) {
    final entries = <DigestEntry>[];
    void addAll(
      String category,
      List<String> titles,
      String detail,
      int urgency,
    ) {
      for (final title in titles) {
        entries.add(
          DigestEntry(
            category: category,
            title: title,
            detail: detail,
            urgency: urgency,
          ),
        );
      }
    }

    addAll('Safety', safetyAttention, 'needs a safety check', 0);
    addAll('Tasks', overdueTasks, 'overdue', 1);
    addAll('Tasks', dueTodayTasks, 'due today', 2);
    addAll('Documents', documentsAttention, 'expiring or expired', 3);
    addAll('Warranties', warrantiesExpiringSoon, 'expiring soon', 4);
    addAll('Claims', staleClaims, 'open a while — follow up', 5);
    addAll('Budgets', overBudget, 'over monthly budget', 6);
    addAll('Consumables', lowStock, 'low stock', 7);

    entries.sort((a, b) {
      final byUrgency = a.urgency.compareTo(b.urgency);
      if (byUrgency != 0) return byUrgency;
      return a.title.compareTo(b.title);
    });

    return ReminderDigest(
      entries: entries,
      generatedAt: now,
      suppressedByQuietHours: ReminderScheduler.isQuietAt(now, prefs),
      nextDeliveryAt: ReminderScheduler.nextDelivery(now, prefs),
    );
  }
}
