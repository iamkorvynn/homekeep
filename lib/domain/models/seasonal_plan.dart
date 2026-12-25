import '../logic/seasonal_checklist.dart';

/// Record of one user-confirmed seasonal checklist generation.
class SeasonalPlanRecord {
  const SeasonalPlanRecord({
    required this.id,
    required this.season,
    required this.year,
    required this.confirmedCount,
    required this.createdAt,
  });

  final int id;
  final Season season;
  final int year;
  final int confirmedCount;
  final DateTime createdAt;
}
