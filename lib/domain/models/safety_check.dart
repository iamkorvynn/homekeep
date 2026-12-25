/// Kind of safety device / check.
enum SafetyType {
  smoke('smoke', 'Smoke alarm'),
  carbonMonoxide('co', 'CO alarm'),
  extinguisher('extinguisher', 'Fire extinguisher'),
  firstAid('first_aid', 'First aid kit'),
  emergencyLight('emergency_light', 'Emergency light'),
  other('other', 'Other safety');

  const SafetyType(this.storageKey, this.label);
  final String storageKey;
  final String label;

  /// Suggested test interval in days for this device kind.
  int get defaultIntervalDays {
    switch (this) {
      case SafetyType.smoke:
      case SafetyType.carbonMonoxide:
        return 30;
      case SafetyType.extinguisher:
        return 90;
      case SafetyType.firstAid:
        return 180;
      case SafetyType.emergencyLight:
        return 90;
      case SafetyType.other:
        return 90;
    }
  }

  static SafetyType fromStorage(String? value) {
    for (final type in SafetyType.values) {
      if (type.storageKey == value) return type;
    }
    return SafetyType.other;
  }
}

/// Immutable safety device with test schedule and expiry.
class SafetyCheckRecord {
  const SafetyCheckRecord({
    required this.id,
    required this.name,
    required this.safetyType,
    this.roomId,
    this.itemId,
    this.installedAt,
    this.expiresAt,
    this.lastCheckedAt,
    required this.intervalDays,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String name;
  final SafetyType safetyType;
  final int? roomId;
  final int? itemId;
  final DateTime? installedAt;
  final DateTime? expiresAt;
  final DateTime? lastCheckedAt;
  final int intervalDays;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Next test due date; never-checked devices are due immediately.
  DateTime? get nextDueAt => lastCheckedAt?.add(Duration(days: intervalDays));
}
