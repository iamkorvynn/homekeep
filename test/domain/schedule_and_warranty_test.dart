import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/schedule_calculator.dart';
import 'package:homekeep/domain/logic/warranty_calculator.dart';
import 'package:homekeep/domain/models/document_type.dart';
import 'package:homekeep/domain/models/due_status.dart';
import 'package:homekeep/domain/models/home_records.dart';
import 'package:homekeep/domain/models/item_category.dart';
import 'package:homekeep/domain/models/service_type.dart';

void main() {
  final now = DateTime(2026, 12, 26);

  RoomRecord room(int id, String name) =>
      RoomRecord(id: id, name: name, createdAt: now, updatedAt: now);

  HomeItemRecord item(
    int id,
    String name, {
    int? roomId,
    bool archived = false,
    DateTime? purchaseDate,
    DateTime? warrantyExpiry,
  }) =>
      HomeItemRecord(
        id: id,
        name: name,
        roomId: roomId,
        category: ItemCategory.hvac,
        purchaseDate: purchaseDate,
        warrantyExpiryDate: warrantyExpiry,
        isArchived: archived,
        createdAt: now,
        updatedAt: now,
      );

  group('ScheduleCalculator', () {
    test('classifyDueStatus boundaries', () {
      expect(
        ScheduleCalculator.classifyDueStatus(DateTime(2026, 12, 25), now: now),
        DueStatus.overdue,
      );
      expect(
        ScheduleCalculator.classifyDueStatus(DateTime(2026, 12, 26), now: now),
        DueStatus.dueToday,
      );
      expect(
        ScheduleCalculator.classifyDueStatus(DateTime(2026, 12, 27), now: now),
        DueStatus.upcoming,
      );
    });

    test('nextDueAfterComplete adds intervalDays and clamps < 1 to 1', () {
      expect(
        ScheduleCalculator.nextDueAfterComplete(
          completedAt: now,
          intervalDays: 30,
        ),
        DateTime(2027, 1, 25),
      );
      expect(
        ScheduleCalculator.nextDueAfterComplete(
          completedAt: now,
          intervalDays: 0,
        ),
        DateTime(2026, 12, 27),
      );
    });

    test('nextDueAfterSkip advances from now when overdue, else from due', () {
      expect(
        ScheduleCalculator.nextDueAfterSkip(
          currentDueAt: DateTime(2026, 11, 1),
          intervalDays: 30,
          now: now,
        ),
        DateTime(2027, 1, 25),
      );
      expect(
        ScheduleCalculator.nextDueAfterSkip(
          currentDueAt: DateTime(2027, 1, 10),
          intervalDays: 30,
          now: now,
        ),
        DateTime(2027, 2, 9),
      );
    });

    test('snoozeUntil shifts from later of now or dueAt', () {
      expect(
        ScheduleCalculator.snoozeUntil(
          currentDueAt: DateTime(2026, 12, 1),
          days: 3,
          now: now,
        ),
        DateTime(2026, 12, 29),
      );
      expect(
        ScheduleCalculator.snoozeUntil(
          currentDueAt: DateTime(2026, 12, 30),
          days: 7,
          now: now,
        ),
        DateTime(2027, 1, 6),
      );
      expect(
        ScheduleCalculator.snoozeUntil(
          currentDueAt: now,
          days: 0,
          now: now,
        ),
        DateTime(2026, 12, 27),
      );
    });

    test('allActiveTasks skips disabled tasks and archived items, includes room/home tasks', () {
      final rooms = [room(1, 'Utility')];
      final items = [
        item(10, 'Furnace', roomId: 1),
        item(11, 'Old Boiler', roomId: 1, archived: true),
      ];
      final tasks = [
        MaintenanceTaskRecord(
          id: 1,
          itemId: 10,
          title: 'Replace filter',
          intervalDays: 90,
          startDate: now,
          nextDueAt: DateTime(2026, 12, 20),
        ),
        MaintenanceTaskRecord(
          id: 2,
          itemId: 11,
          title: 'Flush archived',
          intervalDays: 365,
          startDate: now,
          nextDueAt: DateTime(2026, 12, 20),
        ),
        MaintenanceTaskRecord(
          id: 3,
          itemId: 10,
          title: 'Disabled task',
          intervalDays: 30,
          startDate: now,
          nextDueAt: now,
          isEnabled: false,
        ),
        MaintenanceTaskRecord(
          id: 4,
          roomId: 1,
          title: 'Clean floor drain',
          intervalDays: 180,
          startDate: now,
          nextDueAt: now,
        ),
        MaintenanceTaskRecord(
          id: 5,
          title: 'Test smoke alarms',
          intervalDays: 180,
          startDate: now,
          nextDueAt: DateTime(2027, 1, 5),
        ),
      ];

      final active = ScheduleCalculator.allActiveTasks(
        items,
        rooms,
        tasks,
        now: now,
      );
      expect(active.map((t) => t.task.id).toList(), [1, 4, 5]);
      expect(active[0].status, DueStatus.overdue);
      expect(active[1].status, DueStatus.dueToday);
      expect(active[1].room?.name, 'Utility');
      expect(active[2].status, DueStatus.upcoming);
      expect(active[2].contextLabel, 'Whole home');

      final grouped = ScheduleCalculator.groupByStatus(active);
      expect(grouped[DueStatus.overdue]!.length, 1);
      expect(grouped[DueStatus.dueToday]!.length, 1);
      expect(grouped[DueStatus.upcoming]!.length, 1);
    });

    test('upcomingBuckets distributes horizons accurately', () {
      final tasks = [
        MaintenanceTaskRecord(
          id: 1,
          title: 'A',
          intervalDays: 30,
          startDate: now,
          nextDueAt: DateTime(2026, 12, 22),
        ),
        MaintenanceTaskRecord(
          id: 2,
          title: 'B',
          intervalDays: 30,
          startDate: now,
          nextDueAt: now,
        ),
        MaintenanceTaskRecord(
          id: 3,
          title: 'C',
          intervalDays: 30,
          startDate: now,
          nextDueAt: DateTime(2027, 1, 1),
        ),
        MaintenanceTaskRecord(
          id: 4,
          title: 'D',
          intervalDays: 30,
          startDate: now,
          nextDueAt: DateTime(2027, 1, 20),
        ),
        MaintenanceTaskRecord(
          id: 5,
          title: 'E',
          intervalDays: 30,
          startDate: now,
          nextDueAt: DateTime(2027, 3, 1),
        ),
        MaintenanceTaskRecord(
          id: 6,
          title: 'F',
          intervalDays: 365,
          startDate: now,
          nextDueAt: DateTime(2027, 6, 1),
        ),
      ];
      final views = ScheduleCalculator.allActiveTasks([], [], tasks, now: now);
      final buckets = ScheduleCalculator.upcomingBuckets(views);
      expect(buckets.map((b) => b.count).toList(), [1, 1, 1, 1, 1]);
      expect(buckets[0].isOverdue, isTrue);
      expect(buckets[1].isToday, isTrue);
    });

    test('summarizeItem and summarizeRoom aggregate counts and spend', () {
      final r = room(1, 'Basement');
      final i = item(
        10,
        'Dehumidifier',
        roomId: 1,
        purchaseDate: DateTime(2025, 12, 26),
        warrantyExpiry: DateTime(2027, 1, 15),
      );
      final tasks = [
        MaintenanceTaskRecord(
          id: 1,
          itemId: 10,
          title: 'Empty tank',
          intervalDays: 7,
          startDate: now,
          nextDueAt: DateTime(2026, 12, 24),
        ),
        MaintenanceTaskRecord(
          id: 2,
          itemId: 10,
          title: 'Rinse filter',
          intervalDays: 30,
          startDate: now,
          nextDueAt: now,
        ),
      ];
      final logs = [
        ServiceLogRecord(
          id: 1,
          itemId: 10,
          title: 'Tune up',
          serviceType: ServiceType.maintenance,
          performedAt: DateTime(2026, 10, 1),
          cost: 80,
        ),
        ServiceLogRecord(
          id: 2,
          itemId: 10,
          title: 'Skip',
          serviceType: ServiceType.maintenance,
          performedAt: DateTime(2026, 11, 1),
          cost: 500,
          wasSkipped: true,
        ),
        ServiceLogRecord(
          id: 3,
          itemId: 10,
          title: 'Hose replacement',
          serviceType: ServiceType.repair,
          performedAt: DateTime(2026, 12, 1),
          cost: 45,
        ),
      ];
      final docs = [
        ItemDocumentRecord(
          id: 1,
          itemId: 10,
          title: 'Manual',
          docType: DocumentType.manual,
          date: now,
          createdAt: now,
        ),
      ];

      final itemSummary = ScheduleCalculator.summarizeItem(
        i,
        [r],
        tasks,
        logs,
        docs,
        now: now,
      );
      expect(itemSummary.room?.name, 'Basement');
      expect(itemSummary.overdueTaskCount, 1);
      expect(itemSummary.dueTodayTaskCount, 1);
      expect(itemSummary.taskCount, 2);
      expect(itemSummary.warrantyStatus, WarrantyStatus.expiringSoon);
      expect(itemSummary.warrantyDaysRemaining, 20);
      expect(itemSummary.totalServiceSpend, 125);
      expect(itemSummary.lastServiceDate, DateTime(2026, 12, 1));
      expect(itemSummary.documentCount, 1);

      final views = ScheduleCalculator.allActiveTasks([i], [r], tasks, now: now);
      final roomSummary = ScheduleCalculator.summarizeRoom(r, [i], views);
      expect(roomSummary.activeItemCount, 1);
      expect(roomSummary.overdueTaskCount, 1);
      expect(roomSummary.dueTodayTaskCount, 1);
      expect(roomSummary.nextDueAt, DateTime(2026, 12, 24));
    });
  });

  group('WarrantyCalculator', () {
    final boundaryCases = <(int?, WarrantyStatus)>[
      (null, WarrantyStatus.none),
      (-10, WarrantyStatus.expired),
      (-1, WarrantyStatus.expired),
      (0, WarrantyStatus.expiringSoon),
      (15, WarrantyStatus.expiringSoon),
      (30, WarrantyStatus.expiringSoon),
      (31, WarrantyStatus.expiringQuarter),
      (90, WarrantyStatus.expiringQuarter),
      (91, WarrantyStatus.active),
      (500, WarrantyStatus.active),
    ];

    for (final (offset, expected) in boundaryCases) {
      test('classify offset=$offset -> ${expected.name}', () {
        final expiry =
            offset == null ? null : DateTime(2026, 12, 26 + offset);
        expect(WarrantyCalculator.classify(expiry, now: now), expected);
      });
    }

    test('progressFraction clamps properly with and without purchaseDate', () {
      expect(
        WarrantyCalculator.progressFraction(expiryDate: null, now: now),
        0.0,
      );
      expect(
        WarrantyCalculator.progressFraction(
          expiryDate: DateTime(2026, 12, 20),
          now: now,
        ),
        0.0,
      );
      final half = WarrantyCalculator.progressFraction(
        purchaseDate: DateTime(2026, 6, 26),
        expiryDate: DateTime(2027, 6, 26),
        now: now,
      );
      expect(half, closeTo(0.5, 0.02));

      final noPurchase = WarrantyCalculator.progressFraction(
        expiryDate: DateTime(2027, 6, 26),
        now: now,
      );
      expect(noPurchase, closeTo(182 / 365, 0.02));
    });

    test('buildEntries excludes archived by default and sorts ascending', () {
      final items = [
        item(1, 'Later', warrantyExpiry: DateTime(2027, 8, 1)),
        item(2, 'Soon', warrantyExpiry: DateTime(2027, 1, 10)),
        item(3, 'Expired', warrantyExpiry: DateTime(2026, 12, 1)),
        item(4, 'Archived', archived: true, warrantyExpiry: DateTime(2027, 1, 5)),
        item(5, 'NoWarranty'),
      ];
      final entries = WarrantyCalculator.buildEntries(items, [], now: now);
      expect(entries.map((e) => e.item.id).toList(), [3, 2, 1]);
      expect(WarrantyCalculator.expiringSoonCount(items, now: now), 1);

      final grouped = WarrantyCalculator.groupByStatus(entries);
      expect(grouped[WarrantyStatus.expired]!.length, 1);
      expect(grouped[WarrantyStatus.expiringSoon]!.length, 1);
      expect(grouped[WarrantyStatus.expiringQuarter]!.length, 0);
      expect(grouped[WarrantyStatus.active]!.length, 1);
    });
  });
}
