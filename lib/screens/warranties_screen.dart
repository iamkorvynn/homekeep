import 'package:material_ui/material_ui.dart';

import '../domain/logic/date_utils.dart';
import '../domain/models/due_status.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/empty_state.dart';
import '../widgets/home_illustrations.dart';
import '../widgets/item_photo.dart';
import '../widgets/phosphor_shim.dart';
import '../widgets/status_badges.dart';
import 'add_edit_item_screen.dart';
import 'item_detail_screen.dart';

/// Warranty expiry alerts grouped Expired / ≤30d / ≤90d / Active.
class WarrantiesScreen extends StatelessWidget {
  const WarrantiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final entries = controller.warrantyEntries;
    final grouped = controller.groupedWarranties;
    final now = controller.now;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('Warranties'),
      ),
      body: entries.isEmpty
          ? EmptyState(
              kind: HomeIllustrationKind.emptyWarranties,
              title: 'No warranties tracked',
              message:
                  'Add a warranty expiry date to any item to get grouped alerts before coverage runs out.',
              ctaLabel: 'Add an item',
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
                for (final status in const [
                  WarrantyStatus.expired,
                  WarrantyStatus.expiringSoon,
                  WarrantyStatus.expiringQuarter,
                  WarrantyStatus.active,
                ])
                  if (grouped[status]!.isNotEmpty) ...[
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10, top: 6),
                      child: Row(
                        children: [
                          Text(
                            status.label.toUpperCase(),
                            style: textTheme.labelMedium?.copyWith(
                              color: status == WarrantyStatus.expired
                                  ? HomeColors.rustText(context)
                                  : status == WarrantyStatus.active
                                      ? HomeColors.mossText(context)
                                      : HomeColors.brassText(context),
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
                          child: BouncyPress(
                            onTap: () => Navigator.of(context).push(
                              HomePageRoute(
                                builder: (_) => ItemDetailScreen(
                                  itemId: grouped[status]![i].item.id,
                                ),
                              ),
                            ),
                            child: Container(
                              padding: const EdgeInsets.all(14),
                              decoration: HomeTheme.cardDecoration(context),
                              child: Row(
                                children: [
                                  ItemPhoto(
                                    category: grouped[status]![i].item.category,
                                    photoPath:
                                        grouped[status]![i].item.photoPath,
                                    size: 46,
                                    borderRadius: 14,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          grouped[status]![i].item.name,
                                          style: textTheme.titleSmall,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          [
                                            grouped[status]![i].room?.name ??
                                                'Unassigned',
                                            'Ends ${HomeDateUtils.formatShort(grouped[status]![i].expiryDate, includeYear: true)}',
                                          ].join(' · '),
                                          style: textTheme.bodySmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  WarrantyBadge(
                                    status: status,
                                    expiryDate: grouped[status]![i].expiryDate,
                                    now: now,
                                  ),
                                  const SizedBox(width: 4),
                                  PhosphorIcon(
                                    PhosphorIconsRegular.caretRight,
                                    size: 16,
                                    color: HomeColors.brassText(context),
                                  ),
                                ],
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
