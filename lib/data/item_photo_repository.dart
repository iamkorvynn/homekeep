import 'package:drift/drift.dart';

import '../domain/models/item_photo_entry.dart';
import 'homekeep_database.dart';
import 'homekeep_repository.dart';

/// Input payload for adding a timeline photo.
class ItemPhotoDraft {
  const ItemPhotoDraft({
    required this.itemId,
    required this.photoPath,
    this.caption,
    required this.takenAt,
  });

  final int itemId;
  final String photoPath;
  final String? caption;
  final DateTime takenAt;
}

/// Item photo timeline CRUD.
extension ItemPhotoRepository on HomeKeepRepository {
  Stream<List<ItemPhotoEntry>> watchItemPhotos() =>
      (db.select(db.itemPhotos)..orderBy([(t) => OrderingTerm.desc(t.takenAt)]))
          .watch()
          .map((rows) => rows.map(mapItemPhotoRow).toList());

  Future<int> createItemPhoto(ItemPhotoDraft draft) {
    return db
        .into(db.itemPhotos)
        .insert(
          ItemPhotosCompanion.insert(
            itemId: draft.itemId,
            photoPath: draft.photoPath,
            caption: Value(_blankToNull(draft.caption)),
            takenAt: draft.takenAt,
            createdAt: nowForWrite,
          ),
        );
  }

  Future<void> deleteItemPhoto(int id) async {
    await (db.delete(db.itemPhotos)..where((t) => t.id.equals(id))).go();
  }
}

String? _blankToNull(String? value) {
  final trimmed = value?.trim();
  return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
}

ItemPhotoEntry mapItemPhotoRow(ItemPhoto row) => ItemPhotoEntry(
  id: row.id,
  itemId: row.itemId,
  photoPath: row.photoPath,
  caption: row.caption,
  takenAt: row.takenAt,
  createdAt: row.createdAt,
);
