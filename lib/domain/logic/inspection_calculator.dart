import '../models/inspection.dart';

/// Condition band from an overall inspection score.
enum ConditionBand {
  excellent('Excellent'),
  good('Good'),
  fair('Fair'),
  poor('Poor'),
  critical('Critical');

  const ConditionBand(this.label);
  final String label;
}

/// Pure inspection scoring analytics.
abstract final class InspectionCalculator {
  static ConditionBand bandFor(double overallScore) {
    if (overallScore >= 4.5) return ConditionBand.excellent;
    if (overallScore >= 3.5) return ConditionBand.good;
    if (overallScore >= 2.5) return ConditionBand.fair;
    if (overallScore >= 1.5) return ConditionBand.poor;
    return ConditionBand.critical;
  }

  static List<InspectionRecord> sortedNewest(List<InspectionRecord> items) {
    return [...items]..sort((a, b) => b.inspectedAt.compareTo(a.inspectedAt));
  }

  static InspectionRecord? latestForRoom(
    int? roomId,
    List<InspectionRecord> items,
  ) {
    final mine = sortedNewest(items.where((i) => i.roomId == roomId).toList());
    return mine.isEmpty ? null : mine.first;
  }

  /// Mean overall score of the latest inspection per room (null if none).
  static double? homeConditionIndex(List<InspectionRecord> items) {
    if (items.isEmpty) return null;
    final roomIds = items.map((i) => i.roomId).toSet();
    final latest = [
      for (final roomId in roomIds) latestForRoom(roomId, items)!,
    ];
    return latest.fold(0.0, (s, i) => s + i.overallScore) / latest.length;
  }

  /// Score change between the two newest inspections of a room.
  static double? trendForRoom(int? roomId, List<InspectionRecord> items) {
    final mine = sortedNewest(items.where((i) => i.roomId == roomId).toList());
    if (mine.length < 2) return null;
    return mine.first.overallScore - mine[1].overallScore;
  }

  /// Inspections whose weakest dimension is at or below [threshold].
  static List<InspectionRecord> needingAttention(
    List<InspectionRecord> items, {
    int threshold = 2,
  }) {
    return sortedNewest(
      items.where((i) => i.weakestScore <= threshold).toList(),
    );
  }

  static int daysSinceLatest(List<InspectionRecord> items, DateTime now) {
    if (items.isEmpty) return -1;
    final latest = sortedNewest(items).first.inspectedAt;
    return DateTime(
      now.year,
      now.month,
      now.day,
    ).difference(DateTime(latest.year, latest.month, latest.day)).inDays;
  }

  /// Rooms (by id) with no inspection in the last [days] days.
  static List<int> roomsDueForInspection(
    List<int> roomIds,
    List<InspectionRecord> items, {
    required DateTime now,
    int days = 180,
  }) {
    return roomIds.where((roomId) {
      final latest = latestForRoom(roomId, items);
      if (latest == null) return true;
      return now.difference(latest.inspectedAt).inDays >= days;
    }).toList();
  }
}
