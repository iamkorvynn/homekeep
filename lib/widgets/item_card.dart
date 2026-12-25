import 'package:material_ui/material_ui.dart';

import '../domain/models/due_status.dart';
import '../domain/models/home_records.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import 'animated_primitives.dart';
import 'item_photo.dart';
import 'phosphor_shim.dart';
import 'status_badges.dart';

/// Card representing an appliance or home system in lists.
class ItemCard extends StatelessWidget {
  const ItemCard({
    super.key,
    required this.summary,
    required this.now,
    required this.onTap,
  });

  final ItemWithSummary summary;
  final DateTime now;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final item = summary.item;
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    final subtitleParts = <String>[
      summary.room?.name ?? 'Unassigned',
      item.category.label,
      if (item.brandModelLabel != null) item.brandModelLabel!,
    ];

    final showWarrantyAlert = summary.warrantyStatus == WarrantyStatus.expired ||
        summary.warrantyStatus == WarrantyStatus.expiringSoon;

    return BouncyPress(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: HomeTheme.cardDecoration(context),
        child: Row(
          children: [
            Hero(
              tag: 'item-photo-${item.id}',
              child: ItemPhoto(
                category: item.category,
                photoPath: item.photoPath,
                size: 52,
                borderRadius: 16,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.name,
                          style: textTheme.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (item.isArchived)
                        Container(
                          margin: const EdgeInsets.only(left: 6),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: scheme.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            'Archived',
                            style: textTheme.labelSmall,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitleParts.join(' · '),
                    style: textTheme.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (summary.nextDueAt != null || showWarrantyAlert) ...[
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        if (summary.nextDueAt != null &&
                            summary.nextDueStatus != null)
                          DueBadge(
                            dueDate: summary.nextDueAt!,
                            status: summary.nextDueStatus!,
                            now: now,
                            compact: true,
                          ),
                        if (showWarrantyAlert)
                          WarrantyBadge(
                            status: summary.warrantyStatus,
                            expiryDate: item.warrantyExpiryDate,
                            now: now,
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 6),
            PhosphorIcon(
              PhosphorIconsRegular.caretRight,
              size: 18,
              color: HomeColors.brassText(context),
            ),
          ],
        ),
      ),
    );
  }
}
