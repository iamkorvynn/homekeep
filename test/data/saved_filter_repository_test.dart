import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/data/homekeep_database.dart';
import 'package:homekeep/data/homekeep_repository.dart';
import 'package:homekeep/data/saved_filter_repository.dart';
import 'package:homekeep/domain/logic/item_query.dart';
import 'package:homekeep/domain/models/item_category.dart';
import 'package:homekeep/domain/models/saved_filter.dart';

void main() {
  late HomeKeepDatabase db;
  late HomeKeepRepository repo;

  setUp(() {
    db = HomeKeepDatabase.inMemory();
    repo = HomeKeepRepository(db, clock: () => DateTime(2026, 6, 15));
  });
  tearDown(() async => db.close());

  test('saved filter round trip converts back to ItemFilter', () async {
    expect(await repo.watchSavedFilters().first, isEmpty);
    final roomId = await repo.createRoom(const RoomDraft(name: 'Kitchen'));
    final id = await repo.createSavedFilter(
      SavedFilterDraft.fromFilter(
        'Kitchen appliances',
        ItemFilter(
          query: 'fridge',
          roomId: roomId,
          category: ItemCategory.appliance,
          includeArchived: true,
          sort: ItemSort.warrantyExpiry,
        ),
      ),
    );
    final saved = (await repo.watchSavedFilters().first).single;
    expect(saved.name, 'Kitchen appliances');
    final filter = saved.toItemFilter();
    expect(filter.query, 'fridge');
    expect(filter.roomId, roomId);
    expect(filter.category, ItemCategory.appliance);
    expect(filter.includeArchived, isTrue);
    expect(filter.sort, ItemSort.warrantyExpiry);
    expect(saved.describe('Kitchen'), contains('Kitchen'));
    expect(saved.describe('Kitchen'), contains('incl. archived'));

    await repo.deleteSavedFilter(id);
    expect(await repo.watchSavedFilters().first, isEmpty);
  });

  test('unknown sort storage falls back to name', () {
    expect(SavedFilterRecord.sortFromStorage('bogus'), ItemSort.nameAsc);
    expect(SavedFilterRecord.sortFromStorage(null), ItemSort.nameAsc);
  });
}
