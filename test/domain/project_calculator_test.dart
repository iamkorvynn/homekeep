import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/project_calculator.dart';
import 'package:homekeep/domain/models/project.dart';

ProjectRecord project({
  int id = 1,
  ProjectStatus status = ProjectStatus.active,
  double? budget,
  DateTime? targetDate,
}) => ProjectRecord(
  id: id,
  name: 'Project $id',
  status: status,
  budget: budget,
  targetDate: targetDate,
  createdAt: DateTime(2026, 1, 1),
  updatedAt: DateTime(2026, 1, 1),
);

ProjectTaskRecord task({
  int id = 1,
  int projectId = 1,
  bool done = false,
  double? estimate,
  double? actual,
  DateTime? due,
  int order = 0,
}) => ProjectTaskRecord(
  id: id,
  projectId: projectId,
  title: 'Task $id',
  isDone: done,
  estimatedCost: estimate,
  actualCost: actual,
  dueDate: due,
  sortOrder: order,
  createdAt: DateTime(2026, 1, 1),
);

void main() {
  final now = DateTime(2026, 6, 15);

  test('summary progress and committed cost', () {
    final summary = ProjectCalculator.summarize(project(budget: 1000), [
      task(id: 1, done: true, estimate: 400, actual: 450),
      task(id: 2, estimate: 300),
      task(id: 3, projectId: 2, estimate: 999),
    ]);
    expect(summary.tasks.length, 2);
    expect(summary.progress, 0.5);
    expect(summary.estimatedTotal, 700);
    expect(summary.actualTotal, 450);
    expect(summary.committedTotal, 750);
    expect(summary.budgetRemaining, 250);
    expect(summary.isOverBudget, isFalse);
  });

  test('over budget and overdue detection', () {
    final summary = ProjectCalculator.summarize(
      project(budget: 100, targetDate: DateTime(2026, 6, 1)),
      [task(estimate: 150)],
    );
    expect(summary.isOverBudget, isTrue);
    expect(summary.daysToTarget(now), -14);
    expect(summary.isOverdue(now), isTrue);
  });

  test('ranking puts active first, completed last', () {
    final ranked = ProjectCalculator.ranked([
      project(id: 1, status: ProjectStatus.completed),
      project(id: 2, status: ProjectStatus.planned),
      project(id: 3, status: ProjectStatus.active),
    ], const []);
    expect(ranked.map((s) => s.project.id), [3, 2, 1]);
  });

  test('overdue task count excludes done', () {
    expect(
      ProjectCalculator.overdueTaskCount([
        task(id: 1, due: DateTime(2026, 6, 1)),
        task(id: 2, done: true, due: DateTime(2026, 6, 1)),
        task(id: 3, due: DateTime(2026, 7, 1)),
      ], now: now),
      1,
    );
  });

  test('tasks sort open first by order', () {
    final tasks = ProjectCalculator.tasksFor(1, [
      task(id: 1, done: true, order: 0),
      task(id: 2, order: 2),
      task(id: 3, order: 1),
    ]);
    expect(tasks.map((t) => t.id), [3, 2, 1]);
  });
}
