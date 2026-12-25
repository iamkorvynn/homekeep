import '../models/consumable.dart';

/// Stock health of a consumable.
enum StockHealth {
  out('Out of stock'),
  low('Low stock'),
  ok('In stock');

  const StockHealth(this.label);
  final String label;
}

/// Pure consumables inventory analytics.
abstract final class ConsumableCalculator {
  static StockHealth healthOf(ConsumableRecord item) {
    if (item.isOutOfStock) return StockHealth.out;
    if (item.isLowStock) return StockHealth.low;
    return StockHealth.ok;
  }

  /// Out first, then low, then by name.
  static List<ConsumableRecord> sorted(List<ConsumableRecord> items) {
    return [...items]..sort((a, b) {
      final byHealth = healthOf(a).index.compareTo(healthOf(b).index);
      if (byHealth != 0) return byHealth;
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });
  }

  static List<ConsumableRecord> lowStock(List<ConsumableRecord> items) =>
      sorted(items).where((i) => i.isLowStock).toList();

  static int lowStockCount(List<ConsumableRecord> items) =>
      items.where((i) => i.isLowStock).length;

  static double totalStockValue(List<ConsumableRecord> items) =>
      items.fold(0.0, (sum, i) => sum + i.stockValue);

  /// Cost to bring every low item back above its threshold (one unit over).
  static double restockCost(List<ConsumableRecord> items) {
    var total = 0.0;
    for (final item in items) {
      if (!item.isLowStock || item.unitCost == null) continue;
      final needed = (item.reorderThreshold - item.quantity) + 1;
      total += needed * item.unitCost!;
    }
    return total;
  }

  static List<ConsumableRecord> expiringWithin(
    List<ConsumableRecord> items, {
    required DateTime now,
    int days = 30,
  }) {
    final horizon = now.add(Duration(days: days));
    return items
        .where((i) => i.expiryDate != null && !i.expiryDate!.isAfter(horizon))
        .toList()
      ..sort((a, b) => a.expiryDate!.compareTo(b.expiryDate!));
  }

  static List<ConsumableRecord> filterByCategory(
    List<ConsumableRecord> items,
    ConsumableCategory? category,
  ) {
    if (category == null) return items;
    return items.where((i) => i.category == category).toList();
  }

  static List<ConsumableRecord> search(
    List<ConsumableRecord> items,
    String query,
  ) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return items;
    return items
        .where(
          (i) =>
              i.name.toLowerCase().contains(q) ||
              i.category.label.toLowerCase().contains(q),
        )
        .toList();
  }

  /// Shopping-list text for low-stock items, ready to share or copy.
  static String shoppingListText(List<ConsumableRecord> items) {
    final low = lowStock(items);
    if (low.isEmpty) return 'Nothing to restock.';
    final lines = ['HomeKeep restock list'];
    for (final item in low) {
      lines.add(
        '- ${item.name}: ${item.quantity} ${item.unit} left (reorder at ${item.reorderThreshold})',
      );
    }
    return lines.join('\n');
  }
}
