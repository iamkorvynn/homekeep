/// Code-level categories for household appliances and systems.
enum ItemCategory {
  appliance('appliance', 'Appliance', 'Appliance'),
  hvac('hvac', 'HVAC', 'HVAC'),
  plumbing('plumbing', 'Plumbing', 'Plumbing'),
  electrical('electrical', 'Electrical', 'Electric'),
  structure('structure', 'Structure', 'Structure'),
  security('security', 'Security', 'Security'),
  other('other', 'Other', 'Other');

  const ItemCategory(this.storageKey, this.label, this.shortLabel);

  final String storageKey;
  final String label;
  final String shortLabel;

  static ItemCategory fromStorage(String? value) {
    for (final cat in ItemCategory.values) {
      if (cat.storageKey == value) return cat;
    }
    return ItemCategory.other;
  }

  static bool isValidStorageKey(String? value) {
    if (value == null) return false;
    return ItemCategory.values.any((c) => c.storageKey == value);
  }
}
