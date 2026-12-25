import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/data/consumable_repository.dart';
import 'package:homekeep/data/homekeep_database.dart';
import 'package:homekeep/data/homekeep_repository.dart';
import 'package:homekeep/domain/models/consumable.dart';

void main() {
  late HomeKeepDatabase db;
  late HomeKeepRepository repo;

  setUp(() {
    db = HomeKeepDatabase.inMemory();
    repo = HomeKeepRepository(db, clock: () => DateTime(2026, 6, 15));
  });
  tearDown(() async => db.close());

  test('crud and quantity adjustment clamps at zero', () async {
    expect(await repo.watchConsumables().first, isEmpty);
    final id = await repo.createConsumable(
      const ConsumableDraft(
        name: 'AA batteries',
        category: ConsumableCategory.electrical,
        quantity: 2,
        unit: 'pcs',
        reorderThreshold: 4,
      ),
    );
    expect((await repo.watchConsumables().first).single.isLowStock, isTrue);
    expect(await repo.adjustConsumableQuantity(id, -5), 0);
    expect(await repo.adjustConsumableQuantity(id, 10), 10);
    await repo.deleteConsumable(id);
    expect(await repo.watchConsumables().first, isEmpty);
  });
}
