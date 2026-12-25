import '../models/due_status.dart';
import '../models/home_records.dart';
import 'date_utils.dart';
import 'warranty_calculator.dart';

/// Bucket item for the upcoming-tasks animated bar chart.
class UpcomingBucket {
  const UpcomingBucket({
    required this.label,
    required this.count,
    required this.isOverdue,
    required this.isToday,
  });

  final String label;
  final int count;
  final bool isOverdue;
  final bool isToday;
}

/// Pure scheduling, due-status, snooze/skip, and summary calculations.
abstract final class ScheduleCalculator {
  /// Classifies an effective due date into overdue / dueToday / upcoming.
  static DueStatus classifyDueStatus(DateTime effectiveDueAt, {DateTime? now}) {
    final diff = HomeDateUtils.daysBetween(now ?? DateTime.now(), effectiveDueAt);
    if (diff < 0) return DueStatus.overdue;
    if (diff == 0) return DueStatus.dueToday;
    return DueStatus.upcoming;
  }

  /// Computes the next due date after completing a task on [completedAt].
  static DateTime nextDueAfterComplete({
    required DateTime completedAt,
    required int intervalDays,
  }) {
    final safeInterval = intervalDays < 1 ? 1 : intervalDays;
    return HomeDateUtils.addDays(completedAt, safeInterval);
  }

  /// Computes the next due date after skipping a scheduled occurrence.
  /// Always advances into the future relative to [now] if the task was overdue.
  static DateTime nextDueAfterSkip({
    required DateTime currentDueAt,
    required int intervalDays,
    required DateTime now,
  }) {
    final safeInterval = intervalDays < 1 ? 1 : intervalDays;
    final base = currentDueAt.isAfter(now) ? currentDueAt : now;
    return HomeDateUtils.addDays(base, safeInterval);
  }

  /// Computes a snooze target date shifted forward by [days] from the later of
  /// [currentDueAt] and [now].
  static DateTime snoozeUntil({
    required DateTime currentDueAt,
    required int days,
    required DateTime now,
  }) {
    final safeDays = days < 1 ? 1 : days;
    final base = currentDueAt.isAfter(now) ? currentDueAt : now;
    return HomeDateUtils.addDays(base, safeDays);
  }

  /// Builds sorted active task views, skipping disabled tasks and tasks tied to
  /// archived items.
  static List<ScheduledTaskView> allActiveTasks(
    List<HomeItemRecord> items,
    List<RoomRecord> rooms,
    List<MaintenanceTaskRecord> tasks, {
    DateTime? now,
  }) {
    final ref = now ?? DateTime.now();
    final itemMap = {for (final i in items) i.id: i};
    final roomMap = {for (final r in rooms) r.id: r};
    final views = <ScheduledTaskView>[];

    for (final task in tasks) {
      if (!task.isEnabled) continue;
      HomeItemRecord? item;
      if (task.itemId != null) {
        item = itemMap[task.itemId];
        if (item == null || item.isArchived) continue;
      }
      final roomId = task.roomId ?? item?.roomId;
      final room = roomId == null ? null : roomMap[roomId];
      final effectiveDue = HomeDateUtils.dateOnly(task.effectiveDueAt);
      final diff = HomeDateUtils.daysBetween(ref, effectiveDue);
      views.add(
        ScheduledTaskView(
          task: task,
          item: item,
          room: room,
          effectiveDueDate: effectiveDue,
          status: classifyDueStatus(effectiveDue, now: ref),
          daysFromToday: diff,
        ),
      );
    }

    views.sort((a, b) {
      final cmp = a.effectiveDueDate.compareTo(b.effectiveDueDate);
      if (cmp != 0) return cmp;
      return a.task.title.toLowerCase().compareTo(b.task.title.toLowerCase());
    });
    return views;
  }

  /// Groups active tasks into overdue / dueToday / upcoming lists.
  static Map<DueStatus, List<ScheduledTaskView>> groupByStatus(
    List<ScheduledTaskView> tasks,
  ) {
    final grouped = <DueStatus, List<ScheduledTaskView>>{
      DueStatus.overdue: [],
      DueStatus.dueToday: [],
      DueStatus.upcoming: [],
    };
    for (final task in tasks) {
      grouped[task.status]!.add(task);
    }
    return grouped;
  }

