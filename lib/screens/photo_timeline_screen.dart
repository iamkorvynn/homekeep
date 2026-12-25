import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../data/item_photo_repository.dart';
import '../domain/logic/photo_timeline_calculator.dart';
import '../domain/models/item_photo_entry.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/empty_state.dart';
import '../widgets/home_illustrations.dart';
import '../widgets/item_photo.dart';
import '../widgets/module_widgets.dart';
import '../widgets/phosphor_shim.dart';

/// Photo timeline for one item, or across all items when [itemId] is null.
class PhotoTimelineScreen extends StatelessWidget {
  const PhotoTimelineScreen({super.key, this.itemId});

  final int? itemId;

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final photos = itemId == null
        ? PhotoTimelineCalculator.sortedNewest(controller.itemPhotos)
        : controller.photosForItem(itemId!);
    final groups = PhotoTimelineCalculator.groupByMonth(photos);
    final item = controller.itemById(itemId);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: Text(item == null ? 'Photo timeline' : '${item.name} photos'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: controller.items.isEmpty
            ? null
            : () => _addPhoto(context, controller),
        icon: const PhosphorIcon(PhosphorIconsBold.plus, size: 20),
        label: const Text('Photo'),
      ),
      body: photos.isEmpty
          ? EmptyState(
              kind: HomeIllustrationKind.emptyItems,
              title: 'No photos yet',
              message: 'Build a visual timeline of condition, repairs, and renovations. Photos stay on this device.',
              ctaLabel: controller.items.isEmpty ? null : 'Add a photo',
              onCta: controller.items.isEmpty
                  ? null
                  : () => _addPhoto(context, controller),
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
                  eyebrow: 'Timeline',
                  value: '${photos.length} photos',
                  subtitle:
                      'Spanning ${PhotoTimelineCalculator.spanDays(photos)} days${item == null ? ' across your home' : ' for ${item.name}'}',
                  icon: PhosphorIconsRegular.image,
                ),
                for (final group in groups) ...[
                  ModuleSectionHeader(title: group.label),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 0.82,
                        ),
                    itemCount: group.photos.length,
                    itemBuilder: (context, index) => _photoTile(
                      context,
                      controller,
                      group.photos[index],
                      index,
                    ),
                  ),
                ],
              ],
            ),
    );
  }

  Widget _photoTile(
    BuildContext context,
    HomeKeepController controller,
    ItemPhotoEntry photo,
    int index,
  ) {
    final item = controller.itemById(photo.itemId);
    return FadeSlideEntrance(
      delay: Duration(milliseconds: 35 * (index > 10 ? 10 : index)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _showPhotoDetail(context, controller, photo),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ItemPhoto(
                category: item?.category ?? controller.items.first.category,
                photoPath: photo.photoPath,
                size: 120,
                borderRadius: 16,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              photo.caption ?? item?.name ?? 'Photo',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium,
            ),
            Text(
              '${photo.takenAt.year}-${photo.takenAt.month.toString().padLeft(2, '0')}-${photo.takenAt.day.toString().padLeft(2, '0')}',
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showPhotoDetail(
    BuildContext context,
    HomeKeepController controller,
    ItemPhotoEntry photo,
  ) async {
    final item = controller.itemById(photo.itemId);
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (item != null)
              ItemPhoto(
                category: item.category,
                photoPath: photo.photoPath,
                size: 260,
                borderRadius: 20,
              ),
            const SizedBox(height: 14),
            Text(
              photo.caption ?? item?.name ?? 'Photo',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              'Taken ${photo.takenAt.year}-${photo.takenAt.month.toString().padLeft(2, '0')}-${photo.takenAt.day.toString().padLeft(2, '0')}',
            ),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: () async {
                final ok = await confirmModuleDelete(
                  context,
                  title: 'Delete photo?',
                  message: 'The timeline entry will be removed.',
                );
                if (ok) {
                  await controller.deleteItemPhoto(photo.id);
                  if (sheetContext.mounted) Navigator.of(sheetContext).pop();
                }
              },
              icon: const PhosphorIcon(PhosphorIconsRegular.trash, size: 18),
              label: const Text('Delete photo'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addPhoto(
    BuildContext context,
    HomeKeepController controller,
  ) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked == null || !context.mounted) return;
    final captionCtrl = TextEditingController();
    var selectedItemId = itemId ?? controller.items.first.id;
    var takenAt = controller.now;

    await showModuleFormSheet(
      context,
      title: 'Add timeline photo',
      builder: (context, setSheetState) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (itemId == null)
            DropdownButtonFormField<int>(
              initialValue: selectedItemId,
              decoration: const InputDecoration(labelText: 'Item'),
              items: [
                for (final item in controller.items)
                  DropdownMenuItem(value: item.id, child: Text(item.name)),
              ],
              onChanged: (v) =>
                  setSheetState(() => selectedItemId = v ?? selectedItemId),
            ),
          const SizedBox(height: 14),
          ModuleTextField(
            controller: captionCtrl,
            label: 'Caption (optional)',
            hint: 'e.g. After repair',
          ),
          ModuleDateField(
            label: 'Taken date',
            value: takenAt,
            allowClear: false,
            onChanged: (d) => setSheetState(() => takenAt = d ?? takenAt),
          ),
        ],
      ),
      onSave: () async {
        await controller.createItemPhoto(
          ItemPhotoDraft(
            itemId: selectedItemId,
            photoPath: picked.path,
            caption: captionCtrl.text,
            takenAt: takenAt,
          ),
        );
        return true;
      },
    );
  }
}
