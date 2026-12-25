import 'item_category.dart';

/// Scope a monthly maintenance budget applies to.
enum BudgetScope {
  home('home', 'Whole home'),
  room('room', 'Room'),
  category('category', 'Category');

  const BudgetScope(this.storageKey, this.label);

  final String storageKey;
  final String label;

  static BudgetScope fromStorage(String? value) {
    for (final scope in BudgetScope.values) {
      if (scope.storageKey == value) return scope;
    }
    return BudgetScope.home;
  }
}

/// Immutable domain model for a monthly maintenance budget.
class BudgetRecord {
  const BudgetRecord({
    required this.id,
    required this.name,
    required this.scope,
    this.roomId,
    this.category,
    required this.monthlyLimit,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String name;
  final BudgetScope scope;
  final int? roomId;
  final ItemCategory? category;
  final double monthlyLimit;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  String get scopeLabel {
    switch (scope) {
      case BudgetScope.home:
        return 'Whole home';
      case BudgetScope.room:
        return 'Room budget';
      case BudgetScope.category:
        return '${category?.label ?? 'Category'} budget';
    }
  }
}
