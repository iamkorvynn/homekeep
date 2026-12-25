import 'package:drift/drift.dart';

import '../domain/models/budget.dart';
import '../domain/models/item_category.dart';
import 'homekeep_database.dart';
import 'homekeep_repository.dart';

/// Input payload for creating or updating a budget.
class BudgetDraft {
  const BudgetDraft({
    required this.name,
    required this.scope,
    this.roomId,
    this.category,
    required this.monthlyLimit,
    this.notes,
  });

  final String name;
  final BudgetScope scope;
  final int? roomId;
  final ItemCategory? category;
  final double monthlyLimit;
  final String? notes;
}

/// Budget CRUD on [HomeKeepRepository].
extension BudgetRepository on HomeKeepRepository {
  Stream<List<BudgetRecord>> watchBudgets() =>
      (db.select(db.budgets)..orderBy([(t) => OrderingTerm.asc(t.name)]))
          .watch()
          .map((rows) => rows.map(mapBudgetRow).toList());

  Future<int> createBudget(BudgetDraft draft) {
    final now = nowForWrite;
    return db
        .into(db.budgets)
        .insert(
          BudgetsCompanion.insert(
            name: draft.name.trim(),
            scope: Value(draft.scope.storageKey),
            roomId: Value(
              draft.scope == BudgetScope.room ? draft.roomId : null,
            ),
            category: Value(
              draft.scope == BudgetScope.category
                  ? draft.category?.storageKey
                  : null,
            ),
            monthlyLimit: draft.monthlyLimit,
            notes: Value(_blankToNull(draft.notes)),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  Future<void> updateBudget(int budgetId, BudgetDraft draft) async {
    await (db.update(db.budgets)..where((t) => t.id.equals(budgetId))).write(
      BudgetsCompanion(
        name: Value(draft.name.trim()),
        scope: Value(draft.scope.storageKey),
        roomId: Value(draft.scope == BudgetScope.room ? draft.roomId : null),
        category: Value(
          draft.scope == BudgetScope.category
              ? draft.category?.storageKey
              : null,
        ),
        monthlyLimit: Value(draft.monthlyLimit),
        notes: Value(_blankToNull(draft.notes)),
        updatedAt: Value(nowForWrite),
      ),
    );
  }

  Future<void> deleteBudget(int budgetId) async {
    await (db.delete(db.budgets)..where((t) => t.id.equals(budgetId))).go();
  }
}

String? _blankToNull(String? value) {
  final trimmed = value?.trim();
  return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
}

/// Maps a Drift budget row to the domain model (shared with backup export).
BudgetRecord mapBudgetRow(Budget row) => BudgetRecord(
  id: row.id,
  name: row.name,
  scope: BudgetScope.fromStorage(row.scope),
  roomId: row.roomId,
  category: row.category == null
      ? null
      : ItemCategory.fromStorage(row.category),
  monthlyLimit: row.monthlyLimit,
  notes: row.notes,
  createdAt: row.createdAt,
  updatedAt: row.updatedAt,
);
