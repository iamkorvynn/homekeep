import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/deep_stats_calculator.dart';
import 'package:homekeep/domain/models/due_status.dart';
import 'package:homekeep/domain/models/home_records.dart';
import 'package:homekeep/domain/models/item_category.dart';
import 'package:homekeep/domain/models/service_type.dart';

HomeItemRecord item({int id = 1, DateTime? warranty, bool archived = false}) =>
    HomeItemRecord(
      id: id,
      name: 'Item $id',
      category: ItemCategory.hvac,
      warrantyExpiryDate: warranty,
      isArchived: archived,
      createdAt: DateTime(2024, 1, 1),
      updatedAt: DateTime(2024, 1, 1),
    );

ServiceLogRecord log({
  int? itemId,
  required DateTime at,
  double? cost,
  String? provider,
  bool skipped = false,
}) => ServiceLogRecord(
  id: at.microsecondsSinceEpoch % 100000,
  itemId: itemId,
  title: 'Work',
  serviceType: ServiceType.maintenance,
  performedAt: at,
  cost: cost,
  provider: provider,
  wasSkipped: skipped,
);

ScheduledTaskView taskView(DueStatus status, int daysFromToday) =>
    ScheduledTaskView(
      task: MaintenanceTaskRecord(
        id: daysFromToday,
        title: 'Task',
        intervalDays: 30,
        startDate: DateTime(2026, 1, 1),
        nextDueAt: DateTime(2026, 6, 15).add(Duration(days: daysFromToday)),
      ),
      effectiveDueDate: DateTime(
        2026,
        6,
        15,
      ).add(Duration(days: daysFromToday)),
      status: status,
      daysFromToday: daysFromToday,
    );

void main() {
  final now = DateTime(2026, 6, 15);

  test('warranty horizon buckets', () {
    final horizon = DeepStatsCalculator.warrantyHorizon([
      item(id: 1, warranty: DateTime(2026, 6, 1)),
      item(id: 2, warranty: DateTime(2026, 7, 1)),
      item(id: 3, warranty: DateTime(2026, 8, 15)),
      item(id: 4, warranty: DateTime(2027, 1, 1)),
      item(id: 5, warranty: DateTime(2028, 1, 1)),
      item(id: 6),
      item(id: 7, warranty: DateTime(2026, 6, 1), archived: true),
    ], now: now);
    expect(horizon.expired, 1);
    expect(horizon.within30, 1);
    expect(horizon.within90, 1);
    expect(horizon.within365, 1);
    expect(horizon.beyond365, 1);
    expect(horizon.none, 1);
    expect(horizon.total, 6);
  });

  test('spend, YoY, completion, providers, shares', () {
    final stats = DeepStatsCalculator.summarize(
      items: [item(id: 1)],
      activeTasks: const [],
      logs: [
        log(itemId: 1, at: DateTime(2026, 3, 1), cost: 300, provider: 'Ace'),
        log(itemId: 1, at: DateTime(2025, 3, 1), cost: 200, provider: 'Ace'),
        log(at: DateTime(2026, 4, 1), skipped: true),
      ],
      now: now,
    );
    expect(stats.spendThisYear, 300);
    expect(stats.spendLastYearSamePeriod, 200);
    expect(stats.yearOverYearChange, 0.5);
    expect(stats.completionRate, closeTo(2 / 3, 0.001));
    expect(stats.averageCostPerCompletion, 250);
    expect(stats.categorySpendShare[ItemCategory.hvac], 1);
    expect(stats.topProviders.single.provider, 'Ace');
    expect(stats.topProviders.single.jobs, 2);
    expect(stats.busiestMonth!.amount, 300);
  });

  test('overdue risk scoring', () {
    final calm = DeepStatsCalculator.summarize(
      items: const [],
      activeTasks: [taskView(DueStatus.upcoming, 10)],
      logs: const [],
      now: now,
    );
    expect(calm.overdueRiskScore, 0);
    expect(DeepStatsCalculator.riskLabel(0), 'Low risk');

    final risky = DeepStatsCalculator.summarize(
      items: const [],
      activeTasks: [
        taskView(DueStatus.overdue, -20),
        taskView(DueStatus.overdue, -10),
        taskView(DueStatus.dueToday, 0),
      ],
      logs: const [],
      now: now,
    );
    // 2*18 + 6 + avg overdue 15 = 57.
    expect(risky.overdueRiskScore, 57);
    expect(DeepStatsCalculator.riskLabel(57), 'Elevated');
    expect(DeepStatsCalculator.riskLabel(90), 'High risk');
  });

  test('empty data is safe', () {
    final stats = DeepStatsCalculator.summarize(
      items: const [],
      activeTasks: const [],
      logs: const [],
      now: now,
    );
    expect(stats.spendThisYear, 0);
    expect(stats.yearOverYearChange, isNull);
    expect(stats.completionRate, isNull);
    expect(stats.busiestMonth, isNull);
    expect(stats.monthlySpend.length, 12);
  });
}
