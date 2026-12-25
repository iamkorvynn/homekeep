import '../models/budget.dart';
import '../models/home_records.dart';
import '../models/item_category.dart';

/// Health of a budget for the current month.
enum BudgetHealth {
  under('Under budget'),
  nearLimit('Near limit'),
  over('Over budget');

  const BudgetHealth(this.label);
  final String label;
}

/// Derived status of one budget against actual service spend.
class BudgetStatus {
  const BudgetStatus({
    required this.budget,
    required this.spentThisMonth,
    required this.forecastThisMonth,
  });

  final BudgetRecord budget;
  final double spentThisMonth;

  /// Projected full-month spend at the current daily pace.
  final double forecastThisMonth;

  double get remaining => budget.monthlyLimit - spentThisMonth;

  double get utilization =>
      budget.monthlyLimit <= 0 ? 0 : spentThisMonth / budget.monthlyLimit;

  BudgetHealth get health {
    if (utilization >= 1) return BudgetHealth.over;
    if (utilization >= 0.8) return BudgetHealth.nearLimit;
    return BudgetHealth.under;
  }
}

/// One month of historical maintenance spend.
class MonthlySpend {
  const MonthlySpend({required this.month, required this.amount});
  final DateTime month;
  final double amount;
}

/// Pure budget and cost-forecasting logic over service-log spend.
abstract final class BudgetCalculator {
  static bool _inMonth(DateTime date, DateTime month) =>
      date.year == month.year && date.month == month.month;

  static bool _matches(
    BudgetRecord budget,
    ServiceLogRecord log,
    Map<int, HomeItemRecord> itemsById,
  ) {
    switch (budget.scope) {
      case BudgetScope.home:
        return true;
      case BudgetScope.room:
        if (log.roomId != null) return log.roomId == budget.roomId;
        final item = log.itemId == null ? null : itemsById[log.itemId];
        return item?.roomId == budget.roomId;
      case BudgetScope.category:
        final item = log.itemId == null ? null : itemsById[log.itemId];
        return item?.category == budget.category;
    }
  }

  /// Actual spend counting toward [budget] in [month].
  static double spendInMonth(
    BudgetRecord budget,
    List<ServiceLogRecord> logs,
    List<HomeItemRecord> items, {
    required DateTime month,
  }) {
    final itemsById = {for (final i in items) i.id: i};
    var total = 0.0;
    for (final log in logs) {
      if (log.wasSkipped || log.cost == null) continue;
      if (!_inMonth(log.performedAt, month)) continue;
      if (_matches(budget, log, itemsById)) total += log.cost!;
    }
    return total;
  }

  /// Days elapsed / days in month, clamped for pace forecasting.
  static double monthProgress(DateTime now) {
    final daysInMonth = DateTime(now.year, now.month + 1, 0).day;
    return (now.day / daysInMonth).clamp(0.03, 1.0);
  }

  static BudgetStatus statusFor(
    BudgetRecord budget,
    List<ServiceLogRecord> logs,
    List<HomeItemRecord> items, {
    required DateTime now,
  }) {
    final spent = spendInMonth(budget, logs, items, month: now);
    return BudgetStatus(
      budget: budget,
      spentThisMonth: spent,
      forecastThisMonth: spent / monthProgress(now),
    );
  }

  static List<BudgetStatus> statuses(
    List<BudgetRecord> budgets,
    List<ServiceLogRecord> logs,
    List<HomeItemRecord> items, {
    required DateTime now,
  }) {
    final result =
        budgets.map((b) => statusFor(b, logs, items, now: now)).toList()
          ..sort((a, b) => b.utilization.compareTo(a.utilization));
    return result;
  }

  /// Trailing [months] of total maintenance spend, oldest first.
  static List<MonthlySpend> monthlyHistory(
    List<ServiceLogRecord> logs, {
    required DateTime now,
    int months = 6,
  }) {
    return [
      for (var i = months - 1; i >= 0; i--)
        MonthlySpend(
          month: DateTime(now.year, now.month - i),
          amount: logs
              .where(
                (l) =>
                    !l.wasSkipped &&
                    l.cost != null &&
                    _inMonth(l.performedAt, DateTime(now.year, now.month - i)),
              )
              .fold(0.0, (sum, l) => sum + l.cost!),
        ),
    ];
  }

  /// Forecast for next month: mean of the last three complete months blended
  /// with the linear trend across them. Never negative.
  static double forecastNextMonth(
    List<ServiceLogRecord> logs, {
    required DateTime now,
  }) {
    final history = monthlyHistory(logs, now: now, months: 4);
    final complete = history.sublist(0, 3).map((m) => m.amount).toList();
    if (complete.every((a) => a == 0)) return 0;
    final mean = complete.reduce((a, b) => a + b) / complete.length;
    final trend = (complete.last - complete.first) / 2;
    final forecast = mean + trend * 0.5;
    return forecast < 0 ? 0 : forecast;
  }

  /// Projected spend for the remainder of the current year.
  static double forecastRestOfYear(
    List<ServiceLogRecord> logs, {
    required DateTime now,
  }) {
    final perMonth = forecastNextMonth(logs, now: now);
    final monthsLeft = 12 - now.month;
    final spentThisMonth = monthlyHistory(
      logs,
      now: now,
      months: 1,
    ).fold(0.0, (sum, m) => sum + m.amount);
    return spentThisMonth + perMonth * monthsLeft;
  }

  static double totalMonthlyLimit(List<BudgetRecord> budgets) =>
      budgets.fold(0.0, (sum, b) => sum + b.monthlyLimit);

  static int overBudgetCount(List<BudgetStatus> statuses) =>
      statuses.where((s) => s.health == BudgetHealth.over).length;

  /// Spend this month grouped by item category (unassigned logs excluded).
  static Map<ItemCategory, double> categorySpendThisMonth(
    List<ServiceLogRecord> logs,
    List<HomeItemRecord> items, {
    required DateTime now,
  }) {
    final itemsById = {for (final i in items) i.id: i};
    final result = <ItemCategory, double>{};
    for (final log in logs) {
      if (log.wasSkipped || log.cost == null) continue;
      if (!_inMonth(log.performedAt, now)) continue;
      final item = log.itemId == null ? null : itemsById[log.itemId];
      if (item == null) continue;
      result[item.category] = (result[item.category] ?? 0) + log.cost!;
    }
    return result;
  }

  /// Spend this month grouped by room id (null key = unassigned).
  static Map<int?, double> roomSpendThisMonth(
    List<ServiceLogRecord> logs,
    List<HomeItemRecord> items, {
    required DateTime now,
  }) {
    final itemsById = {for (final i in items) i.id: i};
    final result = <int?, double>{};
    for (final log in logs) {
      if (log.wasSkipped || log.cost == null) continue;
      if (!_inMonth(log.performedAt, now)) continue;
      final roomId =
          log.roomId ??
          (log.itemId == null ? null : itemsById[log.itemId]?.roomId);
      result[roomId] = (result[roomId] ?? 0) + log.cost!;
    }
    return result;
  }
}
