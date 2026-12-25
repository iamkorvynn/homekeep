/// Room condition inspection with 1-5 scored dimensions.
class InspectionRecord {
  const InspectionRecord({
    required this.id,
    this.roomId,
    required this.inspectedAt,
    required this.structureScore,
    required this.cleanlinessScore,
    required this.safetyScore,
    required this.systemsScore,
    this.inspector,
    this.notes,
    required this.createdAt,
  });

  final int id;
  final int? roomId;
  final DateTime inspectedAt;
  final int structureScore;
  final int cleanlinessScore;
  final int safetyScore;
  final int systemsScore;
  final String? inspector;
  final String? notes;
  final DateTime createdAt;

  /// Mean of the four dimension scores (1-5).
  double get overallScore =>
      (structureScore + cleanlinessScore + safetyScore + systemsScore) / 4;

  /// Overall score as a percentage of the maximum.
  double get overallPercent => overallScore / 5;

  int get weakestScore => [
    structureScore,
    cleanlinessScore,
    safetyScore,
    systemsScore,
  ].reduce((a, b) => a < b ? a : b);

  String get weakestDimension {
    final scores = {
      'Structure': structureScore,
      'Cleanliness': cleanlinessScore,
      'Safety': safetyScore,
      'Systems': systemsScore,
    };
    return scores.entries.reduce((a, b) => a.value <= b.value ? a : b).key;
  }
}
