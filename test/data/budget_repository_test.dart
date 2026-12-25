import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/data/budget_repository.dart';
import 'package:homekeep/data/homekeep_database.dart';
import 'package:homekeep/data/homekeep_repository.dart';
import 'package:homekeep/domain/models/budget.dart';
import 'package:homekeep/domain/models/item_category.dart';

void main() {
  late HomeKeepDatabase db;
  late HomeKeepRepository repo;

  setUp(() {
    db = HomeKeepDatabase.inMemory();
    repo = HomeKeepRepository(db, clock: () => DateTime(2026, 6, 15));
  });
  tearDown(() async => db.close());

  test('starts empty', () async {
    expect(await repo.watchBudgets().first, isEmpty);
  });

  test('create, watch, update, delete round trip', () async {
    final id = await repo.createBudget(
      const BudgetDraft(
        name: 'Home upkeep',
        scope: BudgetScope.home,
        monthlyLimit: 250,
        notes: '  ',
      ),
    );
    var budgets = await repo.watchBudgets().first;
    expect(budgets.single.name, 'Home upkeep');
    expect(budgets.single.monthlyLimit, 250);
    expect(budgets.single.notes, isNull);

    await repo.updateBudget(
      id,
      const BudgetDraft(
        name: 'HVAC care',
        scope: BudgetScope.category,
        category: ItemCategory.hvac,
        monthlyLimit: 120,
      ),
    );
    budgets = await repo.watchBudgets().first;
    expect(budgets.single.scope, BudgetScope.category);
    expect(budgets.single.category, ItemCategory.hvac);

    await repo.deleteBudget(id);
    expect(await repo.watchBudgets().first, isEmpty);
  });

  test('room scope stores room, other scopes clear it', () async {
    final roomId = await repo.createRoom(const RoomDraft(name: 'Kitchen'));
    final id = await repo.createBudget(
      BudgetDraft(
        name: 'Kitchen',
        scope: BudgetScope.room,
        roomId: roomId,
        monthlyLimit: 80,
      ),
    );
    expect((await repo.watchBudgets().first).single.roomId, roomId);
    await repo.updateBudget(
      id,
      BudgetDraft(
        name: 'Kitchen',
        scope: BudgetScope.home,
        roomId: roomId,
        monthlyLimit: 80,
      ),
    );
    expect((await repo.watchBudgets().first).single.roomId, isNull);
  });
}
