import 'package:drift/drift.dart';

import '../domain/models/consumable.dart';
import 'homekeep_database.dart';
import 'homekeep_repository.dart';

/// Input payload for creating or updating a consumable.
class ConsumableDraft {
  const ConsumableDraft({
    required this.name,
    required this.category,
    this.roomId,
    required this.quantity,
    required this.unit,
    required this.reorderThreshold,
    this.unitCost,
    this.expiryDate,
    this.notes,
  });

  final String name;
  final ConsumableCategory category;
  final int? roomId;
  final double quantity;
  final String unit;
  final double reorderThreshold;
  final double? unitCost;
  final DateTime? expiryDate;
  final String? notes;
}

/// Consumables inventory CRUD with quick quantity adjustment.
extension ConsumableRepository on HomeKeepRepository {
  Stream<List<ConsumableRecord>> watchConsumables() =>
      (db.select(db.consumables)..orderBy([(t) => OrderingTerm.asc(t.name)]))
          .watch()
          .map((rows) => rows.map(mapConsumableRow).toList());

  Future<int> createConsumable(ConsumableDraft draft) {
    final now = nowForWrite;
    return db
        .into(db.consumables)
        .insert(
          ConsumablesCompanion.insert(
            name: draft.name.trim(),
            category: Value(draft.category.storageKey),
            roomId: Value(draft.roomId),
            quantity: Value(draft.quantity < 0 ? 0 : draft.quantity),
            unit: Value(draft.unit.trim().isEmpty ? 'pcs' : draft.unit.trim()),
            reorderThreshold: Value(
              draft.reorderThreshold < 0 ? 0 : draft.reorderThreshold,
            ),
            unitCost: Value(draft.unitCost),
            expiryDate: Value(draft.expiryDate),
            notes: Value(_blankToNull(draft.notes)),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  Future<void> updateConsumable(int id, ConsumableDraft draft) async {
    await (db.update(db.consumables)..where((t) => t.id.equals(id))).write(
      ConsumablesCompanion(
        name: Value(draft.name.trim()),
        category: Value(draft.category.storageKey),
        roomId: Value(draft.roomId),
        quantity: Value(draft.quantity < 0 ? 0 : draft.quantity),
        unit: Value(draft.unit.trim().isEmpty ? 'pcs' : draft.unit.trim()),
        reorderThreshold: Value(
          draft.reorderThreshold < 0 ? 0 : draft.reorderThreshold,
        ),
        unitCost: Value(draft.unitCost),
        expiryDate: Value(draft.expiryDate),
        notes: Value(_blankToNull(draft.notes)),
        updatedAt: Value(nowForWrite),
      ),
    );
  }

  /// Adjusts quantity by [delta], clamped at zero. Returns new quantity.
  Future<double> adjustConsumableQuantity(int id, double delta) async {
    final row = await (db.select(
      db.consumables,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (row == null) return 0;
    final next = row.quantity + delta;
    final clamped = next < 0 ? 0.0 : next;
    await (db.update(db.consumables)..where((t) => t.id.equals(id))).write(
      ConsumablesCompanion(
        quantity: Value(clamped),
        updatedAt: Value(nowForWrite),
      ),
    );
    return clamped;
  }

  Future<void> deleteConsumable(int id) async {
    await (db.delete(db.consumables)..where((t) => t.id.equals(id))).go();
  }
}

String? _blankToNull(String? value) {
  final trimmed = value?.trim();
  return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
}

ConsumableRecord mapConsumableRow(Consumable row) => ConsumableRecord(
  id: row.id,
  name: row.name,
  category: ConsumableCategory.fromStorage(row.category),
  roomId: row.roomId,
  quantity: row.quantity,
  unit: row.unit,
  reorderThreshold: row.reorderThreshold,
  unitCost: row.unitCost,
  expiryDate: row.expiryDate,
  notes: row.notes,
  createdAt: row.createdAt,
  updatedAt: row.updatedAt,
);
