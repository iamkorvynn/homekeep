import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/data/homekeep_database.dart';
import 'package:homekeep/data/homekeep_repository.dart';
import 'package:homekeep/data/item_photo_repository.dart';
import 'package:homekeep/domain/models/item_category.dart';

void main() {
  late HomeKeepDatabase db;
  late HomeKeepRepository repo;

  setUp(() {
    db = HomeKeepDatabase.inMemory();
    repo = HomeKeepRepository(db, clock: () => DateTime(2026, 6, 15));
  });
  tearDown(() async => db.close());

  test('photo round trip and item cascade', () async {
    expect(await repo.watchItemPhotos().first, isEmpty);
    final itemId = await repo.createItem(
      const HomeItemDraft(name: 'Deck', category: ItemCategory.structure),
    );
    final photoId = await repo.createItemPhoto(
      ItemPhotoDraft(
        itemId: itemId,
        photoPath: '/data/deck.jpg',
        caption: '  After staining  ',
        takenAt: DateTime(2026, 6, 1),
      ),
    );
    final saved = (await repo.watchItemPhotos().first).single;
    expect(saved.caption, 'After staining');
    await repo.deleteItemPhoto(photoId);
    expect(await repo.watchItemPhotos().first, isEmpty);

    await repo.createItemPhoto(
      ItemPhotoDraft(
        itemId: itemId,
        photoPath: '/data/deck2.jpg',
        takenAt: DateTime(2026, 6, 2),
      ),
    );
    await repo.deleteItem(itemId);
    expect(await repo.watchItemPhotos().first, isEmpty);
  });
}
