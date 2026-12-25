/// Category of a consumable or spare part.
enum ConsumableCategory {
  general('general', 'General'),
  filters('filters', 'Filters'),
  cleaning('cleaning', 'Cleaning'),
  plumbing('plumbing', 'Plumbing'),
  electrical('electrical', 'Electrical'),
  hvac('hvac', 'HVAC'),
  garden('garden', 'Garden'),
  safety('safety', 'Safety');

  const ConsumableCategory(this.storageKey, this.label);
  final String storageKey;
  final String label;

  static ConsumableCategory fromStorage(String? value) {
    for (final category in ConsumableCategory.values) {
      if (category.storageKey == value) return category;
    }
    return ConsumableCategory.general;
  }
}

/// Immutable consumable / spare inventory entry.
class ConsumableRecord {
  const ConsumableRecord({
    required this.id,
    required this.name,
    required this.category,
    this.roomId,
    required this.quantity,
    required this.unit,
    required this.reorderThreshold,
    this.unitCost,
    this.expiryDate,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String name;
  final ConsumableCategory category;
  final int? roomId;
  final double quantity;
  final String unit;
  final double reorderThreshold;
  final double? unitCost;
  final DateTime? expiryDate;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  bool get isLowStock => quantity <= reorderThreshold;
  bool get isOutOfStock => quantity <= 0;
  double get stockValue => quantity * (unitCost ?? 0);
}
