import 'package:material_ui/material_ui.dart';

import '../domain/logic/date_utils.dart';
import '../domain/models/due_status.dart';
import '../domain/models/home_records.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import 'animated_primitives.dart';
import 'phosphor_shim.dart';
import 'status_badges.dart';

/// Checklist row for a recurring maintenance task with animated completion
/// checkbox and quick-actions menu trigger.
class TaskRow extends StatefulWidget {
  const TaskRow({
    super.key,
    required this.taskView,
    required this.now,
    required this.onComplete,
    required this.onActions,
    this.onTap,
  });

  final ScheduledTaskView taskView;
  final DateTime now;
  final VoidCallback onComplete;
  final VoidCallback onActions;
  final VoidCallback? onTap;

  @override
  State<TaskRow> createState() => _TaskRowState();
}

class _TaskRowState extends State<TaskRow> {
  bool _animatingDone = false;

  void _handleComplete() {
    if (_animatingDone) return;
    setState(() => _animatingDone = true);
    Future<void>.delayed(const Duration(milliseconds: 220), () {
      if (mounted) {
        widget.onComplete();
        setState(() => _animatingDone = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final tv = widget.taskView;
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final accent = tv.status == DueStatus.overdue
        ? HomeColors.rust
        : HomeColors.moss;

    return BouncyPress(
      onTap: widget.onTap ?? widget.onActions,
      child: Container(
        padding: const EdgeInsets.fromLTRB(8, 10, 8, 10),
        decoration: HomeTheme.cardDecoration(context),
        child: Row(
          children: [
            AnimatedCheckCircle(
              checked: _animatingDone,
              onTap: _handleComplete,
              accentColor: accent,
              semanticLabel: 'Complete ${tv.task.title}',
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tv.task.title,
                    style: textTheme.titleSmall?.copyWith(
                      decoration: _animatingDone
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${tv.contextLabel} · ${HomeDateUtils.intervalLabel(tv.task.intervalDays)}',
                    style: textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            DueBadge(
              dueDate: tv.effectiveDueDate,
              status: tv.status,
              now: widget.now,
              compact: true,
            ),
            IconButton(
              onPressed: widget.onActions,
              tooltip: 'Task actions',
              icon: PhosphorIcon(
                PhosphorIconsRegular.dotsThreeVertical,
                size: 18,
                color: scheme.onSurfaceVariant,
              ),
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
      ),
    );
  }
}
