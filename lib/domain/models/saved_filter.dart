import '../logic/item_query.dart';
import 'item_category.dart';

/// A user-saved item list filter.
class SavedFilterRecord {
  const SavedFilterRecord({
    required this.id,
    required this.name,
    required this.query,
    this.roomId,
    this.category,
    required this.sort,
    required this.includeArchived,
    required this.createdAt,
  });

  final int id;
  final String name;
  final String query;
  final int? roomId;
  final ItemCategory? category;
  final ItemSort sort;
  final bool includeArchived;
  final DateTime createdAt;

  ItemFilter toItemFilter() => ItemFilter(
    query: query,
    roomId: roomId,
    category: category,
    includeArchived: includeArchived,
    sort: sort,
  );

  String describe(String? roomName) {
    final parts = <String>[
      if (query.trim().isNotEmpty) '"${query.trim()}"',
      if (roomName != null) roomName,
      if (category != null) category!.label,
      if (includeArchived) 'incl. archived',
      'sort: ${sort.label}',
    ];
    return parts.join(' · ');
  }

  static ItemSort sortFromStorage(String? value) {
    for (final sort in ItemSort.values) {
      if (sort.name == value) return sort;
    }
    return ItemSort.nameAsc;
  }
}
