import '../models/home_records.dart';
import '../models/item_category.dart';

/// Remaining-life band for an item.
enum LifespanBand {
  healthy('Healthy'),
  midLife('Mid-life'),
  aging('Aging'),
  endOfLife('End of life'),
  unknown('Age unknown');

  const LifespanBand(this.label);
  final String label;
}

/// Lifespan and depreciation estimate for one item.
class LifespanEstimate {
  const LifespanEstimate({
    required this.item,
    required this.expectedYears,
    required this.ageYears,
    required this.remainingYears,
    required this.currentValue,
    required this.replacementCost,
    required this.band,
  });

  final HomeItemRecord item;
  final double expectedYears;

  /// Null when the purchase date is unknown.
  final double? ageYears;
  final double? remainingYears;

  /// Straight-line depreciated value (10% salvage floor), null without price.
  final double? currentValue;

  /// Inflation-adjusted replacement estimate, null without price.
  final double? replacementCost;
  final LifespanBand band;

  double get lifeUsedFraction {
    final age = ageYears;
    if (age == null || expectedYears <= 0) return 0;
    return (age / expectedYears).clamp(0.0, 1.0);
  }

  int? get replacementYear {
    final remaining = remainingYears;
    if (remaining == null) return null;
    return DateTime.now().year + remaining.ceil();
  }
}

/// Pure lifespan / depreciation estimates. Expected lives are planning
/// heuristics per category, clearly labelled as estimates in the UI.
abstract final class LifespanCalculator {
  static const double salvageFraction = 0.10;
  static const double annualInflation = 0.03;

  static double expectedYearsFor(ItemCategory category) {
    switch (category) {
      case ItemCategory.appliance:
        return 12;
      case ItemCategory.hvac:
        return 15;
      case ItemCategory.plumbing:
        return 20;
      case ItemCategory.electrical:
        return 15;
      case ItemCategory.structure:
        return 30;
      case ItemCategory.security:
        return 8;
      case ItemCategory.other:
        return 10;
    }
  }

  static LifespanEstimate estimate(
    HomeItemRecord item, {
    required DateTime now,
  }) {
    final expected = expectedYearsFor(item.category);
    final purchase = item.purchaseDate;
    if (purchase == null) {
      return LifespanEstimate(
        item: item,
        expectedYears: expected,
        ageYears: null,
        remainingYears: null,
        currentValue: item.purchasePrice,
        replacementCost: item.purchasePrice,
        band: LifespanBand.unknown,
      );
    }
    final ageDays = DateTime(
      now.year,
      now.month,
      now.day,
    ).difference(DateTime(purchase.year, purchase.month, purchase.day)).inDays;
    final age = (ageDays < 0 ? 0 : ageDays) / 365.25;
    final remaining = expected - age;
    final price = item.purchasePrice;
    double? value;
    double? replacement;
    if (price != null) {
      final usedFraction = (age / expected).clamp(0.0, 1.0);
      value = price * (1 - usedFraction * (1 - salvageFraction));
      final yearsToReplace = remaining < 0 ? 0.0 : remaining;
      replacement = price * _pow(1 + annualInflation, age + yearsToReplace);
    }
    final band = remaining <= 0
        ? LifespanBand.endOfLife
        : remaining <= expected * 0.2
        ? LifespanBand.aging
        : age >= expected * 0.4
        ? LifespanBand.midLife
        : LifespanBand.healthy;
    return LifespanEstimate(
      item: item,
      expectedYears: expected,
      ageYears: age,
      remainingYears: remaining,
      currentValue: value,
      replacementCost: replacement,
      band: band,
    );
  }

  static double _pow(double base, double exponent) {
    var result = 1.0;
    final whole = exponent.floor();
    for (var i = 0; i < whole; i++) {
      result *= base;
    }
    final frac = exponent - whole;
    // Linear approximation of the fractional part is plenty for estimates.
    result *= 1 + (base - 1) * frac;
    return result;
  }

  /// Estimates for active items, soonest replacement first (unknown last).
  static List<LifespanEstimate> estimates(
    List<HomeItemRecord> items, {
    required DateTime now,
  }) {
    final result =
        items
            .where((i) => !i.isArchived)
            .map((i) => estimate(i, now: now))
            .toList()
          ..sort((a, b) {
            final ar = a.remainingYears;
            final br = b.remainingYears;
            if (ar == null && br == null) {
              return a.item.name.compareTo(b.item.name);
            }
            if (ar == null) return 1;
            if (br == null) return -1;
            return ar.compareTo(br);
          });
    return result;
  }

  static double totalCurrentValue(List<LifespanEstimate> estimates) =>
      estimates.fold(0.0, (sum, e) => sum + (e.currentValue ?? 0));

  static double totalReplacementCost(List<LifespanEstimate> estimates) =>
      estimates.fold(0.0, (sum, e) => sum + (e.replacementCost ?? 0));

  /// Replacement spend expected within the next [years] years.
  static double replacementHorizon(
    List<LifespanEstimate> estimates, {
    int years = 3,
  }) {
    return estimates
        .where((e) => e.remainingYears != null && e.remainingYears! <= years)
        .fold(0.0, (sum, e) => sum + (e.replacementCost ?? 0));
  }

  static int endOfLifeCount(List<LifespanEstimate> estimates) =>
      estimates.where((e) => e.band == LifespanBand.endOfLife).length;

  static Map<LifespanBand, int> bandCounts(List<LifespanEstimate> estimates) {
    return {
      for (final band in LifespanBand.values)
        band: estimates.where((e) => e.band == band).length,
    };
  }
}
