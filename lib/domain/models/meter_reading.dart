/// Utility meter kind.
enum MeterType {
  energy('energy', 'Energy', 'kWh'),
  water('water', 'Water', 'm³'),
  gas('gas', 'Gas', 'm³');

  const MeterType(this.storageKey, this.label, this.defaultUnit);
  final String storageKey;
  final String label;
  final String defaultUnit;

  static MeterType fromStorage(String? value) {
    for (final type in MeterType.values) {
      if (type.storageKey == value) return type;
    }
    return MeterType.energy;
  }
}

/// One user-entered utility meter reading.
class MeterReadingRecord {
  const MeterReadingRecord({
    required this.id,
    required this.meterType,
    required this.reading,
    required this.unit,
    required this.readAt,
    this.costPerUnit,
    this.notes,
    required this.createdAt,
  });

  final int id;
  final MeterType meterType;
  final double reading;
  final String unit;
  final DateTime readAt;
  final double? costPerUnit;
  final String? notes;
  final DateTime createdAt;
}
