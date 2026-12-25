import 'package:material_ui/material_ui.dart';

import '../domain/logic/date_utils.dart';
import '../domain/models/home_records.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/charts.dart';
import '../widgets/empty_state.dart';
import '../widgets/home_icons.dart';
import '../widgets/home_illustrations.dart';
import '../widgets/phosphor_shim.dart';
import '../widgets/stat_tile.dart';
import '../widgets/task_row.dart';
import 'add_edit_item_screen.dart';
import 'form_sheets.dart';
import 'item_detail_screen.dart';
import 'rooms_screen.dart';
import 'insights_hub_screen.dart';
import 'settings_screen.dart';

/// Home dashboard with animated counters, urgent tasks first, upcoming chart,
/// and spend-by-category chart.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onOpenTab,
    required this.onOpenRoomItems,
  });

  final void Function(int index) onOpenTab;
  final void Function(int roomId) onOpenRoomItems;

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

  Future<void> _skipWithUndo(BuildContext context, ScheduledTaskView tv) async {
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
    final now = controller.now;
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    final items = controller.activeItems;
    final rooms = controller.roomSummaries;
    final urgent = controller.urgentTasks;
    final upcoming = controller.activeTasks
        .where((t) => !t.status.isActionable)
        .toList();
    final stats = controller.statsSummary();
    final buckets = controller.upcomingTaskBuckets;

    final isCompletelyEmpty =
        items.isEmpty &&
        controller.rooms.isEmpty &&
        controller.tasks.isEmpty &&
        controller.serviceLogs.isEmpty;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              HomeDateUtils.greeting(now),
              style: textTheme.labelMedium?.copyWith(
                color: HomeColors.brassText(context),
              ),
            ),
            Text('HomeKeep', style: textTheme.headlineMedium),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Rooms & areas',
            onPressed: () => Navigator.of(context).push(
              HomePageRoute(
                builder: (_) => RoomsScreen(
                  onOpenRoomItems: (roomId) {
                    Navigator.of(context).pop();
                    onOpenRoomItems(roomId);
                  },
                ),
              ),
            ),
            icon: const PhosphorIcon(PhosphorIconsRegular.door, size: 22),
          ),
          IconButton(
            tooltip: 'Insights & more',
            onPressed: () => Navigator.of(context)
                .push(HomePageRoute(builder: (_) => const InsightsHubScreen())),
            icon: const PhosphorIcon(
              PhosphorIconsRegular.chartLineUp,
              size: 22,
            ),
          ),
          IconButton(
            tooltip: 'Settings',
            onPressed: () => Navigator.of(context)
                .push(HomePageRoute(builder: (_) => const SettingsScreen())),
            icon: const PhosphorIcon(PhosphorIconsRegular.gear, size: 22),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: isCompletelyEmpty
          ? EmptyState(
              kind: HomeIllustrationKind.knowHome,
              title: 'Your home log is empty',
              message: 'Start by adding an appliance, system, or room to track maintenance, warranties, and service history.',
              ctaLabel: 'Add your first item',
              onCta: () => Navigator.of(context).push(
                HomePageRoute(
                  builder: (_) => const AddEditItemScreen(),
                  slideFromBottom: true,
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                HomeTheme.screenPadding,
                8,
                HomeTheme.screenPadding,
                104,
              ),
              children: [
                FadeSlideEntrance(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: StatTile(
                              label: 'Items',
                              count: items.length,
                              icon: PhosphorIconsRegular.squaresFour,
                              onTap: () => onOpenTab(1),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: StatTile(
                              label: 'Due today',
                              count: controller.dueTodayCount,
                              icon: PhosphorIconsRegular.calendarCheck,
                              accentColor: HomeColors.brass,
                              onTap: () => onOpenTab(2),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: StatTile(
                              label: 'Overdue',
                              count: controller.overdueCount,
                              icon: PhosphorIconsRegular.warningCircle,
                              accentColor: HomeColors.rust,
                              valueColor: controller.overdueCount > 0
                                  ? HomeColors.rustText(context)
                                  : null,
                              onTap: () => onOpenTab(2),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: StatTile(
                              label: 'Warranties ≤30d',
                              count: controller.warrantiesExpiringSoonCount,
                              icon: PhosphorIconsRegular.shieldWarning,
                              accentColor: HomeColors.brass,
                              valueColor:
                                  controller.warrantiesExpiringSoonCount > 0
                                  ? HomeColors.brassText(context)
                                  : null,
                              onTap: () => onOpenTab(3),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                FadeSlideEntrance(
                  delay: const Duration(milliseconds: 60),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () => Navigator.of(context).push(
                      HomePageRoute(builder: (_) => const InsightsHubScreen()),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: HomeTheme.cardDecoration(context),
                      child: Row(
                        children: [
                          const PhosphorIcon(
                            PhosphorIconsRegular.bell,
                            size: 24,
                            color: HomeColors.brassDeep,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  controller.reminderDigest.isEmpty
                                      ? 'Daily digest: all clear'
                                      : 'Daily digest: ${controller.reminderDigest.totalCount} to review',
                                  style: textTheme.titleSmall,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${controller.safetyAttentionCount} safety · ${controller.lowStockCount} low stock · ${controller.documentAttentionCount} documents · forecast ${controller.formatMoney(controller.forecastNextMonthSpend)} next month',
                                  style: textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          const PhosphorIcon(
                            PhosphorIconsRegular.caretRight,
                            size: 18,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: HomeTheme.sectionGap),
                // Urgent tasks section first
                _SectionHeader(
                  title: 'Needs attention',
                  trailingLabel: urgent.isEmpty ? null : 'See all',
                  onTrailingTap: urgent.isEmpty ? null : () => onOpenTab(2),
                ),
                const SizedBox(height: 10),
                if (urgent.isEmpty)
                  FadeSlideEntrance(
                    delay: const Duration(milliseconds: 50),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: HomeTheme.cardDecoration(context),
                      child: Row(
                        children: [
                          const PhosphorIcon(
                            PhosphorIconsDuotone.checkCircle,
                            size: 28,
                            color: HomeColors.moss,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Nothing overdue or due today.',
                              style: textTheme.titleSmall,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  for (var i = 0; i < urgent.take(4).length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: FadeSlideEntrance(
                        delay: Duration(milliseconds: 40 + i * 40),
                        child: TaskRow(
                          taskView: urgent[i],
                          now: now,
                          onComplete: () =>
                              _completeWithUndo(context, urgent[i]),
                          onActions: () => showTaskActionsSheet(
                            context,
                            urgent[i],
                            onCompleteWithUndo: () =>
                                _completeWithUndo(context, urgent[i]),
                            onSkipWithUndo: () =>
                                _skipWithUndo(context, urgent[i]),
                          ),
                          onTap: urgent[i].item == null
                              ? null
                              : () => Navigator.of(context).push(
                                  HomePageRoute(
                                    builder: (_) => ItemDetailScreen(
                                      itemId: urgent[i].item!.id,
                                    ),
                                  ),
                                ),
                        ),
                      ),
                    ),
                if (rooms.isNotEmpty) ...[
                  const SizedBox(height: HomeTheme.sectionGap),
                  _SectionHeader(
                    title: 'Rooms & areas',
                    trailingLabel: 'Manage',
                    onTrailingTap: () => Navigator.of(context).push(
                      HomePageRoute(
                        builder: (_) => RoomsScreen(
                          onOpenRoomItems: (roomId) {
                            Navigator.of(context).pop();
                            onOpenRoomItems(roomId);
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 82,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: rooms.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 10),
                      itemBuilder: (context, idx) {
                        final rs = rooms[idx];
                        return BouncyPress(
                          onTap: () => onOpenRoomItems(rs.room.id),
                          child: Container(
                            width: 136,
                            padding: const EdgeInsets.all(12),
                            decoration: HomeTheme.cardDecoration(context),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                PhosphorIcon(
                                  HomeIcons.forRoom(rs.room.iconKey),
                                  size: 20,
                                  color: scheme.onSurface,
                                  duotoneSecondaryColor: HomeColors.brass,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      rs.room.name,
                                      style: textTheme.titleSmall,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(
                                      '${rs.activeItemCount} ${rs.activeItemCount == 1 ? "item" : "items"}',
                                      style: textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
                const SizedBox(height: HomeTheme.sectionGap),
                _SectionHeader(
                  title: 'Upcoming tasks',
                  trailingLabel: upcoming.isEmpty ? null : 'Checklist',
                  onTrailingTap: upcoming.isEmpty ? null : () => onOpenTab(2),
                ),
                const SizedBox(height: 10),
                FadeSlideEntrance(
                  delay: const Duration(milliseconds: 90),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: HomeTheme.cardDecoration(context),
                    child: UpcomingTasksChart(buckets: buckets),
                  ),
                ),
                if (upcoming.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  for (final tv in upcoming.take(2))
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: TaskRow(
                        taskView: tv,
                        now: now,
                        onComplete: () => _completeWithUndo(context, tv),
                        onActions: () => showTaskActionsSheet(
                          context,
                          tv,
                          onCompleteWithUndo: () =>
                              _completeWithUndo(context, tv),
                          onSkipWithUndo: () => _skipWithUndo(context, tv),
                        ),
                      ),
                    ),
                ],
                const SizedBox(height: HomeTheme.sectionGap),
                _SectionHeader(
                  title: 'Spend by category',
                  trailingLabel: stats.totalServiceSpend > 0
                      ? controller.formatMoneyCompact(stats.totalServiceSpend)
                      : 'History',
                  onTrailingTap: () => onOpenTab(4),
                ),
                const SizedBox(height: 10),
                FadeSlideEntrance(
                  delay: const Duration(milliseconds: 120),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: HomeTheme.cardDecoration(context),
                    child: SpendByCategoryChart(
                      entries: stats.spendByCategory,
                      formatAmount: (amt) => controller.formatMoney(amt),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    this.trailingLabel,
    this.onTrailingTap,
  });

  final String title;
  final String? trailingLabel;
  final VoidCallback? onTrailingTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Expanded(child: Text(title, style: textTheme.titleLarge)),
        if (trailingLabel != null && onTrailingTap != null)
          TextButton(onPressed: onTrailingTap, child: Text(trailingLabel!)),
      ],
    );
  }
}
