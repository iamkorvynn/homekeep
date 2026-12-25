import 'package:drift/drift.dart';

import '../domain/logic/item_query.dart';
import '../domain/models/item_category.dart';
import '../domain/models/saved_filter.dart';
import 'homekeep_database.dart';
import 'homekeep_repository.dart';

/// Input payload for saving a filter.
class SavedFilterDraft {
  const SavedFilterDraft({
    required this.name,
    required this.query,
    this.roomId,
    this.category,
    required this.sort,
    required this.includeArchived,
  });

  final String name;
  final String query;
  final int? roomId;
  final ItemCategory? category;
  final ItemSort sort;
  final bool includeArchived;

  factory SavedFilterDraft.fromFilter(String name, ItemFilter filter) {
    return SavedFilterDraft(
      name: name,
      query: filter.query,
      roomId: filter.roomId,
      category: filter.category,
      sort: filter.sort,
      includeArchived: filter.includeArchived,
    );
  }
}

/// Saved-filter CRUD.
extension SavedFilterRepository on HomeKeepRepository {
  Stream<List<SavedFilterRecord>> watchSavedFilters() =>
      (db.select(db.savedFilters)..orderBy([(t) => OrderingTerm.asc(t.name)]))
          .watch()
          .map((rows) => rows.map(mapSavedFilterRow).toList());

  Future<int> createSavedFilter(SavedFilterDraft draft) {
    return db
        .into(db.savedFilters)
        .insert(
          SavedFiltersCompanion.insert(
            name: draft.name.trim(),
            query: Value(draft.query.trim()),
            roomId: Value(draft.roomId),
            category: Value(draft.category?.storageKey),
            sortKey: Value(draft.sort.name),
            includeArchived: Value(draft.includeArchived),
            createdAt: nowForWrite,
          ),
        );
  }

  Future<void> deleteSavedFilter(int id) async {
    await (db.delete(db.savedFilters)..where((t) => t.id.equals(id))).go();
  }
}

SavedFilterRecord mapSavedFilterRow(SavedFilter row) => SavedFilterRecord(
  id: row.id,
  name: row.name,
  query: row.query,
  roomId: row.roomId,
  category: row.category == null
      ? null
      : ItemCategory.fromStorage(row.category),
  sort: SavedFilterRecord.sortFromStorage(row.sortKey),
  includeArchived: row.includeArchived,
  createdAt: row.createdAt,
);
