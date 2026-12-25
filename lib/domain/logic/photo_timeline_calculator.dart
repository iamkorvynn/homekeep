import '../models/item_photo_entry.dart';

/// Photos grouped under a month heading.
class PhotoMonthGroup {
  const PhotoMonthGroup({required this.month, required this.photos});
  final DateTime month;
  final List<ItemPhotoEntry> photos;

  String get label {
    const names = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${names[month.month - 1]} ${month.year}';
  }
}

/// Pure photo-timeline grouping and spans.
abstract final class PhotoTimelineCalculator {
  static List<ItemPhotoEntry> sortedNewest(List<ItemPhotoEntry> photos) {
    return [...photos]..sort((a, b) {
      final byDate = b.takenAt.compareTo(a.takenAt);
      if (byDate != 0) return byDate;
      return b.id.compareTo(a.id);
    });
  }

  static List<ItemPhotoEntry> forItem(
    int itemId,
    List<ItemPhotoEntry> photos,
  ) => sortedNewest(photos.where((p) => p.itemId == itemId).toList());

  static List<PhotoMonthGroup> groupByMonth(List<ItemPhotoEntry> photos) {
    final sorted = sortedNewest(photos);
    final groups = <PhotoMonthGroup>[];
    for (final photo in sorted) {
      final month = DateTime(photo.takenAt.year, photo.takenAt.month);
      if (groups.isEmpty || groups.last.month != month) {
        groups.add(PhotoMonthGroup(month: month, photos: [photo]));
      } else {
        groups.last.photos.add(photo);
      }
    }
    return groups;
  }

  /// Days between the oldest and newest photo (0 with fewer than two).
  static int spanDays(List<ItemPhotoEntry> photos) {
    if (photos.length < 2) return 0;
    final sorted = sortedNewest(photos);
    return sorted.first.takenAt.difference(sorted.last.takenAt).inDays;
  }

  static ItemPhotoEntry? latestForItem(
    int itemId,
    List<ItemPhotoEntry> photos,
  ) {
    final mine = forItem(itemId, photos);
    return mine.isEmpty ? null : mine.first;
  }

  static int countForItem(int itemId, List<ItemPhotoEntry> photos) =>
      photos.where((p) => p.itemId == itemId).length;
}
