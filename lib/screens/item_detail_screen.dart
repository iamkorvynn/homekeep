import 'package:material_ui/material_ui.dart';

import '../domain/logic/date_utils.dart';
import '../domain/logic/lifespan_calculator.dart';
import '../domain/logic/schedule_calculator.dart';
import '../domain/models/due_status.dart';
import '../domain/models/home_records.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/home_icons.dart';
import '../widgets/item_photo.dart';
import '../widgets/phosphor_shim.dart';
import '../widgets/stat_tile.dart';
import '../widgets/status_badges.dart';
import '../widgets/task_row.dart';
import 'add_edit_item_screen.dart';
import 'form_sheets.dart';
import 'photo_timeline_screen.dart';

/// Profile screen for a single appliance or home system with animated warranty
/// ring, stat tiles, maintenance tasks, service timeline, and documents/notes.
class ItemDetailScreen extends StatelessWidget {
  const ItemDetailScreen({super.key, required this.itemId});

  final int itemId;

  Future<void> _deleteWithUndo(
    BuildContext context,
    HomeItemRecord item,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Delete "${item.name}"?'),
        content: const Text(
          'This removes the item along with its tasks, service logs, and document records.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: HomeColors.rust),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    final controller = HomeKeepScope.of(context);
    final snapshot = await controller.deleteItemWithSnapshot(item.id);
    if (!context.mounted) return;
    Navigator.of(context).pop();
    if (snapshot != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Deleted "${item.name}".'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => controller.restoreItemSnapshot(snapshot),
          ),
        ),
      );
    }
  }

  Future<void> _completeTaskWithUndo(
    BuildContext context,
    ScheduledTaskView tv,
  ) async {
    final controller = HomeKeepScope.of(context);
    final logId = await controller.completeTask(taskId: tv.task.id);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Completed "${tv.task.title}".'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => controller.undoServiceLog(logId),
        ),
      ),
    );
  }

  Future<void> _skipTaskWithUndo(
    BuildContext context,
    ScheduledTaskView tv,
  ) async {
    final controller = HomeKeepScope.of(context);
    final logId = await controller.skipTask(taskId: tv.task.id);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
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
    final summary = controller.summaryForItem(itemId);
    if (summary == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Item')),
        body: const Center(child: Text('This item is no longer available.')),
      );
    }

    final item = summary.item;
    final now = controller.now;
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final tasks = controller.tasksForItem(item.id);
    final logs = controller.logsForItem(item.id);
    final docs = controller.documentsForItem(item.id);

    final ringStart =
        summary.warrantyStatus == WarrantyStatus.expired ||
            summary.warrantyStatus == WarrantyStatus.expiringSoon
        ? HomeColors.rust
        : HomeColors.brass;
    final ringEnd = summary.warrantyStatus == WarrantyStatus.active
        ? HomeColors.moss
        : HomeColors.brass;

    return Scaffold(
      appBar: AppBar(
        title: Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: [
          IconButton(
            tooltip: 'Edit item',
            onPressed: () => Navigator.of(context).push(
              HomePageRoute(
                builder: (_) => AddEditItemScreen(existing: item),
                slideFromBottom: true,
              ),
            ),
            icon: const PhosphorIcon(
              PhosphorIconsRegular.pencilSimple,
              size: 21,
            ),
          ),
          PopupMenuButton<String>(
            tooltip: 'Item options',
            icon: const PhosphorIcon(
              PhosphorIconsRegular.dotsThreeVertical,
              size: 21,
            ),
            onSelected: (value) async {
              if (value == 'archive') {
                await controller.setItemArchived(
                  item.id,
                  archived: !item.isArchived,
                );
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        item.isArchived
                            ? 'Restored "${item.name}".'
                            : 'Archived "${item.name}".',
                      ),
                    ),
                  );
                }
              } else if (value == 'delete') {
                await _deleteWithUndo(context, item);
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'archive',
                child: Text(
                  item.isArchived ? 'Unarchive item' : 'Archive item',
                ),
              ),
              PopupMenuItem(
                value: 'delete',
                child: Text(
                  'Delete item',
                  style: TextStyle(color: HomeColors.rustText(context)),
                ),
              ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          HomeTheme.screenPadding,
          8,
          HomeTheme.screenPadding,
          48,
        ),
        children: [
          // Header card with hero photo + animated warranty ring
          FadeSlideEntrance(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: HomeTheme.cardDecoration(context),
              child: Row(
                children: [
                  Hero(
                    tag: 'item-photo-${item.id}',
                    child: ItemPhoto(
                      category: item.category,
                      photoPath: item.photoPath,
                      size: 68,
                      borderRadius: 18,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.name, style: textTheme.headlineSmall),
                        const SizedBox(height: 3),
                        Text(
                          [
                            summary.room?.name ?? 'Unassigned',
                            item.category.label,
                          ].join(' · '),
                          style: textTheme.bodySmall,
                        ),
                        if (item.brandModelLabel != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            item.brandModelLabel!,
                            style: textTheme.bodySmall,
                          ),
                        ],
                        if (item.serialNumber != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            'S/N: ${item.serialNumber}',
                            style: textTheme.bodySmall,
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  AnimatedProgressRing(
                    progress: item.warrantyExpiryDate == null
                        ? 0
                        : summary.warrantyProgress,
                    size: 74,
                    strokeWidth: 7,
                    startColor: ringStart,
                    endColor: ringEnd,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        PhosphorIcon(
                          summary.warrantyStatus == WarrantyStatus.expired
                              ? PhosphorIconsRegular.shieldWarning
                              : PhosphorIconsRegular.shieldCheck,
                          size: 18,
                          color:
                              summary.warrantyStatus == WarrantyStatus.expired
                              ? HomeColors.rustText(context)
                              : HomeColors.brassText(context),
                        ),
                        Text(
                          item.warrantyExpiryDate == null
                              ? '—'
                              : (summary.warrantyDaysRemaining ?? 0) < 0
                              ? 'Exp'
                              : '${summary.warrantyDaysRemaining}d',
                          style: textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (item.warrantyExpiryDate != null) ...[
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: WarrantyBadge(
                status: summary.warrantyStatus,
                expiryDate: item.warrantyExpiryDate,
                now: now,
              ),
            ),
          ],
          const SizedBox(height: 16),
          // 4 Stat tiles
          Row(
            children: [
              Expanded(
                child: StatTile(
                  label: 'Age',
                  valueText: HomeDateUtils.ageLabel(
                    item.purchaseDate,
                    now: now,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatTile(
                  label: 'Warranty',
                  valueText: HomeDateUtils.warrantyDaysLabel(
                    item.warrantyExpiryDate,
                    now: now,
                  ),
                  valueColor: summary.warrantyStatus == WarrantyStatus.expired
                      ? HomeColors.rustText(context)
                      : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: StatTile(
                  label: 'Last service',
                  valueText: summary.lastServiceDate == null
                      ? '—'
                      : HomeDateUtils.formatShort(summary.lastServiceDate!),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatTile(
                  label: 'Total spend',
                  valueText: controller.formatMoneyCompact(
                    summary.totalServiceSpend,
                  ),
                ),
              ),
            ],
          ),
          if (item.purchasePrice != null || item.notes != null) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: HomeTheme.cardDecoration(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (item.purchasePrice != null)
                    Text(
                      'Purchase price: ${controller.formatMoney(item.purchasePrice!)}${item.purchaseDate != null ? ' on ${HomeDateUtils.formatShort(item.purchaseDate!, includeYear: true)}' : ''}',
                      style: textTheme.bodySmall,
                    ),
                  if (item.purchasePrice != null && item.notes != null)
                    const SizedBox(height: 6),
                  if (item.notes != null)
                    Text(item.notes!, style: textTheme.bodyMedium),
                ],
              ),
            ),
          ],
          const SizedBox(height: 14),
          Builder(
            builder: (context) {
              final estimate = LifespanCalculator.estimate(
                item,
                now: controller.now,
              );
              final age = estimate.ageYears;
              return Container(
                padding: const EdgeInsets.all(14),
                decoration: HomeTheme.cardDecoration(context),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Lifespan estimate · ${estimate.band.label}',
                      style: textTheme.titleSmall,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      age == null
                          ? 'Add a purchase date to estimate remaining life (expected ${estimate.expectedYears.round()} years for ${item.category.label}).'
                          : 'Age ${age.toStringAsFixed(1)} of ${estimate.expectedYears.round()} expected years${estimate.currentValue == null ? '' : ' · estimated value ${controller.formatMoney(estimate.currentValue!)}'}${estimate.replacementCost == null ? '' : ' · replacement ~${controller.formatMoney(estimate.replacementCost!)}'}.',
                      style: textTheme.bodySmall,
                    ),
                    const SizedBox(height: 10),
                    LinearProgressIndicator(
                      value: estimate.lifeUsedFraction,
                      minHeight: 7,
                      borderRadius: BorderRadius.circular(999),
                      color: HomeColors.brass,
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: HomeTheme.sectionGap),
          // Maintenance tasks section
          Row(
            children: [
              Expanded(
                child: Text('Maintenance tasks', style: textTheme.titleLarge),
              ),
              TextButton.icon(
                onPressed: () =>
                    showTaskFormSheet(context, initialItemId: item.id),
                icon: const PhosphorIcon(PhosphorIconsBold.plus, size: 16),
                label: const Text('Add'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (tasks.isEmpty)
            Text(
              'No maintenance tasks scheduled for this item yet.',
              style: textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            )
          else
            for (final task in tasks)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Builder(
                  builder: (ctx) {
                    final eff = HomeDateUtils.dateOnly(task.effectiveDueAt);
                    final tv = ScheduledTaskView(
                      task: task,
                      item: item,
                      room: summary.room,
                      effectiveDueDate: eff,
                      status: ScheduleCalculator.classifyDueStatus(
                        eff,
                        now: now,
                      ),
                      daysFromToday: HomeDateUtils.daysBetween(now, eff),
                    );
                    return TaskRow(
                      taskView: tv,
                      now: now,
                      onComplete: () => _completeTaskWithUndo(ctx, tv),
                      onActions: () => showTaskActionsSheet(
                        ctx,
                        tv,
                        onCompleteWithUndo: () =>
                            _completeTaskWithUndo(ctx, tv),
                        onSkipWithUndo: () => _skipTaskWithUndo(ctx, tv),
                      ),
                    );
                  },
                ),
              ),
          const SizedBox(height: HomeTheme.sectionGap),
          // Service history section
          Row(
            children: [
              Expanded(
                child: Text('Service history', style: textTheme.titleLarge),
              ),
              TextButton.icon(
                onPressed: () =>
                    showServiceLogFormSheet(context, initialItemId: item.id),
                icon: const PhosphorIcon(PhosphorIconsBold.plus, size: 16),
                label: const Text('Log'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (logs.isEmpty)
            Text(
              'No service or repair entries recorded yet.',
              style: textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            )
          else
            for (final log in logs)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: HomeTheme.cardDecoration(context),
                  child: Row(
                    children: [
                      PhosphorIcon(
                        log.wasSkipped
                            ? PhosphorIconsRegular.skipForward
                            : HomeIcons.forServiceType(log.serviceType),
                        size: 20,
                        color: log.wasSkipped
                            ? HomeColors.brassText(context)
                            : HomeIcons.colorForServiceType(log.serviceType),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              log.wasSkipped
                                  ? '${log.title} (Skipped)'
                                  : log.title,
                              style: textTheme.titleSmall,
                            ),
                            Text(
                              [
                                HomeDateUtils.formatShort(
                                  log.performedAt,
                                  includeYear: true,
                                ),
                                log.serviceType.label,
                                if (log.provider != null) log.provider!,
                                if (log.cost != null)
                                  controller.formatMoney(log.cost!),
                              ].join(' · '),
                              style: textTheme.bodySmall,
                            ),
                            if (log.notes != null)
                              Text(log.notes!, style: textTheme.bodySmall),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: log.canUndoTaskState
                            ? 'Undo entry'
                            : 'Delete entry',
                        onPressed: () => controller.undoServiceLog(log.id),
                        icon: PhosphorIcon(
                          log.canUndoTaskState
                              ? PhosphorIconsRegular.arrowCounterClockwise
                              : PhosphorIconsRegular.trash,
                          size: 18,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          const SizedBox(height: HomeTheme.sectionGap),
          // Photo timeline section
          Row(
            children: [
              Expanded(
                child: Text('Photo timeline', style: textTheme.titleLarge),
              ),
              TextButton.icon(
                onPressed: () => Navigator.of(context).push(
                  HomePageRoute(
                    builder: (_) => PhotoTimelineScreen(itemId: item.id),
                  ),
                ),
                icon: const PhosphorIcon(PhosphorIconsRegular.image, size: 16),
                label: Text(
                  controller.photosForItem(item.id).isEmpty
                      ? 'Add'
                      : '${controller.photosForItem(item.id).length} photos',
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (controller.photosForItem(item.id).isEmpty)
            Text(
              'Track condition and repairs visually over time.',
              style: textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            )
          else
            SizedBox(
              height: 84,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: controller.photosForItem(item.id).length,
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final photo = controller.photosForItem(item.id)[index];
                  return ItemPhoto(
                    category: item.category,
                    photoPath: photo.photoPath,
                    size: 84,
                    borderRadius: 16,
                  );
                },
              ),
            ),
          const SizedBox(height: HomeTheme.sectionGap),
          // Documents & notes section
          Row(
            children: [
              Expanded(
                child: Text('Documents & notes', style: textTheme.titleLarge),
              ),
              TextButton.icon(
                onPressed: () =>
                    showDocumentFormSheet(context, itemId: item.id),
                icon: const PhosphorIcon(PhosphorIconsBold.plus, size: 16),
                label: const Text('Add'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (docs.isEmpty)
            Text(
              'Attach manuals, receipts, warranty cards, or notes.',
              style: textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            )
          else
            for (final doc in docs)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: HomeTheme.cardDecoration(context),
                  child: Row(
                    children: [
                      PhosphorIcon(
                        HomeIcons.forDocumentType(doc.docType),
                        size: 20,
                        color: HomeColors.brassText(context),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(doc.title, style: textTheme.titleSmall),
                            Text(
                              '${doc.docType.label} · ${HomeDateUtils.formatShort(doc.date, includeYear: true)}',
                              style: textTheme.bodySmall,
                            ),
                            if (doc.filePath != null)
                              Text(
                                'Attachment: ${doc.filePath!.split('/').last}',
                                style: textTheme.bodySmall,
                              ),
                            if (doc.notes != null)
                              Text(doc.notes!, style: textTheme.bodySmall),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Delete document',
                        onPressed: () => controller.deleteDocument(doc.id),
                        icon: PhosphorIcon(
                          PhosphorIconsRegular.trash,
                          size: 18,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
