import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/data/homekeep_database.dart';
import 'package:homekeep/data/homekeep_repository.dart';
import 'package:homekeep/data/inspection_repository.dart';

void main() {
  late HomeKeepDatabase db;
  late HomeKeepRepository repo;

  setUp(() {
    db = HomeKeepDatabase.inMemory();
    repo = HomeKeepRepository(db, clock: () => DateTime(2026, 6, 15));
  });
  tearDown(() async => db.close());

  test('inspection round trip clamps scores', () async {
    expect(await repo.watchInspections().first, isEmpty);
    final roomId = await repo.createRoom(const RoomDraft(name: 'Bathroom'));
    final id = await repo.createInspection(
      InspectionDraft(
        roomId: roomId,
        inspectedAt: DateTime(2026, 6, 1),
        structureScore: 9,
        cleanlinessScore: 0,
        safetyScore: 4,
        systemsScore: 3,
        inspector: 'Self',
      ),
    );
    final saved = (await repo.watchInspections().first).single;
    expect(saved.structureScore, 5);
    expect(saved.cleanlinessScore, 1);
    expect(saved.overallScore, 3.25);
    await repo.deleteInspection(id);
    expect(await repo.watchInspections().first, isEmpty);
  });
}
