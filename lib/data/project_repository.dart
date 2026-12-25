import 'package:drift/drift.dart';

import '../domain/models/project.dart';
import 'homekeep_database.dart';
import 'homekeep_repository.dart';

/// Input payload for creating or updating a project.
class ProjectDraft {
  const ProjectDraft({
    required this.name,
    this.roomId,
    required this.status,
    this.budget,
    this.startDate,
    this.targetDate,
    this.notes,
  });

  final String name;
  final int? roomId;
  final ProjectStatus status;
  final double? budget;
  final DateTime? startDate;
  final DateTime? targetDate;
  final String? notes;
}

/// Input payload for a project task.
class ProjectTaskDraft {
  const ProjectTaskDraft({
    required this.projectId,
    required this.title,
    this.isDone = false,
    this.estimatedCost,
    this.actualCost,
    this.dueDate,
    this.notes,
  });

  final int projectId;
  final String title;
  final bool isDone;
  final double? estimatedCost;
  final double? actualCost;
  final DateTime? dueDate;
  final String? notes;
}

/// Project and project-task CRUD.
extension ProjectRepository on HomeKeepRepository {
  Stream<List<ProjectRecord>> watchProjects() =>
      (db.select(db.projects)..orderBy([(t) => OrderingTerm.asc(t.name)]))
          .watch()
          .map((rows) => rows.map(mapProjectRow).toList());

  Stream<List<ProjectTaskRecord>> watchProjectTasks() =>
      (db.select(db.projectTasks)..orderBy([
            (t) => OrderingTerm.asc(t.sortOrder),
            (t) => OrderingTerm.asc(t.id),
          ]))
          .watch()
          .map((rows) => rows.map(mapProjectTaskRow).toList());

  Future<int> createProject(ProjectDraft draft) {
    final now = nowForWrite;
    return db
        .into(db.projects)
        .insert(
          ProjectsCompanion.insert(
            name: draft.name.trim(),
            roomId: Value(draft.roomId),
            status: Value(draft.status.storageKey),
            budget: Value(draft.budget),
            startDate: Value(draft.startDate),
            targetDate: Value(draft.targetDate),
            notes: Value(_blankToNull(draft.notes)),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  Future<void> updateProject(int id, ProjectDraft draft) async {
    await (db.update(db.projects)..where((t) => t.id.equals(id))).write(
      ProjectsCompanion(
        name: Value(draft.name.trim()),
        roomId: Value(draft.roomId),
        status: Value(draft.status.storageKey),
        budget: Value(draft.budget),
        startDate: Value(draft.startDate),
        targetDate: Value(draft.targetDate),
        notes: Value(_blankToNull(draft.notes)),
        updatedAt: Value(nowForWrite),
      ),
    );
  }

  /// Deleting a project cascades to its tasks.
  Future<void> deleteProject(int id) async {
    await (db.delete(db.projects)..where((t) => t.id.equals(id))).go();
  }

  Future<int> createProjectTask(ProjectTaskDraft draft) async {
    final existing = await (db.select(
      db.projectTasks,
    )..where((t) => t.projectId.equals(draft.projectId))).get();
    return db
        .into(db.projectTasks)
        .insert(
          ProjectTasksCompanion.insert(
            projectId: draft.projectId,
            title: draft.title.trim(),
            isDone: Value(draft.isDone),
            estimatedCost: Value(draft.estimatedCost),
            actualCost: Value(draft.actualCost),
            dueDate: Value(draft.dueDate),
            sortOrder: Value(existing.length),
            notes: Value(_blankToNull(draft.notes)),
            createdAt: nowForWrite,
          ),
        );
  }

  Future<void> updateProjectTask(int id, ProjectTaskDraft draft) async {
    await (db.update(db.projectTasks)..where((t) => t.id.equals(id))).write(
      ProjectTasksCompanion(
        title: Value(draft.title.trim()),
        isDone: Value(draft.isDone),
        estimatedCost: Value(draft.estimatedCost),
        actualCost: Value(draft.actualCost),
        dueDate: Value(draft.dueDate),
        notes: Value(_blankToNull(draft.notes)),
      ),
    );
  }

  Future<void> setProjectTaskDone(int id, {required bool done}) async {
    await (db.update(db.projectTasks)..where((t) => t.id.equals(id))).write(
      ProjectTasksCompanion(isDone: Value(done)),
    );
  }

  Future<void> deleteProjectTask(int id) async {
    await (db.delete(db.projectTasks)..where((t) => t.id.equals(id))).go();
  }
}

String? _blankToNull(String? value) {
  final trimmed = value?.trim();
  return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
}

ProjectRecord mapProjectRow(Project row) => ProjectRecord(
  id: row.id,
  name: row.name,
  roomId: row.roomId,
  status: ProjectStatus.fromStorage(row.status),
  budget: row.budget,
  startDate: row.startDate,
  targetDate: row.targetDate,
  notes: row.notes,
  createdAt: row.createdAt,
  updatedAt: row.updatedAt,
);

ProjectTaskRecord mapProjectTaskRow(ProjectTask row) => ProjectTaskRecord(
  id: row.id,
  projectId: row.projectId,
  title: row.title,
  isDone: row.isDone,
  estimatedCost: row.estimatedCost,
  actualCost: row.actualCost,
  dueDate: row.dueDate,
  sortOrder: row.sortOrder,
  notes: row.notes,
  createdAt: row.createdAt,
);
