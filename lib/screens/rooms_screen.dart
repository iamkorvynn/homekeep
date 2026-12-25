import 'package:material_ui/material_ui.dart';

import '../domain/models/home_records.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/empty_state.dart';
import '../widgets/home_icons.dart';
import '../widgets/home_illustrations.dart';
import '../widgets/phosphor_shim.dart';
import 'form_sheets.dart';

/// Manages rooms and areas with item counts, overdue counts, and delete handling
/// (items and room-level tasks become unassigned so history is never lost).
class RoomsScreen extends StatelessWidget {
  const RoomsScreen({super.key, this.onOpenRoomItems});

  final void Function(int roomId)? onOpenRoomItems;

  Future<void> _confirmDelete(
    BuildContext context,
    RoomWithSummary summary,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Delete "${summary.room.name}"?'),
        content: Text(
          summary.totalItemCount > 0
              ? 'This room has ${summary.totalItemCount} ${summary.totalItemCount == 1 ? "item" : "items"}. Deleting it will mark them as Unassigned without deleting items or service history.'
              : 'This room will be permanently removed.',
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
    if (confirmed == true && context.mounted) {
      await HomeKeepScope.of(context).deleteRoom(summary.room.id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Deleted "${summary.room.name}".')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final rooms = controller.roomSummaries;
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rooms & areas'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showRoomFormSheet(context),
        icon: const PhosphorIcon(PhosphorIconsBold.plus, size: 20),
        label: const Text('Add room'),
      ),
      body: rooms.isEmpty
          ? EmptyState(
              kind: HomeIllustrationKind.emptyRooms,
              title: 'No rooms yet',
              message:
                  'Group appliances, fixtures, and tasks by room or outdoor area.',
              ctaLabel: 'Add your first room',
              onCta: () => showRoomFormSheet(context),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(
                HomeTheme.screenPadding,
                8,
                HomeTheme.screenPadding,
                104,
              ),
              itemCount: rooms.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final rs = rooms[index];
                final meta = <String>[
                  '${rs.activeItemCount} ${rs.activeItemCount == 1 ? "item" : "items"}',
                  if (rs.archivedItemCount > 0) '${rs.archivedItemCount} archived',
                  if (rs.overdueTaskCount > 0) '${rs.overdueTaskCount} overdue',
                  if (rs.dueTodayTaskCount > 0) '${rs.dueTodayTaskCount} due today',
                ];
                return FadeSlideEntrance(
                  delay: Duration(milliseconds: (index.clamp(0, 8)) * 35),
                  child: BouncyPress(
                    onTap: onOpenRoomItems == null
                        ? () => showRoomFormSheet(context, existing: rs.room)
                        : () => onOpenRoomItems!(rs.room.id),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: HomeTheme.cardDecoration(context),
                      child: Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: scheme.surface,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: scheme.outlineVariant),
                            ),
                            child: Center(
                              child: PhosphorIcon(
                                HomeIcons.forRoom(rs.room.iconKey),
                                size: 24,
                                color: scheme.onSurface,
                                duotoneSecondaryColor: HomeColors.brass,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(rs.room.name, style: textTheme.titleMedium),
                                const SizedBox(height: 2),
                                Text(
                                  meta.join(' · '),
                                  style: textTheme.bodySmall?.copyWith(
                                    color: rs.overdueTaskCount > 0
                                        ? HomeColors.rustText(context)
                                        : scheme.onSurfaceVariant,
                                  ),
                                ),
                                if (rs.room.notes != null &&
                                    rs.room.notes!.isNotEmpty) ...[
                                  const SizedBox(height: 2),
                                  Text(
                                    rs.room.notes!,
                                    style: textTheme.bodySmall,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ],
                            ),
                          ),
                          PopupMenuButton<String>(
                            tooltip: 'Room options',
                            icon: PhosphorIcon(
                              PhosphorIconsRegular.dotsThreeVertical,
                              size: 18,
                              color: scheme.onSurfaceVariant,
                            ),
                            onSelected: (val) {
                              if (val == 'edit') {
                                showRoomFormSheet(context, existing: rs.room);
                              } else if (val == 'delete') {
                                _confirmDelete(context, rs);
                              }
                            },
                            itemBuilder: (_) => [
                              const PopupMenuItem(
                                value: 'edit',
                                child: Text('Edit room'),
                              ),
                              PopupMenuItem(
                                value: 'delete',
                                child: Text(
                                  'Delete room',
                                  style: TextStyle(
                                    color: HomeColors.rustText(context),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
