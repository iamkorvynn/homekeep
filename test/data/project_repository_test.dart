import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/data/homekeep_database.dart';
import 'package:homekeep/data/homekeep_repository.dart';
import 'package:homekeep/data/project_repository.dart';
import 'package:homekeep/domain/models/project.dart';

void main() {
  late HomeKeepDatabase db;
  late HomeKeepRepository repo;

  setUp(() {
    db = HomeKeepDatabase.inMemory();
    repo = HomeKeepRepository(db, clock: () => DateTime(2026, 6, 15));
  });
  tearDown(() async => db.close());

  test('project and task round trip with cascade', () async {
    expect(await repo.watchProjects().first, isEmpty);
    final projectId = await repo.createProject(
      const ProjectDraft(
        name: 'Bathroom refresh',
        status: ProjectStatus.active,
        budget: 5000,
      ),
    );
    final taskId = await repo.createProjectTask(
      ProjectTaskDraft(
        projectId: projectId,
        title: 'Retile shower',
        estimatedCost: 1800,
      ),
    );
    await repo.createProjectTask(
      ProjectTaskDraft(projectId: projectId, title: 'Paint'),
    );
    var tasks = await repo.watchProjectTasks().first;
    expect(tasks.length, 2);
    expect(tasks.map((t) => t.sortOrder), [0, 1]);

    await repo.setProjectTaskDone(taskId, done: true);
    tasks = await repo.watchProjectTasks().first;
    expect(tasks.firstWhere((t) => t.id == taskId).isDone, isTrue);

    await repo.deleteProject(projectId);
    expect(await repo.watchProjects().first, isEmpty);
    expect(await repo.watchProjectTasks().first, isEmpty);
  });
}
