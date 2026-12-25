import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/budget_calculator.dart';
import 'package:homekeep/domain/models/budget.dart';
import 'package:homekeep/domain/models/home_records.dart';
import 'package:homekeep/domain/models/item_category.dart';
import 'package:homekeep/domain/models/service_type.dart';

BudgetRecord budget({
  BudgetScope scope = BudgetScope.home,
  int? roomId,
  ItemCategory? category,
  double limit = 100,
}) => BudgetRecord(
  id: 1,
  name: 'Test',
  scope: scope,
  roomId: roomId,
  category: category,
  monthlyLimit: limit,
  createdAt: DateTime(2026, 1, 1),
  updatedAt: DateTime(2026, 1, 1),
);

HomeItemRecord item({
  int id = 1,
  int? roomId,
  ItemCategory cat = ItemCategory.hvac,
}) => HomeItemRecord(
  id: id,
  name: 'Item $id',
  roomId: roomId,
  category: cat,
  createdAt: DateTime(2026, 1, 1),
  updatedAt: DateTime(2026, 1, 1),
);

ServiceLogRecord log({
  int? itemId,
  int? roomId,
  required DateTime at,
  double? cost,
  bool skipped = false,
}) => ServiceLogRecord(
  id: at.microsecondsSinceEpoch % 100000,
  itemId: itemId,
  roomId: roomId,
  title: 'Work',
  serviceType: ServiceType.maintenance,
  performedAt: at,
  cost: cost,
  wasSkipped: skipped,
);

void main() {
  final now = DateTime(2026, 6, 15);

  group('BudgetCalculator.spendInMonth', () {
    test('home scope sums current month only', () {
      final logs = [
        log(at: DateTime(2026, 6, 2), cost: 30),
        log(at: DateTime(2026, 5, 2), cost: 99),
        log(at: DateTime(2026, 6, 3), cost: 20),
      ];
      expect(
        BudgetCalculator.spendInMonth(budget(), logs, const [], month: now),
        50,
      );
    });

    test('skipped and costless logs are excluded', () {
      final logs = [
        log(at: DateTime(2026, 6, 2), cost: 30, skipped: true),
        log(at: DateTime(2026, 6, 2)),
        log(at: DateTime(2026, 6, 2), cost: 10),
      ];
      expect(
        BudgetCalculator.spendInMonth(budget(), logs, const [], month: now),
        10,
      );
    });

    test('room scope matches direct room and item room', () {
      final items = [item(id: 1, roomId: 7), item(id: 2, roomId: 8)];
      final logs = [
        log(roomId: 7, at: DateTime(2026, 6, 2), cost: 10),
        log(itemId: 1, at: DateTime(2026, 6, 2), cost: 20),
        log(itemId: 2, at: DateTime(2026, 6, 2), cost: 40),
      ];
      expect(
        BudgetCalculator.spendInMonth(
          budget(scope: BudgetScope.room, roomId: 7),
          logs,
          items,
          month: now,
        ),
        30,
      );
    });

    test('category scope matches item category', () {
      final items = [
        item(id: 1, cat: ItemCategory.hvac),
        item(id: 2, cat: ItemCategory.plumbing),
      ];
      final logs = [
        log(itemId: 1, at: DateTime(2026, 6, 2), cost: 10),
        log(itemId: 2, at: DateTime(2026, 6, 2), cost: 40),
        log(at: DateTime(2026, 6, 2), cost: 5),
      ];
      expect(
        BudgetCalculator.spendInMonth(
          budget(scope: BudgetScope.category, category: ItemCategory.hvac),
          logs,
          items,
          month: now,
        ),
        10,
      );
    });
  });

  group('status and health', () {
    test('under, near, over thresholds', () {
      BudgetStatus status(double spent) => BudgetCalculator.statusFor(
        budget(limit: 100),
        [log(at: DateTime(2026, 6, 2), cost: spent)],
        const [],
        now: now,
      );
      expect(status(50).health, BudgetHealth.under);
      expect(status(80).health, BudgetHealth.nearLimit);
      expect(status(100).health, BudgetHealth.over);
      expect(status(150).remaining, -50);
    });

    test('pace forecast extrapolates by month progress', () {
      final s = BudgetCalculator.statusFor(
        budget(limit: 1000),
        [log(at: DateTime(2026, 6, 2), cost: 150)],
        const [],
        now: DateTime(2026, 6, 15),
      );
      // June has 30 days, day 15 = 50% progress.
      expect(s.forecastThisMonth, closeTo(300, 0.01));
    });

    test('zero limit is safe', () {
      final s = BudgetCalculator.statusFor(
        budget(limit: 0),
        const [],
        const [],
        now: now,
      );
      expect(s.utilization, 0);
      expect(s.health, BudgetHealth.under);
    });
  });

  group('forecasting', () {
    test('monthly history is oldest first with zeros filled', () {
      final history = BudgetCalculator.monthlyHistory(
        [log(at: DateTime(2026, 6, 2), cost: 60)],
        now: now,
        months: 3,
      );
      expect(history.map((m) => m.amount), [0, 0, 60]);
      expect(history.last.month, DateTime(2026, 6));
    });

    test('forecast blends mean and trend', () {
      final logs = [
        log(at: DateTime(2026, 3, 2), cost: 100),
        log(at: DateTime(2026, 4, 2), cost: 200),
        log(at: DateTime(2026, 5, 2), cost: 300),
      ];
      // mean 200, trend (300-100)/2=100, forecast 200+50=250.
      expect(BudgetCalculator.forecastNextMonth(logs, now: now), 250);
    });

    test('forecast is zero with no history and never negative', () {
      expect(BudgetCalculator.forecastNextMonth(const [], now: now), 0);
      final declining = [
        log(at: DateTime(2026, 3, 2), cost: 300),
        log(at: DateTime(2026, 5, 2), cost: 10),
      ];
      expect(
        BudgetCalculator.forecastNextMonth(declining, now: now),
        greaterThanOrEqualTo(0),
      );
    });

    test('rest of year adds remaining months', () {
      final logs = [
        log(at: DateTime(2026, 3, 2), cost: 100),
        log(at: DateTime(2026, 4, 2), cost: 100),
        log(at: DateTime(2026, 5, 2), cost: 100),
        log(at: DateTime(2026, 6, 2), cost: 50),
      ];
      // forecast 100/mo, 6 months left after June, +50 spent = 650.
      expect(BudgetCalculator.forecastRestOfYear(logs, now: now), 650);
    });
  });

  group('grouping', () {
    test('category and room spend this month', () {
      final items = [item(id: 1, roomId: 7)];
      final logs = [
        log(itemId: 1, at: DateTime(2026, 6, 2), cost: 25),
        log(at: DateTime(2026, 6, 2), cost: 5),
      ];
      expect(BudgetCalculator.categorySpendThisMonth(logs, items, now: now), {
        ItemCategory.hvac: 25.0,
      });
      expect(BudgetCalculator.roomSpendThisMonth(logs, items, now: now), {
        7: 25.0,
        null: 5.0,
      });
    });

    test('total limit and over count', () {
      final statuses = BudgetCalculator.statuses(
        [budget(limit: 10), budget(limit: 1000)],
        [log(at: DateTime(2026, 6, 2), cost: 50)],
        const [],
        now: now,
      );
      expect(
        BudgetCalculator.totalMonthlyLimit(
          statuses.map((s) => s.budget).toList(),
        ),
        1010,
      );
      expect(BudgetCalculator.overBudgetCount(statuses), 1);
    });
  });
}
