import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/inspection_calculator.dart';
import 'package:homekeep/domain/models/inspection.dart';

InspectionRecord inspection({
  int id = 1,
  int? roomId = 1,
  required DateTime at,
  int structure = 4,
  int cleanliness = 4,
  int safety = 4,
  int systems = 4,
}) => InspectionRecord(
  id: id,
  roomId: roomId,
  inspectedAt: at,
  structureScore: structure,
  cleanlinessScore: cleanliness,
  safetyScore: safety,
  systemsScore: systems,
  createdAt: at,
);

void main() {
  test('overall score, percent, weakest dimension', () {
    final record = inspection(
      at: DateTime(2026, 6, 1),
      structure: 5,
      cleanliness: 3,
      safety: 2,
      systems: 4,
    );
    expect(record.overallScore, 3.5);
    expect(record.overallPercent, 0.7);
    expect(record.weakestScore, 2);
    expect(record.weakestDimension, 'Safety');
  });

  test('condition bands', () {
    expect(InspectionCalculator.bandFor(4.8), ConditionBand.excellent);
    expect(InspectionCalculator.bandFor(3.5), ConditionBand.good);
    expect(InspectionCalculator.bandFor(2.5), ConditionBand.fair);
    expect(InspectionCalculator.bandFor(1.5), ConditionBand.poor);
    expect(InspectionCalculator.bandFor(1.0), ConditionBand.critical);
  });

  test('home condition index uses latest per room', () {
    final items = [
      inspection(
        id: 1,
        roomId: 1,
        at: DateTime(2026, 1, 1),
        structure: 2,
        cleanliness: 2,
        safety: 2,
        systems: 2,
      ),
      inspection(id: 2, roomId: 1, at: DateTime(2026, 6, 1)),
      inspection(
        id: 3,
        roomId: 2,
        at: DateTime(2026, 6, 1),
        structure: 5,
        cleanliness: 5,
        safety: 5,
        systems: 5,
      ),
    ];
    expect(InspectionCalculator.homeConditionIndex(items), 4.5);
    expect(InspectionCalculator.homeConditionIndex(const []), isNull);
    expect(InspectionCalculator.trendForRoom(1, items), 2);
    expect(InspectionCalculator.trendForRoom(2, items), isNull);
  });

  test('attention and due rooms', () {
    final now = DateTime(2026, 6, 15);
    final items = [
      inspection(id: 1, roomId: 1, at: DateTime(2026, 6, 1), safety: 1),
      inspection(id: 2, roomId: 2, at: DateTime(2025, 1, 1)),
    ];
    expect(InspectionCalculator.needingAttention(items).map((i) => i.id), [1]);
    expect(
      InspectionCalculator.roomsDueForInspection([1, 2, 3], items, now: now),
      [2, 3],
    );
    expect(InspectionCalculator.daysSinceLatest(items, now), 14);
  });
}
