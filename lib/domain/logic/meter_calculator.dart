import '../models/meter_reading.dart';

/// Consumption between two consecutive readings.
class ConsumptionPeriod {
  const ConsumptionPeriod({
    required this.from,
    required this.to,
    required this.units,
    required this.days,
    required this.estimatedCost,
  });

  final MeterReadingRecord from;
  final MeterReadingRecord to;
  final double units;
  final int days;
  final double? estimatedCost;

  double get unitsPerDay => days <= 0 ? units : units / days;
}

/// Pure meter consumption analytics.
abstract final class MeterCalculator {
  static List<MeterReadingRecord> sortedFor(
    MeterType type,
    List<MeterReadingRecord> readings,
  ) {
    return readings.where((r) => r.meterType == type).toList()
      ..sort((a, b) => a.readAt.compareTo(b.readAt));
  }

  /// Periods between consecutive readings. Negative deltas (meter reset or
  /// replacement) are treated as consumption equal to the new reading.
  static List<ConsumptionPeriod> periods(
    MeterType type,
    List<MeterReadingRecord> readings,
  ) {
    final sorted = sortedFor(type, readings);
    final result = <ConsumptionPeriod>[];
    for (var i = 1; i < sorted.length; i++) {
      final from = sorted[i - 1];
      final to = sorted[i];
      var units = to.reading - from.reading;
      if (units < 0) units = to.reading;
      final days = DateTime(to.readAt.year, to.readAt.month, to.readAt.day)
          .difference(
            DateTime(from.readAt.year, from.readAt.month, from.readAt.day),
          )
          .inDays;
      final rate = to.costPerUnit ?? from.costPerUnit;
      result.add(
        ConsumptionPeriod(
          from: from,
          to: to,
          units: units,
          days: days,
          estimatedCost: rate == null ? null : units * rate,
        ),
      );
    }
    return result;
  }

  static double totalUnits(MeterType type, List<MeterReadingRecord> readings) =>
      periods(type, readings).fold(0.0, (s, p) => s + p.units);

  static double? totalEstimatedCost(
    MeterType type,
    List<MeterReadingRecord> readings,
  ) {
    final ps = periods(type, readings).where((p) => p.estimatedCost != null);
    if (ps.isEmpty) return null;
    return ps.fold<double>(0.0, (s, p) => s + p.estimatedCost!);
  }

  /// Average daily consumption across all periods (null with <2 readings).
  static double? averagePerDay(
    MeterType type,
    List<MeterReadingRecord> readings,
  ) {
    final ps = periods(type, readings);
    if (ps.isEmpty) return null;
    final days = ps.fold(0, (s, p) => s + p.days);
    if (days <= 0) return null;
    return ps.fold(0.0, (s, p) => s + p.units) / days;
  }

  /// Projected units for the next 30 days at the recent daily rate.
  static double? projectedNext30Days(
    MeterType type,
    List<MeterReadingRecord> readings,
  ) {
    final ps = periods(type, readings);
    if (ps.isEmpty) return null;
    final recent = ps.length > 3 ? ps.sublist(ps.length - 3) : ps;
    final days = recent.fold(0, (s, p) => s + p.days);
    if (days <= 0) return null;
    final perDay = recent.fold(0.0, (s, p) => s + p.units) / days;
    return perDay * 30;
  }

  /// Trend of the latest period vs the previous one, as a ratio change.
  static double? latestTrend(
    MeterType type,
    List<MeterReadingRecord> readings,
  ) {
    final ps = periods(type, readings);
    if (ps.length < 2) return null;
    final previous = ps[ps.length - 2].unitsPerDay;
    if (previous <= 0) return null;
    return (ps.last.unitsPerDay - previous) / previous;
  }

  static MeterReadingRecord? latest(
    MeterType type,
    List<MeterReadingRecord> readings,
  ) {
    final sorted = sortedFor(type, readings);
    return sorted.isEmpty ? null : sorted.last;
  }

  static int daysSinceLatest(
    MeterType type,
    List<MeterReadingRecord> readings,
    DateTime now,
  ) {
    final last = latest(type, readings);
    if (last == null) return -1;
    return DateTime(now.year, now.month, now.day)
        .difference(
          DateTime(last.readAt.year, last.readAt.month, last.readAt.day),
        )
        .inDays;
  }
}
