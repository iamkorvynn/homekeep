import 'package:drift/drift.dart';

import '../domain/models/meter_reading.dart';
import 'homekeep_database.dart';
import 'homekeep_repository.dart';

/// Input payload for a meter reading.
class MeterReadingDraft {
  const MeterReadingDraft({
    required this.meterType,
    required this.reading,
    required this.unit,
    required this.readAt,
    this.costPerUnit,
    this.notes,
  });

  final MeterType meterType;
  final double reading;
  final String unit;
  final DateTime readAt;
  final double? costPerUnit;
  final String? notes;
}

/// Meter reading CRUD.
extension MeterRepository on HomeKeepRepository {
  Stream<List<MeterReadingRecord>> watchMeterReadings() =>
      (db.select(db.meterReadings)
            ..orderBy([(t) => OrderingTerm.desc(t.readAt)]))
          .watch()
          .map((rows) => rows.map(mapMeterReadingRow).toList());

  Future<int> createMeterReading(MeterReadingDraft draft) {
    return db
        .into(db.meterReadings)
        .insert(
          MeterReadingsCompanion.insert(
            meterType: draft.meterType.storageKey,
            reading: draft.reading,
            unit: Value(
              draft.unit.trim().isEmpty
                  ? draft.meterType.defaultUnit
                  : draft.unit.trim(),
            ),
            readAt: draft.readAt,
            costPerUnit: Value(draft.costPerUnit),
            notes: Value(_blankToNull(draft.notes)),
            createdAt: nowForWrite,
          ),
        );
  }

  Future<void> deleteMeterReading(int id) async {
    await (db.delete(db.meterReadings)..where((t) => t.id.equals(id))).go();
  }
}

String? _blankToNull(String? value) {
  final trimmed = value?.trim();
  return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
}

MeterReadingRecord mapMeterReadingRow(MeterReading row) => MeterReadingRecord(
  id: row.id,
  meterType: MeterType.fromStorage(row.meterType),
  reading: row.reading,
  unit: row.unit,
  readAt: row.readAt,
  costPerUnit: row.costPerUnit,
  notes: row.notes,
  createdAt: row.createdAt,
);
