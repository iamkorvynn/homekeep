/// Lifecycle status of a renovation project.
enum ProjectStatus {
  planned('planned', 'Planned'),
  active('active', 'Active'),
  onHold('on_hold', 'On hold'),
  completed('completed', 'Completed'),
  cancelled('cancelled', 'Cancelled');

  const ProjectStatus(this.storageKey, this.label);
  final String storageKey;
  final String label;

  bool get isOpen =>
      this == ProjectStatus.planned ||
      this == ProjectStatus.active ||
      this == ProjectStatus.onHold;

  static ProjectStatus fromStorage(String? value) {
    for (final status in ProjectStatus.values) {
      if (status.storageKey == value) return status;
    }
    return ProjectStatus.planned;
  }
}

/// Immutable renovation / improvement project.
class ProjectRecord {
  const ProjectRecord({
    required this.id,
    required this.name,
    this.roomId,
    required this.status,
    this.budget,
    this.startDate,
    this.targetDate,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String name;
  final int? roomId;
  final ProjectStatus status;
  final double? budget;
  final DateTime? startDate;
  final DateTime? targetDate;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
}

/// One task inside a project with estimated and actual cost.
class ProjectTaskRecord {
  const ProjectTaskRecord({
    required this.id,
    required this.projectId,
    required this.title,
    required this.isDone,
    this.estimatedCost,
    this.actualCost,
    this.dueDate,
    required this.sortOrder,
    this.notes,
    required this.createdAt,
  });

  final int id;
  final int projectId;
  final String title;
  final bool isDone;
  final double? estimatedCost;
  final double? actualCost;
  final DateTime? dueDate;
  final int sortOrder;
  final String? notes;
  final DateTime createdAt;

  /// Best-known cost: actual when recorded, else estimate.
  double get effectiveCost => actualCost ?? estimatedCost ?? 0;
}
