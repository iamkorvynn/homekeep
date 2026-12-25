import '../models/home_records.dart';
import '../models/item_category.dart';
import '../models/service_type.dart';
import 'date_utils.dart';

/// Aggregated spend datum for a category bar chart.
class CategorySpend {
  const CategorySpend({
    required this.category,
    required this.amount,
    required this.count,
  });

  final ItemCategory category;
  final double amount;
  final int count;
}

/// Aggregated spend datum for a service provider bar chart.
class ProviderSpend {
  const ProviderSpend({
    required this.provider,
    required this.amount,
    required this.count,
  });

  final String provider;
  final double amount;
  final int count;
}

/// Completion and spend metrics derived from service logs and items.
class HomeStatsSummary {
  const HomeStatsSummary({
    required this.totalCompleted,
    required this.totalSkipped,
    required this.completedThisMonth,
    required this.completedToday,
    required this.totalServiceSpend,
    required this.spendThisYear,
    required this.spendByCategory,
    required this.spendByProvider,
    required this.countByServiceType,
  });

  final int totalCompleted;
  final int totalSkipped;
  final int completedThisMonth;
  final int completedToday;
  final double totalServiceSpend;
  final double spendThisYear;
  final List<CategorySpend> spendByCategory;
  final List<ProviderSpend> spendByProvider;
  final Map<ServiceType, int> countByServiceType;
}

/// Pure analytics calculator for HomeKeep dashboard and history/stats screens.
abstract final class StatsCalculator {
  static HomeStatsSummary summarize({
    required List<HomeItemRecord> items,
    required List<ServiceLogRecord> logs,
    DateTime? now,
    ServiceType? filterType,
  }) {
    final ref = HomeDateUtils.dateOnly(now ?? DateTime.now());
    final itemMap = {for (final i in items) i.id: i};

    final countByType = <ServiceType, int>{
      for (final t in ServiceType.values) t: 0,
    };
    final catAmount = <ItemCategory, double>{};
    final catCount = <ItemCategory, int>{};
    final provAmount = <String, double>{};
    final provCount = <String, int>{};

    var totalCompleted = 0;
    var totalSkipped = 0;
    var completedThisMonth = 0;
    var completedToday = 0;
    var totalSpend = 0.0;
    var yearSpend = 0.0;

    for (final log in logs) {
      if (filterType != null && log.serviceType != filterType) continue;

      if (log.wasSkipped) {
        totalSkipped++;
        continue;
      }

      totalCompleted++;
      countByType[log.serviceType] = (countByType[log.serviceType] ?? 0) + 1;

      final logDay = HomeDateUtils.dateOnly(log.performedAt);
      if (HomeDateUtils.isSameDay(logDay, ref)) {
        completedToday++;
      }
      if (logDay.year == ref.year && logDay.month == ref.month) {
        completedThisMonth++;
      }

      final cost = log.cost;
      if (cost != null && cost > 0) {
        totalSpend += cost;
        if (logDay.year == ref.year) {
          yearSpend += cost;
        }
        final item = log.itemId == null ? null : itemMap[log.itemId];
        final category = item?.category ?? ItemCategory.other;
        catAmount[category] = (catAmount[category] ?? 0) + cost;
        catCount[category] = (catCount[category] ?? 0) + 1;

        final provider = (log.provider ?? '').trim();
        final providerKey = provider.isEmpty ? 'Self / Unlisted' : provider;
        provAmount[providerKey] = (provAmount[providerKey] ?? 0) + cost;
        provCount[providerKey] = (provCount[providerKey] ?? 0) + 1;
      }
    }

    final catList = catAmount.entries
        .map(
          (e) => CategorySpend(
            category: e.key,
            amount: e.value,
            count: catCount[e.key] ?? 0,
          ),
        )
        .toList()
      ..sort((a, b) => b.amount.compareTo(a.amount));

    final provList = provAmount.entries
        .map(
          (e) => ProviderSpend(
            provider: e.key,
            amount: e.value,
            count: provCount[e.key] ?? 0,
          ),
        )
        .toList()
      ..sort((a, b) => b.amount.compareTo(a.amount));

    return HomeStatsSummary(
      totalCompleted: totalCompleted,
      totalSkipped: totalSkipped,
      completedThisMonth: completedThisMonth,
      completedToday: completedToday,
      totalServiceSpend: totalSpend,
      spendThisYear: yearSpend,
      spendByCategory: catList,
      spendByProvider: provList,
      countByServiceType: countByType,
    );
  }

  /// Counts completed (non-skipped) service entries performed on [day].
  static int completedOnDay(
    List<ServiceLogRecord> logs, {
    required DateTime day,
  }) {
    final target = HomeDateUtils.dateOnly(day);
    return logs
        .where(
          (l) => !l.wasSkipped && HomeDateUtils.isSameDay(l.performedAt, target),
        )
        .length;
  }

  /// Total non-skipped service spend across all items.
  static double totalSpend(List<ServiceLogRecord> logs) {
    var sum = 0.0;
    for (final l in logs) {
      if (!l.wasSkipped && l.cost != null && l.cost! > 0) {
        sum += l.cost!;
      }
    }
    return sum;
  }
}
