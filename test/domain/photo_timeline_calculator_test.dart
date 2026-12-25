import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/photo_timeline_calculator.dart';
import 'package:homekeep/domain/models/item_photo_entry.dart';

ItemPhotoEntry photo({int id = 1, int itemId = 1, required DateTime takenAt}) =>
    ItemPhotoEntry(
      id: id,
      itemId: itemId,
      photoPath: '/tmp/photo$id.jpg',
      takenAt: takenAt,
      createdAt: takenAt,
    );

void main() {
  final photos = [
    photo(id: 1, takenAt: DateTime(2026, 4, 10)),
    photo(id: 2, takenAt: DateTime(2026, 6, 2)),
    photo(id: 3, takenAt: DateTime(2026, 6, 20)),
    photo(id: 4, itemId: 2, takenAt: DateTime(2026, 6, 21)),
  ];

  test('grouping by month newest first', () {
    final groups = PhotoTimelineCalculator.groupByMonth(photos);
    expect(groups.length, 2);
    expect(groups.first.label, 'June 2026');
    expect(groups.first.photos.map((p) => p.id), [4, 3, 2]);
    expect(groups.last.label, 'April 2026');
  });

  test('per-item filtering, latest, count, span', () {
    expect(PhotoTimelineCalculator.forItem(1, photos).map((p) => p.id), [
      3,
      2,
      1,
    ]);
    expect(PhotoTimelineCalculator.latestForItem(1, photos)!.id, 3);
    expect(PhotoTimelineCalculator.countForItem(2, photos), 1);
    expect(PhotoTimelineCalculator.spanDays(photos), 72);
    expect(PhotoTimelineCalculator.spanDays([photos.first]), 0);
    expect(PhotoTimelineCalculator.latestForItem(99, photos), isNull);
  });
}
