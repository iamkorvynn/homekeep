import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/data/homekeep_database.dart';
import 'package:homekeep/data/homekeep_repository.dart';
import 'package:homekeep/data/meter_repository.dart';
import 'package:homekeep/domain/models/meter_reading.dart';

void main() {
  late HomeKeepDatabase db;
  late HomeKeepRepository repo;

  setUp(() {
    db = HomeKeepDatabase.inMemory();
    repo = HomeKeepRepository(db, clock: () => DateTime(2026, 6, 15));
  });
  tearDown(() async => db.close());

  test('reading round trip with default unit fallback', () async {
    expect(await repo.watchMeterReadings().first, isEmpty);
    final id = await repo.createMeterReading(
      MeterReadingDraft(
        meterType: MeterType.water,
        reading: 123.4,
        unit: '  ',
        readAt: DateTime(2026, 6, 1),
        costPerUnit: 2.5,
      ),
    );
    final saved = (await repo.watchMeterReadings().first).single;
    expect(saved.unit, 'm³');
    expect(saved.reading, 123.4);
    await repo.deleteMeterReading(id);
    expect(await repo.watchMeterReadings().first, isEmpty);
  });
}
