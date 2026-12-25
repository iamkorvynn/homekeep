import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/data/backup_snapshot_repository.dart';
import 'package:homekeep/data/homekeep_database.dart';
import 'package:homekeep/data/homekeep_repository.dart';
import 'package:homekeep/domain/logic/backup_serializer.dart';
import 'package:homekeep/domain/models/app_preferences.dart';
import 'package:homekeep/domain/models/item_category.dart';

void main() {
  late HomeKeepDatabase db;
  late HomeKeepRepository repo;

  setUp(() {
    db = HomeKeepDatabase.inMemory();
    repo = HomeKeepRepository(db, clock: () => DateTime(2026, 6, 15));
  });
  tearDown(() async => db.close());

  test('export is v2 with manifest and new prefs', () async {
    await repo.updateSettings(
      const UserPreferences(
        digestEnabled: true,
        digestHour: 9,
        largeText: true,
      ),
    );
    await repo.createItem(
      const HomeItemDraft(name: 'Oven', category: ItemCategory.appliance),
    );
    final decoded =
        jsonDecode(await repo.exportBackupJson()) as Map<String, dynamic>;
    expect(decoded['schemaVersion'], 2);
    expect((decoded['recordCounts'] as Map)['items'], 1);
    expect((decoded['preferences'] as Map)['digestEnabled'], isTrue);
    expect((decoded['preferences'] as Map)['digestHour'], 9);
  });

  test('v1 backup still imports with default new prefs', () async {
    final v1 = jsonEncode({
      'app': 'homekeep',
      'schemaVersion': 1,
      'exportedAt': '2026-01-01T00:00:00.000',
      'preferences': {
        'themeMode': 'dark',
        'currency': 'EUR',
        'notificationsEnabled': true,
        'onboardingCompleted': true,
      },
      'rooms': [],
      'items': [],
      'tasks': [],
      'serviceLogs': [],
      'documents': [],
    });
    final backup = await repo.importBackupJson(v1);
    expect(backup.preferences.themeMode, AppThemeChoice.dark);
    expect(backup.preferences.digestHour, 8);
    expect(backup.preferences.largeText, isFalse);
  });

  test('future backup version is rejected', () {
    final future = jsonEncode({
      'app': 'homekeep',
      'schemaVersion': 99,
      'exportedAt': '2026-01-01T00:00:00.000',
      'rooms': [],
      'items': [],
      'tasks': [],
      'serviceLogs': [],
      'documents': [],
    });
    expect(
      () => BackupSerializer.decodeAndValidate(future),
      throwsA(isA<BackupValidationException>()),
    );
  });

  test('snapshot save and restore rolls data back', () async {
    await repo.createItem(
      const HomeItemDraft(name: 'Fridge', category: ItemCategory.appliance),
    );
    final snapshotId = await repo.saveBackupSnapshot('Before changes');
    final snapshots = await repo.watchBackupSnapshots().first;
    expect(snapshots.single.label, 'Before changes');
    expect(snapshots.single.recordCount, 1);
    expect(snapshots.single.schemaVersion, 2);

    await repo.createItem(
      const HomeItemDraft(name: 'Dryer', category: ItemCategory.appliance),
    );
    expect((await repo.watchItems().first).length, 2);

    await repo.restoreBackupSnapshot(snapshotId);
    final items = await repo.watchItems().first;
    expect(items.single.name, 'Fridge');

    await repo.deleteBackupSnapshot(snapshotId);
    expect(await repo.watchBackupSnapshots().first, isEmpty);
  });
}
