import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/data/homekeep_database.dart';
import 'package:homekeep/data/homekeep_repository.dart';
import 'package:homekeep/data/safety_repository.dart';
import 'package:homekeep/domain/models/safety_check.dart';

void main() {
  late HomeKeepDatabase db;
  late HomeKeepRepository repo;

  setUp(() {
    db = HomeKeepDatabase.inMemory();
    repo = HomeKeepRepository(db, clock: () => DateTime(2026, 6, 15));
  });
  tearDown(() async => db.close());

  test('create, mark checked, delete', () async {
    expect(await repo.watchSafetyChecks().first, isEmpty);
    final id = await repo.createSafetyCheck(
      const SafetyCheckDraft(
        name: 'Hall smoke alarm',
        safetyType: SafetyType.smoke,
        intervalDays: 30,
      ),
    );
    var saved = (await repo.watchSafetyChecks().first).single;
    expect(saved.lastCheckedAt, isNull);
    await repo.markSafetyChecked(id);
    saved = (await repo.watchSafetyChecks().first).single;
    expect(saved.lastCheckedAt, DateTime(2026, 6, 15));
    expect(saved.nextDueAt, DateTime(2026, 7, 15));
    await repo.deleteSafetyCheck(id);
    expect(await repo.watchSafetyChecks().first, isEmpty);
  });
}