  /// Builds time-horizon buckets for the upcoming tasks chart.
  static List<UpcomingBucket> upcomingBuckets(List<ScheduledTaskView> tasks) {
    var overdue = 0;
    var today = 0;
    var week = 0;
    var month = 0;
    var quarter = 0;

    for (final t in tasks) {
      final d = t.daysFromToday;
      if (d < 0) {
        overdue++;
      } else if (d == 0) {
        today++;
      } else if (d <= 7) {
        week++;
      } else if (d <= 30) {
        month++;
      } else if (d <= 90) {
        quarter++;
      }
    }

    return [
      UpcomingBucket(label: 'Late', count: overdue, isOverdue: true, isToday: false),
      UpcomingBucket(label: 'Today', count: today, isOverdue: false, isToday: true),
      UpcomingBucket(label: '1–7d', count: week, isOverdue: false, isToday: false),
      UpcomingBucket(label: '8–30d', count: month, isOverdue: false, isToday: false),
      UpcomingBucket(label: '31–90d', count: quarter, isOverdue: false, isToday: false),
    ];
  }

  /// Computes a rich summary for a single item.
  static ItemWithSummary summarizeItem(
    HomeItemRecord item,
    List<RoomRecord> rooms,
    List<MaintenanceTaskRecord> tasks,
    List<ServiceLogRecord> logs,
    List<ItemDocumentRecord> documents, {
    DateTime? now,
  }) {
    final ref = now ?? DateTime.now();
    RoomRecord? room;
    if (item.roomId != null) {
      for (final r in rooms) {
        if (r.id == item.roomId) {
          room = r;
          break;
        }
      }
    }

    final itemTasks = tasks.where((t) => t.itemId == item.id && t.isEnabled).toList();
    DateTime? nextDue;
    var overdueCount = 0;
    var dueTodayCount = 0;

    for (final task in itemTasks) {
      final eff = HomeDateUtils.dateOnly(task.effectiveDueAt);
      if (nextDue == null || eff.isBefore(nextDue)) {
        nextDue = eff;
      }
      final status = classifyDueStatus(eff, now: ref);
      if (status == DueStatus.overdue) overdueCount++;
      if (status == DueStatus.dueToday) dueTodayCount++;
    }

    final itemLogs = logs.where((l) => l.itemId == item.id && !l.wasSkipped).toList();
    DateTime? lastService;
    var totalSpend = 0.0;
    for (final log in itemLogs) {
      if (lastService == null || log.performedAt.isAfter(lastService)) {
        lastService = log.performedAt;
      }
      if (log.cost != null && log.cost! > 0) {
        totalSpend += log.cost!;
      }
    }

    final docCount = documents.where((d) => d.itemId == item.id).length;

    return ItemWithSummary(
      item: item,
      room: room,
      nextDueAt: nextDue,
      nextDueStatus: nextDue == null ? null : classifyDueStatus(nextDue, now: ref),
      overdueTaskCount: overdueCount,
      dueTodayTaskCount: dueTodayCount,
      taskCount: itemTasks.length,
      warrantyStatus: WarrantyCalculator.classify(item.warrantyExpiryDate, now: ref),
      warrantyDaysRemaining:
          WarrantyCalculator.daysRemaining(item.warrantyExpiryDate, now: ref),
      warrantyProgress: WarrantyCalculator.progressFraction(
        purchaseDate: item.purchaseDate,
        expiryDate: item.warrantyExpiryDate,
        now: ref,
      ),
      lastServiceDate: lastService,
      totalServiceSpend: totalSpend,
      documentCount: docCount,
    );
  }

  /// Computes a summary for each room.
  static RoomWithSummary summarizeRoom(
    RoomRecord room,
    List<HomeItemRecord> items,
    List<ScheduledTaskView> activeTasks,
  ) {
    final roomItems = items.where((i) => i.roomId == room.id).toList();
    final activeCount = roomItems.where((i) => !i.isArchived).length;
    final archivedCount = roomItems.where((i) => i.isArchived).length;

    final roomTasks = activeTasks.where((t) => t.room?.id == room.id).toList();
    var overdueCount = 0;
    var dueTodayCount = 0;
    DateTime? nextDue;
    for (final t in roomTasks) {
      if (t.status == DueStatus.overdue) overdueCount++;
      if (t.status == DueStatus.dueToday) dueTodayCount++;
      if (nextDue == null || t.effectiveDueDate.isBefore(nextDue)) {
        nextDue = t.effectiveDueDate;
      }
    }

    return RoomWithSummary(
      room: room,
      activeItemCount: activeCount,
      archivedItemCount: archivedCount,
      overdueTaskCount: overdueCount,
      dueTodayTaskCount: dueTodayCount,
      nextDueAt: nextDue,
    );
  }
}
