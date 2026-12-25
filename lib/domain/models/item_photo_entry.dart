/// One photo in an item's photo timeline (local file path only).
class ItemPhotoEntry {
  const ItemPhotoEntry({
    required this.id,
    required this.itemId,
    required this.photoPath,
    this.caption,
    required this.takenAt,
    required this.createdAt,
  });

  final int id;
  final int itemId;
  final String photoPath;
  final String? caption;
  final DateTime takenAt;
  final DateTime createdAt;
}
