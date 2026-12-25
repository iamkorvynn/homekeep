import 'package:material_ui/material_ui.dart';

import '../data/project_repository.dart';
import '../domain/logic/project_calculator.dart';
import '../domain/models/project.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/empty_state.dart';
import '../widgets/home_illustrations.dart';
import '../widgets/module_widgets.dart';
import '../widgets/phosphor_shim.dart';

/// Renovation project planner with tasks, budgets, and progress.
class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final summaries = controller.projectSummaries;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('Projects'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showProjectForm(context),
        icon: const PhosphorIcon(PhosphorIconsBold.plus, size: 20),
        label: const Text('Project'),
      ),
      body: summaries.isEmpty
          ? EmptyState(
              kind: HomeIllustrationKind.emptyTasks,
              title: 'No projects planned',
              message: 'Plan a renovation with tasks, estimated and actual costs, a budget, and a target date — progress updates as you tick tasks off.',
              ctaLabel: 'Plan a project',
              onCta: () => _showProjectForm(context),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                HomeTheme.screenPadding,
                8,
                HomeTheme.screenPadding,
                104,
              ),
              children: [
                ModuleSummaryCard(
                  eyebrow: 'Open project commitment',
                  value: controller.formatMoney(
                    ProjectCalculator.totalCommittedOpen(summaries),
                  ),
                  subtitle:
                      '${summaries.where((s) => s.project.status.isOpen).length} open projects · ${ProjectCalculator.overdueTaskCount(controller.projectTasks, now: controller.now)} overdue tasks',
                  icon: PhosphorIconsRegular.hammer,
                ),
                const ModuleSectionHeader(title: 'Projects'),
                for (var i = 0; i < summaries.length; i++)
                  _projectCard(context, controller, summaries[i], i),
              ],
            ),
    );
  }

  Widget _projectCard(
    BuildContext context,
    HomeKeepController controller,
    ProjectSummary summary,
    int index,
  ) {
    final project = summary.project;
    final roomName = controller.roomById(project.roomId)?.name;
    final days = summary.daysToTarget(controller.now);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => Navigator.of(context).push(
          HomePageRoute(
            builder: (_) => ProjectDetailScreen(projectId: project.id),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      project.name,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                  StatusPill(
                    label: project.status.label,
                    color:
                        summary.isOverBudget ||
                            summary.isOverdue(controller.now)
                        ? HomeColors.rustText(context)
                        : project.status == ProjectStatus.completed
                        ? HomeColors.mossText(context)
                        : HomeColors.brassText(context),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${roomName ?? 'Whole home'} · ${summary.doneCount}/${summary.tasks.length} tasks · committed ${controller.formatMoney(summary.committedTotal)}${project.budget == null ? '' : ' of ${controller.formatMoney(project.budget!)}'}${days == null
                    ? ''
                    : days < 0
                    ? ' · ${-days} days past target'
                    : ' · $days days to target'}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 10),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: summary.progress),
                duration: const Duration(milliseconds: 650),
                curve: Curves.easeOutCubic,
                builder: (context, v, _) => LinearProgressIndicator(
                  value: v,
                  minHeight: 7,
                  borderRadius: BorderRadius.circular(999),
                  color: HomeColors.brass,
                  backgroundColor: Theme.of(context)
                      .colorScheme
                      .surfaceContainerHighest,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showProjectForm(
    BuildContext context, {
    ProjectRecord? existing,
  }) async {
    final controller = HomeKeepScope.of(context);
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final budgetCtrl = TextEditingController(
      text: existing?.budget?.toStringAsFixed(0) ?? '',
    );
    final notesCtrl = TextEditingController(text: existing?.notes ?? '');
    var status = existing?.status ?? ProjectStatus.planned;
    int? roomId = existing?.roomId;
    var startDate = existing?.startDate;
    var targetDate = existing?.targetDate;

    await showModuleFormSheet(
      context,
      title: existing == null ? 'New project' : 'Edit project',
      builder: (context, setSheetState) => Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ModuleTextField(
              controller: nameCtrl,
              label: 'Project name',
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Name is required' : null,
            ),
            ModuleChoiceChips<ProjectStatus>(
              options: ProjectStatus.values,
              selected: status,
              labelOf: (s) => s.label,
              onChanged: (s) => setSheetState(() => status = s),
            ),
            if (controller.rooms.isNotEmpty)
              DropdownButtonFormField<int?>(
                initialValue: roomId,
                decoration: const InputDecoration(labelText: 'Room (optional)'),
                items: [
                  const DropdownMenuItem(
                    value: null,
                    child: Text('Whole home'),
                  ),
                  for (final room in controller.rooms)
                    DropdownMenuItem(value: room.id, child: Text(room.name)),
                ],
                onChanged: (v) => setSheetState(() => roomId = v),
              ),
            const SizedBox(height: 14),
            ModuleTextField(
              controller: budgetCtrl,
              label: 'Budget (optional)',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: _optionalNumber,
            ),
            ModuleDateField(
              label: 'Start date',
              value: startDate,
              onChanged: (d) => setSheetState(() => startDate = d),
            ),
            ModuleDateField(
              label: 'Target date',
              value: targetDate,
              onChanged: (d) => setSheetState(() => targetDate = d),
            ),
            ModuleTextField(
              controller: notesCtrl,
              label: 'Notes (optional)',
              maxLines: 2,
            ),
            if (existing != null)
              TextButton.icon(
                onPressed: () async {
                  final ok = await confirmModuleDelete(
                    context,
                    title: 'Delete project?',
                    message:
                        '"${existing.name}" and its tasks will be removed.',
                  );
                  if (ok) {
                    await controller.deleteProject(existing.id);
                    if (context.mounted) Navigator.of(context).pop();
                  }
                },
                icon: const PhosphorIcon(PhosphorIconsRegular.trash, size: 18),
                label: const Text('Delete project'),
              ),
          ],
        ),
      ),
      onSave: () async {
        if (!(formKey.currentState?.validate() ?? false)) return false;
        final draft = ProjectDraft(
          name: nameCtrl.text,
          roomId: roomId,
          status: status,
          budget: double.tryParse(budgetCtrl.text),
          startDate: startDate,
          targetDate: targetDate,
          notes: notesCtrl.text,
        );
        if (existing == null) {
          await controller.createProject(draft);
        } else {
          await controller.updateProject(existing.id, draft);
        }
        return true;
      },
    );
  }

  static String? _optionalNumber(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    return double.tryParse(v) == null ? 'Enter a number' : null;
  }
}

