import '../models/home_records.dart';
import '../models/item_category.dart';

/// Sorting modes for the items list.
enum ItemSort {
  nameAsc('Name (A–Z)'),
  warrantyExpiry('Warranty expiry'),
  nextDue('Next task due'),
  recentlyAdded('Recently added');

  const ItemSort(this.label);

  final String label;
}

/// Filter + sort configuration for querying home items.
class ItemFilter {
  const ItemFilter({
    this.query = '',
    this.roomId,
    this.unassignedOnly = false,
    this.category,
    this.includeArchived = false,
    this.sort = ItemSort.nameAsc,
  });

  final String query;
  final int? roomId;
  final bool unassignedOnly;
  final ItemCategory? category;
  final bool includeArchived;
  final ItemSort sort;

  bool get hasActiveFilters =>
      query.trim().isNotEmpty ||
      roomId != null ||
      unassignedOnly ||
      category != null ||
      includeArchived;

  ItemFilter copyWith({
    String? query,
    int? roomId,
    bool clearRoom = false,
    bool? unassignedOnly,
    ItemCategory? category,
    bool clearCategory = false,
    bool? includeArchived,
    ItemSort? sort,
  }) {
    return ItemFilter(
      query: query ?? this.query,
      roomId: clearRoom ? null : (roomId ?? this.roomId),
      unassignedOnly: unassignedOnly ?? this.unassignedOnly,
      category: clearCategory ? null : (category ?? this.category),
      includeArchived: includeArchived ?? this.includeArchived,
      sort: sort ?? this.sort,
    );
  }
}

/// Pure query, filter, and sort engine for [ItemWithSummary] lists.
abstract final class ItemQueryEngine {
  static List<ItemWithSummary> apply(
    List<ItemWithSummary> items,
    ItemFilter filter,
  ) {
    final needle = filter.query.trim().toLowerCase();

    final filtered = items.where((summary) {
      final item = summary.item;
      if (!filter.includeArchived && item.isArchived) return false;
      if (filter.unassignedOnly && item.roomId != null) return false;
      if (filter.roomId != null && item.roomId != filter.roomId) return false;
      if (filter.category != null && item.category != filter.category) {
        return false;
      }

      if (needle.isNotEmpty) {
        final haystack = [
          item.name,
          item.brand,
          item.model,
          item.serialNumber,
          summary.room?.name,
          item.category.label,
        ].whereType<String>().join(' ').toLowerCase();
        if (!haystack.contains(needle)) return false;
      }
      return true;
    }).toList();

    filtered.sort((a, b) => _compare(a, b, filter.sort));
    return filtered;
  }

  static int _compare(ItemWithSummary a, ItemWithSummary b, ItemSort sort) {
    switch (sort) {
      case ItemSort.nameAsc:
        final cmp = a.item.name.toLowerCase().compareTo(b.item.name.toLowerCase());
        if (cmp != 0) return cmp;
        return a.item.id.compareTo(b.item.id);

      case ItemSort.warrantyExpiry:
        final ea = a.item.warrantyExpiryDate;
        final eb = b.item.warrantyExpiryDate;
        if (ea == null && eb == null) {
          return a.item.name.toLowerCase().compareTo(b.item.name.toLowerCase());
        }
        if (ea == null) return 1;
        if (eb == null) return -1;
        final cmp = ea.compareTo(eb);
        if (cmp != 0) return cmp;
        return a.item.name.toLowerCase().compareTo(b.item.name.toLowerCase());

      case ItemSort.nextDue:
        final da = a.nextDueAt;
        final db = b.nextDueAt;
        if (da == null && db == null) {
          return a.item.name.toLowerCase().compareTo(b.item.name.toLowerCase());
        }
        if (da == null) return 1;
        if (db == null) return -1;
        final cmp = da.compareTo(db);
        if (cmp != 0) return cmp;
        return a.item.name.toLowerCase().compareTo(b.item.name.toLowerCase());

      case ItemSort.recentlyAdded:
        final cmp = b.item.createdAt.compareTo(a.item.createdAt);
        if (cmp != 0) return cmp;
        return b.item.id.compareTo(a.item.id);
    }
  }

  /// Counts active items by category.
  static Map<ItemCategory, int> countByCategory(List<HomeItemRecord> items) {
    final counts = <ItemCategory, int>{
      for (final c in ItemCategory.values) c: 0,
    };
    for (final item in items) {
      if (item.isArchived) continue;
      counts[item.category] = (counts[item.category] ?? 0) + 1;
    }
    return counts;
  }
}
