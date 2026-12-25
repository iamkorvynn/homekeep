import 'package:material_ui/material_ui.dart';

import '../domain/models/due_status.dart';
import '../domain/models/home_records.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/empty_state.dart';
import '../widgets/home_illustrations.dart';
import '../widgets/phosphor_shim.dart';
import '../widgets/task_row.dart';
import 'form_sheets.dart';
import 'item_detail_screen.dart';

/// Grouped maintenance checklist across all active items, rooms, and whole home.
class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  Future<void> _completeWithUndo(
    BuildContext context,
    ScheduledTaskView tv,
  ) async {
    final controller = HomeKeepScope.of(context);
    final logId = await controller.completeTask(taskId: tv.task.id);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Completed "${tv.task.title}".'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => controller.undoServiceLog(logId),
          ),
        ),
      );
  }

  Future<void> _skipWithUndo(
    BuildContext context,
    ScheduledTaskView tv,
  ) async {
    final controller = HomeKeepScope.of(context);
    final logId = await controller.skipTask(taskId: tv.task.id);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Skipped "${tv.task.title}".'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => controller.undoServiceLog(logId),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final allTasks = controller.activeTasks;
    final grouped = controller.groupedActiveTasks;
    final now = controller.now;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('Tasks'),
        actions: [
          IconButton(
            tooltip: 'Add task',
            onPressed: () => showTaskFormSheet(context),
            icon: const PhosphorIcon(PhosphorIconsBold.plus, size: 22),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: allTasks.isEmpty
          ? EmptyState(
              kind: HomeIllustrationKind.emptyTasks,
              title: 'No tasks scheduled',
              message:
                  'Add recurring reminders for filters, inspections, gutters, or appliance upkeep.',
              ctaLabel: 'Add your first task',
              onCta: () => showTaskFormSheet(context),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                HomeTheme.screenPadding,
                8,
                HomeTheme.screenPadding,
                104,
              ),
              children: [
                for (final status in const [
                  DueStatus.overdue,
                  DueStatus.dueToday,
                  DueStatus.upcoming,
                ])
                  if (grouped[status]!.isNotEmpty) ...[
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10, top: 6),
                      child: Row(
                        children: [
                          Text(
                            status.label.toUpperCase(),
                            style: textTheme.labelMedium?.copyWith(
                              color: status == DueStatus.overdue
                                  ? HomeColors.rustText(context)
                                  : status == DueStatus.dueToday
                                      ? HomeColors.brassText(context)
                                      : HomeColors.mossText(context),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${grouped[status]!.length}',
                            style: textTheme.labelMedium,
                          ),
                        ],
                      ),
                    ),
                    for (var i = 0; i < grouped[status]!.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: FadeSlideEntrance(
                          delay: Duration(milliseconds: (i.clamp(0, 6)) * 35),
                          child: TaskRow(
                            taskView: grouped[status]![i],
                            now: now,
                            onComplete: () => _completeWithUndo(
                              context,
                              grouped[status]![i],
                            ),
                            onActions: () => showTaskActionsSheet(
                              context,
                              grouped[status]![i],
                              onCompleteWithUndo: () => _completeWithUndo(
                                context,
                                grouped[status]![i],
                              ),
                              onSkipWithUndo: () => _skipWithUndo(
                                context,
                                grouped[status]![i],
                              ),
                            ),
                            onTap: grouped[status]![i].item == null
                                ? null
                                : () => Navigator.of(context).push(
                                      HomePageRoute(
                                        builder: (_) => ItemDetailScreen(
                                          itemId: grouped[status]![i].item!.id,
                                        ),
                                      ),
                                    ),
                          ),
                        ),
                      ),
                    const SizedBox(height: 10),
                  ],
              ],
            ),
    );
  }
}
