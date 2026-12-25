import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/lifespan_calculator.dart';
import 'package:homekeep/domain/models/home_records.dart';
import 'package:homekeep/domain/models/item_category.dart';

HomeItemRecord item({
  int id = 1,
  ItemCategory category = ItemCategory.appliance,
  DateTime? purchaseDate,
  double? price,
  bool archived = false,
}) => HomeItemRecord(
  id: id,
  name: 'Item $id',
  category: category,
  purchaseDate: purchaseDate,
  purchasePrice: price,
  isArchived: archived,
  createdAt: DateTime(2020, 1, 1),
  updatedAt: DateTime(2020, 1, 1),
);

void main() {
  final now = DateTime(2026, 6, 15);

  test('expected years per category', () {
    expect(LifespanCalculator.expectedYearsFor(ItemCategory.appliance), 12);
    expect(LifespanCalculator.expectedYearsFor(ItemCategory.structure), 30);
    expect(LifespanCalculator.expectedYearsFor(ItemCategory.security), 8);
  });

  test('unknown purchase date gives unknown band', () {
    final e = LifespanCalculator.estimate(item(price: 500), now: now);
    expect(e.band, LifespanBand.unknown);
    expect(e.ageYears, isNull);
    expect(e.currentValue, 500);
    expect(e.lifeUsedFraction, 0);
  });

  test('half-life depreciation to salvage floor', () {
    final e = LifespanCalculator.estimate(
      item(purchaseDate: DateTime(2020, 6, 15), price: 1200),
      now: now,
    );
    expect(e.ageYears, closeTo(6, 0.05));
    expect(e.remainingYears, closeTo(6, 0.05));
    // 50% used: value = 1200 * (1 - 0.5*0.9) = 660.
    expect(e.currentValue, closeTo(660, 5));
    expect(e.band, LifespanBand.midLife);
    expect(e.replacementCost, greaterThan(1200));
  });

  test('end of life floors at salvage value', () {
    final e = LifespanCalculator.estimate(
      item(purchaseDate: DateTime(2000, 1, 1), price: 1000),
      now: now,
    );
    expect(e.band, LifespanBand.endOfLife);
    expect(e.currentValue, closeTo(100, 0.01));
    expect(e.lifeUsedFraction, 1);
  });

  test('aging band within last 20 percent', () {
    final e = LifespanCalculator.estimate(
      item(purchaseDate: DateTime(2016, 6, 15), price: 100),
      now: now,
    );
    expect(e.band, LifespanBand.aging);
  });

  test('estimates sort soonest first, archived excluded, unknown last', () {
    final estimates = LifespanCalculator.estimates([
      item(id: 1, purchaseDate: DateTime(2025, 1, 1)),
      item(id: 2, purchaseDate: DateTime(2010, 1, 1)),
      item(id: 3),
      item(id: 4, purchaseDate: DateTime(2010, 1, 1), archived: true),
    ], now: now);
    expect(estimates.map((e) => e.item.id), [2, 1, 3]);
  });

  test('portfolio totals and horizon', () {
    final estimates = LifespanCalculator.estimates([
      item(id: 1, purchaseDate: DateTime(2010, 1, 1), price: 1000),
      item(id: 2, purchaseDate: DateTime(2025, 1, 1), price: 1000),
    ], now: now);
    expect(LifespanCalculator.endOfLifeCount(estimates), 1);
    expect(
      LifespanCalculator.replacementHorizon(estimates, years: 3),
      estimates.first.replacementCost,
    );
    expect(LifespanCalculator.totalCurrentValue(estimates), greaterThan(0));
    expect(LifespanCalculator.bandCounts(estimates)[LifespanBand.endOfLife], 1);
  });
}
