import '../models/due_status.dart';
import '../models/home_records.dart';
import '../models/item_category.dart';
import 'budget_calculator.dart';

/// Warranty expiry horizon buckets.
class WarrantyHorizon {
  const WarrantyHorizon({
    required this.expired,
    required this.within30,
    required this.within90,
    required this.within365,
    required this.beyond365,
    required this.none,
  });

  final int expired;
  final int within30;
  final int within90;
  final int within365;
  final int beyond365;
  final int none;

  int get total => expired + within30 + within90 + within365 + beyond365 + none;
}

/// Deep home statistics derived from items, tasks, and service history.
class DeepStats {
  const DeepStats({
    required this.monthlySpend,
    required this.spendThisYear,
    required this.spendLastYearSamePeriod,
    required this.yearOverYearChange,
    required this.overdueRiskScore,
    required this.completionRate,
    required this.averageCostPerCompletion,
    required this.warrantyHorizon,
    required this.categorySpendShare,
    required this.topProviders,
    required this.forecastNextMonth,
    required this.busiestMonth,
  });

  final List<MonthlySpend> monthlySpend;
  final double spendThisYear;
  final double spendLastYearSamePeriod;

  /// Ratio change vs last year same period, null without last-year spend.
  final double? yearOverYearChange;

  /// 0-100 risk from overdue/due-soon task pressure.
  final int overdueRiskScore;

  /// Completed / (completed + skipped), null with no history.
  final double? completionRate;
  final double? averageCostPerCompletion;
  final WarrantyHorizon warrantyHorizon;

  /// Category share of all-time spend (0-1 each).
  final Map<ItemCategory, double> categorySpendShare;
  final List<({String provider, double amount, int jobs})> topProviders;
  final double forecastNextMonth;
  final MonthlySpend? busiestMonth;
}

/// Pure deep-statistics calculator.
abstract final class DeepStatsCalculator {
  static DeepStats summarize({
    required List<HomeItemRecord> items,
    required List<ScheduledTaskView> activeTasks,
    required List<ServiceLogRecord> logs,
    required DateTime now,
  }) {
    final monthly = BudgetCalculator.monthlyHistory(logs, now: now, months: 12);
    final completed = logs.where((l) => !l.wasSkipped).toList();
    final skipped = logs.where((l) => l.wasSkipped).length;

    double spendInYear(int year, {required bool samePeriod}) {
      return completed
          .where(
            (l) =>
                l.cost != null &&
                l.performedAt.year == year &&
                (!samePeriod ||
                    l.performedAt.month < now.month ||
                    (l.performedAt.month == now.month &&
                        l.performedAt.day <= now.day)),
          )
          .fold(0.0, (s, l) => s + l.cost!);
    }

    final thisYear = spendInYear(now.year, samePeriod: true);
    final lastYear = spendInYear(now.year - 1, samePeriod: true);

    final overdue = activeTasks
        .where((t) => t.status == DueStatus.overdue)
        .toList();
    final dueToday = activeTasks
        .where((t) => t.status == DueStatus.dueToday)
        .length;
    final overdueDays = overdue.fold(
      0,
      (s, t) => s + (t.daysFromToday < 0 ? -t.daysFromToday : 0),
    );
    // Risk: overdue count dominates, age adds pressure, due-today adds a bit.
    var risk = overdue.length * 18 + dueToday * 6;
    if (overdue.isNotEmpty) {
      risk += (overdueDays / overdue.length).clamp(0, 30).round();
    }
    risk = risk.clamp(0, 100);

    final costed = completed.where((l) => l.cost != null).toList();
    final itemsById = {for (final i in items) i.id: i};
    final categoryTotals = <ItemCategory, double>{};
    var totalSpend = 0.0;
    for (final log in costed) {
      totalSpend += log.cost!;
      final item = log.itemId == null ? null : itemsById[log.itemId];
      if (item != null) {
        categoryTotals[item.category] =
            (categoryTotals[item.category] ?? 0) + log.cost!;
      }
    }

    final providerTotals = <String, ({double amount, int jobs})>{};
    for (final log in completed) {
      final provider = log.provider?.trim();
      if (provider == null || provider.isEmpty) continue;
      final current = providerTotals[provider];
      providerTotals[provider] = (
        amount: (current?.amount ?? 0) + (log.cost ?? 0),
        jobs: (current?.jobs ?? 0) + 1,
      );
    }
    final topProviders =
        providerTotals.entries
            .map(
              (e) =>
                  (provider: e.key, amount: e.value.amount, jobs: e.value.jobs),
            )
            .toList()
          ..sort((a, b) => b.amount.compareTo(a.amount));

    MonthlySpend? busiest;
    for (final month in monthly) {
      if (busiest == null || month.amount > busiest.amount) busiest = month;
    }
    if (busiest != null && busiest.amount <= 0) busiest = null;

    return DeepStats(
      monthlySpend: monthly,
      spendThisYear: thisYear,
      spendLastYearSamePeriod: lastYear,
      yearOverYearChange: lastYear <= 0
          ? null
          : (thisYear - lastYear) / lastYear,
      overdueRiskScore: risk,
      completionRate: (completed.length + skipped) == 0
          ? null
          : completed.length / (completed.length + skipped),
      averageCostPerCompletion: costed.isEmpty
          ? null
          : costed.fold(0.0, (s, l) => s + l.cost!) / costed.length,
      warrantyHorizon: warrantyHorizon(items, now: now),
      categorySpendShare: totalSpend <= 0
          ? const {}
          : {
              for (final entry in categoryTotals.entries)
                entry.key: entry.value / totalSpend,
            },
      topProviders: topProviders.take(5).toList(),
      forecastNextMonth: BudgetCalculator.forecastNextMonth(logs, now: now),
      busiestMonth: busiest,
    );
  }

  static WarrantyHorizon warrantyHorizon(
    List<HomeItemRecord> items, {
    required DateTime now,
  }) {
    var expired = 0;
    var within30 = 0;
    var within90 = 0;
    var within365 = 0;
    var beyond365 = 0;
    var none = 0;
    for (final item in items.where((i) => !i.isArchived)) {
      final expiry = item.warrantyExpiryDate;
      if (expiry == null) {
        none++;
        continue;
      }
      final days = DateTime(
        expiry.year,
        expiry.month,
        expiry.day,
      ).difference(DateTime(now.year, now.month, now.day)).inDays;
      if (days < 0) {
        expired++;
      } else if (days <= 30) {
        within30++;
      } else if (days <= 90) {
        within90++;
      } else if (days <= 365) {
        within365++;
      } else {
        beyond365++;
      }
    }
    return WarrantyHorizon(
      expired: expired,
      within30: within30,
      within90: within90,
      within365: within365,
      beyond365: beyond365,
      none: none,
    );
  }

  static String riskLabel(int score) {
    if (score >= 70) return 'High risk';
    if (score >= 40) return 'Elevated';
    if (score >= 15) return 'Watch';
    return 'Low risk';
  }
}
