import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/meter_calculator.dart';
import 'package:homekeep/domain/models/meter_reading.dart';

MeterReadingRecord reading({
  MeterType type = MeterType.energy,
  required double value,
  required DateTime at,
  double? rate,
}) => MeterReadingRecord(
  id: at.day,
  meterType: type,
  reading: value,
  unit: type.defaultUnit,
  readAt: at,
  costPerUnit: rate,
  createdAt: at,
);

void main() {
  final readings = [
    reading(value: 1000, at: DateTime(2026, 4, 1), rate: 0.30),
    reading(value: 1300, at: DateTime(2026, 5, 1), rate: 0.30),
    reading(value: 1450, at: DateTime(2026, 6, 1), rate: 0.30),
    reading(type: MeterType.water, value: 50, at: DateTime(2026, 6, 1)),
  ];

  test('periods compute units, days, cost', () {
    final periods = MeterCalculator.periods(MeterType.energy, readings);
    expect(periods.length, 2);
    expect(periods.first.units, 300);
    expect(periods.first.days, 30);
    expect(periods.first.unitsPerDay, 10);
    expect(periods.first.estimatedCost, closeTo(90, 0.01));
    expect(periods.last.units, 150);
  });

  test('totals, average, projection, trend', () {
    expect(MeterCalculator.totalUnits(MeterType.energy, readings), 450);
    expect(
      MeterCalculator.totalEstimatedCost(MeterType.energy, readings),
      closeTo(135, 0.01),
    );
    expect(
      MeterCalculator.averagePerDay(MeterType.energy, readings),
      closeTo(450 / 61, 0.01),
    );
    expect(
      MeterCalculator.projectedNext30Days(MeterType.energy, readings),
      closeTo(450 / 61 * 30, 0.1),
    );
    final trend = MeterCalculator.latestTrend(MeterType.energy, readings)!;
    expect(trend, lessThan(0), reason: 'daily use fell');
  });

  test('meter reset treats new reading as consumption', () {
    final reset = [
      reading(value: 9000, at: DateTime(2026, 5, 1)),
      reading(value: 120, at: DateTime(2026, 6, 1)),
    ];
    expect(MeterCalculator.periods(MeterType.energy, reset).single.units, 120);
  });

  test('single reading has no periods or averages', () {
    final single = [reading(value: 10, at: DateTime(2026, 6, 1))];
    expect(MeterCalculator.periods(MeterType.energy, single), isEmpty);
    expect(MeterCalculator.averagePerDay(MeterType.energy, single), isNull);
    expect(MeterCalculator.latestTrend(MeterType.energy, single), isNull);
    expect(
      MeterCalculator.totalEstimatedCost(MeterType.energy, single),
      isNull,
    );
  });

  test('latest and days since', () {
    expect(MeterCalculator.latest(MeterType.energy, readings)!.reading, 1450);
    expect(
      MeterCalculator.daysSinceLatest(
        MeterType.energy,
        readings,
        DateTime(2026, 6, 11),
      ),
      10,
    );
    expect(
      MeterCalculator.daysSinceLatest(
        MeterType.gas,
        readings,
        DateTime(2026, 6, 11),
      ),
      -1,
    );
  });
}
