import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/consumable_calculator.dart';
import 'package:homekeep/domain/models/consumable.dart';

ConsumableRecord item({
  int id = 1,
  String name = 'Filter',
  double qty = 5,
  double threshold = 1,
  double? cost,
  DateTime? expiry,
}) => ConsumableRecord(
  id: id,
  name: name,
  category: ConsumableCategory.filters,
  quantity: qty,
  unit: 'pcs',
  reorderThreshold: threshold,
  unitCost: cost,
  expiryDate: expiry,
  createdAt: DateTime(2026, 1, 1),
  updatedAt: DateTime(2026, 1, 1),
);

void main() {
  test('health bands', () {
    expect(ConsumableCalculator.healthOf(item(qty: 0)), StockHealth.out);
    expect(ConsumableCalculator.healthOf(item(qty: 1)), StockHealth.low);
    expect(ConsumableCalculator.healthOf(item(qty: 5)), StockHealth.ok);
  });

  test('sorted puts out and low first', () {
    final sorted = ConsumableCalculator.sorted([
      item(id: 1, name: 'Zinc', qty: 9),
      item(id: 2, name: 'Alpha', qty: 0),
      item(id: 3, name: 'Beta', qty: 1),
    ]);
    expect(sorted.map((i) => i.name), ['Alpha', 'Beta', 'Zinc']);
  });

  test('stock value and restock cost', () {
    final items = [
      item(id: 1, qty: 0, threshold: 2, cost: 10),
      item(id: 2, qty: 5, cost: 4),
    ];
    expect(ConsumableCalculator.totalStockValue(items), 20);
    // Need 3 more of item 1 at 10 = 30.
    expect(ConsumableCalculator.restockCost(items), 30);
    expect(ConsumableCalculator.lowStockCount(items), 1);
  });

  test('expiring within window includes overdue', () {
    final now = DateTime(2026, 6, 15);
    final expiring = ConsumableCalculator.expiringWithin([
      item(id: 1, expiry: DateTime(2026, 6, 20)),
      item(id: 2, expiry: DateTime(2026, 12, 1)),
      item(id: 3, expiry: DateTime(2026, 6, 1)),
      item(id: 4),
    ], now: now);
    expect(expiring.map((i) => i.id), [3, 1]);
  });

  test('shopping list text', () {
    expect(
      ConsumableCalculator.shoppingListText([item(qty: 5)]),
      'Nothing to restock.',
    );
    final text = ConsumableCalculator.shoppingListText([
      item(name: 'HVAC filter', qty: 1, threshold: 2),
    ]);
    expect(text, contains('HVAC filter'));
    expect(text, contains('reorder at 2'));
  });
}
