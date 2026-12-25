/// Types of service, repair, or history entries logged for an item or home.
enum ServiceType {
  maintenance('maintenance', 'Maintenance'),
  repair('repair', 'Repair'),
  inspection('inspection', 'Inspection'),
  installation('installation', 'Installation'),
  other('other', 'Other');

  const ServiceType(this.storageKey, this.label);

  final String storageKey;
  final String label;

  static ServiceType fromStorage(String? value) {
    for (final type in ServiceType.values) {
      if (type.storageKey == value) return type;
    }
    return ServiceType.other;
  }

  static bool isValidStorageKey(String? value) {
    if (value == null) return false;
    return ServiceType.values.any((t) => t.storageKey == value);
  }
}
