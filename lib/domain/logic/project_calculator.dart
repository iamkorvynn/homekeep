import '../models/project.dart';

/// Aggregated progress and cost summary for one project.
class ProjectSummary {
  const ProjectSummary({
    required this.project,
    required this.tasks,
    required this.doneCount,
    required this.estimatedTotal,
    required this.actualTotal,
    required this.committedTotal,
  });

  final ProjectRecord project;
  final List<ProjectTaskRecord> tasks;
  final int doneCount;
  final double estimatedTotal;

  /// Sum of recorded actual costs.
  final double actualTotal;

  /// Actual where known, estimate elsewhere — the projected final cost.
  final double committedTotal;

  double get progress => tasks.isEmpty ? 0 : doneCount / tasks.length;

  double? get budgetRemaining =>
      project.budget == null ? null : project.budget! - committedTotal;

  double? get budgetUtilization {
    final budget = project.budget;
    if (budget == null || budget <= 0) return null;
    return committedTotal / budget;
  }

  bool get isOverBudget =>
      project.budget != null && committedTotal > project.budget!;

  int? daysToTarget(DateTime now) {
    final target = project.targetDate;
    if (target == null) return null;
    return DateTime(
      target.year,
      target.month,
      target.day,
    ).difference(DateTime(now.year, now.month, now.day)).inDays;
  }

  bool isOverdue(DateTime now) {
    final days = daysToTarget(now);
    return days != null && days < 0 && project.status.isOpen;
  }
}

/// Pure project planning analytics.
abstract final class ProjectCalculator {
  static List<ProjectTaskRecord> tasksFor(
    int projectId,
    List<ProjectTaskRecord> tasks,
  ) {
    return tasks.where((t) => t.projectId == projectId).toList()..sort((a, b) {
      if (a.isDone != b.isDone) return a.isDone ? 1 : -1;
      final byOrder = a.sortOrder.compareTo(b.sortOrder);
      if (byOrder != 0) return byOrder;
      return a.id.compareTo(b.id);
    });
  }

  static ProjectSummary summarize(
    ProjectRecord project,
    List<ProjectTaskRecord> tasks,
  ) {
    final mine = tasksFor(project.id, tasks);
    return ProjectSummary(
      project: project,
      tasks: mine,
      doneCount: mine.where((t) => t.isDone).length,
      estimatedTotal: mine.fold(0.0, (s, t) => s + (t.estimatedCost ?? 0)),
      actualTotal: mine.fold(0.0, (s, t) => s + (t.actualCost ?? 0)),
      committedTotal: mine.fold(0.0, (s, t) => s + t.effectiveCost),
    );
  }

  /// Open projects first (active before planned), then by target date.
  static List<ProjectSummary> ranked(
    List<ProjectRecord> projects,
    List<ProjectTaskRecord> tasks,
  ) {
    int rank(ProjectStatus status) {
      switch (status) {
        case ProjectStatus.active:
          return 0;
        case ProjectStatus.planned:
          return 1;
        case ProjectStatus.onHold:
          return 2;
        case ProjectStatus.completed:
          return 3;
        case ProjectStatus.cancelled:
          return 4;
      }
    }

    return projects.map((p) => summarize(p, tasks)).toList()..sort((a, b) {
      final byRank = rank(a.project.status).compareTo(rank(b.project.status));
      if (byRank != 0) return byRank;
      final ad = a.project.targetDate;
      final bd = b.project.targetDate;
      if (ad == null && bd == null) {
        return a.project.name.compareTo(b.project.name);
      }
      if (ad == null) return 1;
      if (bd == null) return -1;
      return ad.compareTo(bd);
    });
  }

  static double totalCommittedOpen(List<ProjectSummary> summaries) => summaries
      .where((s) => s.project.status.isOpen)
      .fold(0.0, (sum, s) => sum + s.committedTotal);

  static int overdueTaskCount(
    List<ProjectTaskRecord> tasks, {
    required DateTime now,
  }) {
    return tasks
        .where(
          (t) =>
              !t.isDone &&
              t.dueDate != null &&
              t.dueDate!.isBefore(DateTime(now.year, now.month, now.day)),
        )
        .length;
  }
}
