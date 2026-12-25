import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/item_query.dart';
import 'package:homekeep/domain/logic/schedule_calculator.dart';
import 'package:homekeep/domain/logic/stats_calculator.dart';
import 'package:homekeep/domain/models/home_records.dart';
import 'package:homekeep/domain/models/item_category.dart';
import 'package:homekeep/domain/models/service_type.dart';

void main() {
  final now = DateTime(2026, 12, 26);
  final kitchen = RoomRecord(id: 1, name: 'Kitchen', createdAt: now, updatedAt: now);
  final basement = RoomRecord(id: 2, name: 'Basement', createdAt: now, updatedAt: now);

  final items = [
    HomeItemRecord(
      id: 1,
      name: 'Refrigerator',
      roomId: 1,
      category: ItemCategory.appliance,
      brand: 'Bosch',
      model: 'B36CL',
      serialNumber: 'SN-111',
      warrantyExpiryDate: DateTime(2027, 2, 1),
      createdAt: DateTime(2026, 1, 10),
      updatedAt: now,
    ),
    HomeItemRecord(
      id: 2,
      name: 'Furnace',
      roomId: 2,
      category: ItemCategory.hvac,
      brand: 'Lennox',
      model: 'EL296',
      serialNumber: 'SN-222',
      warrantyExpiryDate: DateTime(2027, 1, 5),
      createdAt: DateTime(2026, 5, 1),
      updatedAt: now,
    ),
    HomeItemRecord(
      id: 3,
      name: 'Sump Pump',
      roomId: null,
      category: ItemCategory.plumbing,
      brand: 'Zoeller',
      createdAt: DateTime(2026, 12, 1),
      updatedAt: now,
    ),
    HomeItemRecord(
      id: 4,
      name: 'Old Freezer',
      roomId: 2,
      category: ItemCategory.appliance,
      isArchived: true,
      createdAt: DateTime(2024, 1, 1),
      updatedAt: now,
    ),
  ];

  final tasks = [
    MaintenanceTaskRecord(
      id: 1,
      itemId: 1,
      title: 'Clean coils',
      intervalDays: 180,
      startDate: now,
      nextDueAt: DateTime(2027, 1, 20),
    ),
    MaintenanceTaskRecord(
      id: 2,
      itemId: 2,
      title: 'Replace filter',
      intervalDays: 90,
      startDate: now,
      nextDueAt: DateTime(2026, 12, 24),
    ),
  ];

  final summaries = items
      .map(
        (i) => ScheduleCalculator.summarizeItem(
          i,
          [kitchen, basement],
          tasks,
          const [],
          const [],
          now: now,
        ),
      )
      .toList();

  group('ItemQueryEngine', () {
    test('excludes archived by default and includes when toggled', () {
      final active = ItemQueryEngine.apply(summaries, const ItemFilter());
      expect(active.length, 3);

      final all = ItemQueryEngine.apply(
        summaries,
        const ItemFilter(includeArchived: true),
      );
      expect(all.length, 4);
    });

    test('searches across name, brand, model, serial, room, and category', () {
      expect(
        ItemQueryEngine.apply(summaries, const ItemFilter(query: 'bosch'))
            .single
            .item
            .id,
        1,
      );
      expect(
        ItemQueryEngine.apply(summaries, const ItemFilter(query: 'el296'))
            .single
            .item
            .id,
        2,
      );
      expect(
        ItemQueryEngine.apply(summaries, const ItemFilter(query: 'sn-111'))
            .single
            .item
            .id,
        1,
      );
      expect(
        ItemQueryEngine.apply(summaries, const ItemFilter(query: 'kitchen'))
            .single
            .item
            .id,
        1,
      );
      expect(
        ItemQueryEngine.apply(summaries, const ItemFilter(query: 'plumbing'))
            .single
            .item
            .id,
        3,
      );
    });

    test('filters by room, unassignedOnly, and category', () {
      expect(
        ItemQueryEngine.apply(summaries, const ItemFilter(roomId: 2))
            .map((s) => s.item.id)
            .toList(),
        [2],
      );
      expect(
        ItemQueryEngine.apply(summaries, const ItemFilter(unassignedOnly: true))
            .map((s) => s.item.id)
            .toList(),
        [3],
      );
      expect(
        ItemQueryEngine.apply(
          summaries,
          const ItemFilter(category: ItemCategory.appliance),
        ).map((s) => s.item.id).toList(),
        [1],
      );
    });

    test('sorts by name, warranty expiry, next due, and recently added', () {
      expect(
        ItemQueryEngine.apply(
          summaries,
          const ItemFilter(sort: ItemSort.nameAsc),
        ).map((s) => s.item.name).toList(),
        ['Furnace', 'Refrigerator', 'Sump Pump'],
      );
      expect(
        ItemQueryEngine.apply(
          summaries,
          const ItemFilter(sort: ItemSort.warrantyExpiry),
        ).map((s) => s.item.id).toList(),
        [2, 1, 3],
      );
      expect(
        ItemQueryEngine.apply(
          summaries,
          const ItemFilter(sort: ItemSort.nextDue),
        ).map((s) => s.item.id).toList(),
        [2, 1, 3],
      );
      expect(
        ItemQueryEngine.apply(
          summaries,
          const ItemFilter(sort: ItemSort.recentlyAdded),
        ).map((s) => s.item.id).toList(),
        [3, 2, 1],
      );
    });

    test('countByCategory excludes archived items', () {
      final counts = ItemQueryEngine.countByCategory(items);
      expect(counts[ItemCategory.appliance], 1);
      expect(counts[ItemCategory.hvac], 1);
      expect(counts[ItemCategory.plumbing], 1);
      expect(counts[ItemCategory.electrical], 0);
    });

    test('ItemFilter hasActiveFilters and copyWith flags', () {
      const f = ItemFilter();
      expect(f.hasActiveFilters, isFalse);
      final updated = f.copyWith(
        query: 'pump',
        roomId: 1,
        category: ItemCategory.hvac,
        includeArchived: true,
      );
      expect(updated.hasActiveFilters, isTrue);
      final cleared = updated.copyWith(clearRoom: true, clearCategory: true);
      expect(cleared.roomId, isNull);
      expect(cleared.category, isNull);
    });
  });

  group('StatsCalculator', () {
    final logs = [
      ServiceLogRecord(
        id: 1,
        itemId: 1,
        title: 'Water filter',
        serviceType: ServiceType.maintenance,
        performedAt: DateTime(2026, 12, 26),
        cost: 55,
      ),
      ServiceLogRecord(
        id: 2,
        itemId: 2,
        title: 'Blower motor repair',
        serviceType: ServiceType.repair,
        performedAt: DateTime(2026, 12, 10),
        cost: 320,
        provider: 'North Air',
      ),
      ServiceLogRecord(
        id: 3,
        itemId: 2,
        title: 'Annual inspection',
        serviceType: ServiceType.inspection,
        performedAt: DateTime(2025, 11, 2),
        cost: 120,
        provider: 'North Air',
      ),
      ServiceLogRecord(
        id: 4,
        title: 'Panel check',
        serviceType: ServiceType.inspection,
        performedAt: DateTime(2026, 6, 15),
        cost: 200,
        provider: 'Spark Co',
      ),
      ServiceLogRecord(
        id: 5,
        itemId: 1,
        title: 'Skipped coil clean',
        serviceType: ServiceType.maintenance,
        performedAt: DateTime(2026, 12, 5),
        cost: 999,
        wasSkipped: true,
      ),
    ];

    test('summarizes completions, skips, year/total spend, categories, and providers', () {
      final summary = StatsCalculator.summarize(
        items: items,
        logs: logs,
        now: now,
      );
      expect(summary.totalCompleted, 4);
      expect(summary.totalSkipped, 1);
      expect(summary.completedToday, 1);
      expect(summary.completedThisMonth, 2);
      expect(summary.totalServiceSpend, 695);
      expect(summary.spendThisYear, 575);

      expect(summary.spendByCategory.first.category, ItemCategory.hvac);
      expect(summary.spendByCategory.first.amount, 440);
      expect(summary.spendByCategory[1].category, ItemCategory.other);
      expect(summary.spendByCategory[1].amount, 200);
      expect(summary.spendByCategory[2].category, ItemCategory.appliance);
      expect(summary.spendByCategory[2].amount, 55);

      expect(summary.spendByProvider.first.provider, 'North Air');
      expect(summary.spendByProvider.first.amount, 440);
      expect(summary.spendByProvider.last.provider, 'Self / Unlisted');
      expect(summary.spendByProvider.last.amount, 55);

      expect(summary.countByServiceType[ServiceType.inspection], 2);
      expect(summary.countByServiceType[ServiceType.maintenance], 1);
      expect(summary.countByServiceType[ServiceType.repair], 1);
    });

    test('filterType narrows stats to chosen service type', () {
      final repairsOnly = StatsCalculator.summarize(
        items: items,
        logs: logs,
        now: now,
        filterType: ServiceType.repair,
      );
      expect(repairsOnly.totalCompleted, 1);
      expect(repairsOnly.totalServiceSpend, 320);
      expect(repairsOnly.totalSkipped, 0);
    });

    test('completedOnDay and totalSpend helpers ignore skipped logs', () {
      expect(StatsCalculator.completedOnDay(logs, day: now), 1);
      expect(StatsCalculator.totalSpend(logs), 695);
    });
  });
}