/// Project detail: task checklist with costs and budget tracking.
class ProjectDetailScreen extends StatelessWidget {
  const ProjectDetailScreen({super.key, required this.projectId});

  final int projectId;

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final matches = controller.projects
        .where((p) => p.id == projectId)
        .toList();
    if (matches.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Project')),
        body: const ModuleError(message: 'This project no longer exists.'),
      );
    }
    final project = matches.first;
    final summary = ProjectCalculator.summarize(
      project,
      controller.projectTasks,
    );

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: Text(project.name),
        actions: [
          IconButton(
            tooltip: 'Edit project',
            icon: const PhosphorIcon(
              PhosphorIconsRegular.pencilSimple,
              size: 20,
            ),
            onPressed: () => const ProjectsScreen()._showProjectForm(
              context,
              existing: project,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showTaskForm(context, controller),
        icon: const PhosphorIcon(PhosphorIconsBold.plus, size: 20),
        label: const Text('Task'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          HomeTheme.screenPadding,
          8,
          HomeTheme.screenPadding,
          104,
        ),
        children: [
          ModuleSummaryCard(
            eyebrow: '${project.status.label} · progress',
            value: '${(summary.progress * 100).round()}%',
            subtitle:
                'Estimated ${controller.formatMoney(summary.estimatedTotal)} · actual ${controller.formatMoney(summary.actualTotal)} · committed ${controller.formatMoney(summary.committedTotal)}${project.budget == null ? '' : ' · budget ${controller.formatMoney(project.budget!)} (${summary.isOverBudget ? 'over' : '${controller.formatMoney(summary.budgetRemaining!)} left'})'}',
            icon: PhosphorIconsRegular.hammer,
            progress: summary.progress,
            progressColor: summary.isOverBudget
                ? HomeColors.rust
                : HomeColors.brass,
          ),
          const ModuleSectionHeader(title: 'Tasks'),
          if (summary.tasks.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Text(
                'No tasks yet. Break the project into steps with cost estimates.',
                textAlign: TextAlign.center,
              ),
            ),
          for (final task in summary.tasks)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: CheckboxListTile(
                value: task.isDone,
                onChanged: (v) =>
                    controller.setProjectTaskDone(task.id, done: v ?? false),
                title: Text(
                  task.title,
                  style: TextStyle(
                    decoration: task.isDone ? TextDecoration.lineThrough : null,
                  ),
                ),
                subtitle: Text(
                  '${task.estimatedCost == null ? '' : 'est ${controller.formatMoney(task.estimatedCost!)}'}${task.actualCost == null ? '' : ' · actual ${controller.formatMoney(task.actualCost!)}'}${task.dueDate == null ? '' : ' · due ${task.dueDate!.year}-${task.dueDate!.month.toString().padLeft(2, '0')}-${task.dueDate!.day.toString().padLeft(2, '0')}'}',
                ),
                secondary: IconButton(
                  tooltip: 'Edit task',
                  icon: const PhosphorIcon(
                    PhosphorIconsRegular.pencilSimple,
                    size: 18,
                  ),
                  onPressed: () =>
                      _showTaskForm(context, controller, existing: task),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _showTaskForm(
    BuildContext context,
    HomeKeepController controller, {
    ProjectTaskRecord? existing,
  }) async {
    final formKey = GlobalKey<FormState>();
    final titleCtrl = TextEditingController(text: existing?.title ?? '');
    final estimateCtrl = TextEditingController(
      text: existing?.estimatedCost?.toStringAsFixed(0) ?? '',
    );
    final actualCtrl = TextEditingController(
      text: existing?.actualCost?.toStringAsFixed(0) ?? '',
    );
    final notesCtrl = TextEditingController(text: existing?.notes ?? '');
    var dueDate = existing?.dueDate;
    var isDone = existing?.isDone ?? false;

    await showModuleFormSheet(
      context,
      title: existing == null ? 'New task' : 'Edit task',
      builder: (context, setSheetState) => Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ModuleTextField(
              controller: titleCtrl,
              label: 'Task title',
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Title is required' : null,
            ),
            ModuleTextField(
              controller: estimateCtrl,
              label: 'Estimated cost (optional)',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: ProjectsScreen._optionalNumber,
            ),
            ModuleTextField(
              controller: actualCtrl,
              label: 'Actual cost (optional)',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: ProjectsScreen._optionalNumber,
            ),
            ModuleDateField(
              label: 'Due date',
              value: dueDate,
              onChanged: (d) => setSheetState(() => dueDate = d),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Done'),
              value: isDone,
              onChanged: (v) => setSheetState(() => isDone = v),
            ),
            ModuleTextField(
              controller: notesCtrl,
              label: 'Notes (optional)',
              maxLines: 2,
            ),
            if (existing != null)
              TextButton.icon(
                onPressed: () async {
                  final ok = await confirmModuleDelete(
                    context,
                    title: 'Delete task?',
                    message: '"${existing.title}" will be removed.',
                  );
                  if (ok) {
                    await controller.deleteProjectTask(existing.id);
                    if (context.mounted) Navigator.of(context).pop();
                  }
                },
                icon: const PhosphorIcon(PhosphorIconsRegular.trash, size: 18),
                label: const Text('Delete task'),
              ),
          ],
        ),
      ),
      onSave: () async {
        if (!(formKey.currentState?.validate() ?? false)) return false;
        final draft = ProjectTaskDraft(
          projectId: projectId,
          title: titleCtrl.text,
          isDone: isDone,
          estimatedCost: double.tryParse(estimateCtrl.text),
          actualCost: double.tryParse(actualCtrl.text),
          dueDate: dueDate,
          notes: notesCtrl.text,
        );
        if (existing == null) {
          await controller.createProjectTask(draft);
        } else {
          await controller.updateProjectTask(existing.id, draft);
        }
        return true;
      },
    );
  }
}
