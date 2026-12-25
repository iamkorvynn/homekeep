import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/data/homekeep_database.dart';
import 'package:homekeep/data/homekeep_repository.dart';
import 'package:homekeep/domain/logic/backup_serializer.dart';
import 'package:homekeep/domain/models/app_preferences.dart';
import 'package:homekeep/domain/models/document_type.dart';
import 'package:homekeep/domain/models/due_status.dart';
import 'package:homekeep/domain/models/item_category.dart';
import 'package:homekeep/domain/models/room_icon.dart';
import 'package:homekeep/domain/models/service_type.dart';
import 'package:homekeep/state/homekeep_controller.dart';

void main() {
  final fixedNow = DateTime(2026, 12, 26, 10, 0);

  late HomeKeepDatabase db;
  late HomeKeepRepository repo;
  late HomeKeepController controller;

  setUp(() async {
    db = HomeKeepDatabase.inMemory();
    repo = HomeKeepRepository(db, clock: () => fixedNow);
    controller = HomeKeepController(repo, clock: () => fixedNow);
    await controller.initialized;
  });

  tearDown(() async {
    controller.dispose();
    await db.close();
  });

  test('database starts completely empty with default preferences', () {
    expect(controller.rooms, isEmpty);
    expect(controller.items, isEmpty);
    expect(controller.tasks, isEmpty);
    expect(controller.serviceLogs, isEmpty);
    expect(controller.documents, isEmpty);
    expect(controller.preferences, const UserPreferences());
  });

  test('foreign keys PRAGMA is enabled', () async {
    final rows = await db.customSelect('PRAGMA foreign_keys;').get();
    expect(rows.single.data.values.first, 1);
  });

  test('rooms CRUD and deleting a room unassigns items, tasks, and logs', () async {
    final roomId = await repo.createRoom(
      const RoomDraft(
        name: 'Kitchen',
        iconKey: RoomIconKey.cookingPot,
        notes: 'Ground floor',
      ),
    );
    final itemId = await repo.createItem(
      const HomeItemDraft(
        name: 'Dishwasher',
        roomId: null,
        category: ItemCategory.appliance,
      ),
    );
    await repo.updateItem(
      itemId,
      HomeItemDraft(
        name: 'Dishwasher',
        roomId: roomId,
        category: ItemCategory.appliance,
      ),
    );
    final taskId = await repo.createTask(
      MaintenanceTaskDraft(
        roomId: roomId,
        title: 'Inspect under sink',
        intervalDays: 90,
        startDate: fixedNow,
      ),
    );
    final logId = await repo.createServiceLog(
      ServiceLogDraft(
        roomId: roomId,
        title: 'Cabinet caulk',
        serviceType: ServiceType.maintenance,
        performedAt: fixedNow,
      ),
    );

    await repo.updateRoom(
      roomId,
      const RoomDraft(name: 'Main Kitchen', iconKey: RoomIconKey.cookingPot),
    );
    await pumpEventQueue();
    expect(controller.rooms.single.name, 'Main Kitchen');

    await repo.deleteRoom(roomId);
    await pumpEventQueue();

    expect(controller.rooms, isEmpty);
    expect(controller.itemById(itemId)?.roomId, isNull);
    expect(controller.tasks.firstWhere((t) => t.id == taskId).roomId, isNull);
    expect(
      controller.serviceLogs.firstWhere((l) => l.id == logId).roomId,
      isNull,
    );
  });

  test('items CRUD, archive/unarchive, cascade delete, and snapshot restore', () async {
    final roomId = await repo.createRoom(const RoomDraft(name: 'Basement'));
    final itemId = await repo.createItem(
      HomeItemDraft(
        name: 'Furnace',
        roomId: roomId,
        category: ItemCategory.hvac,
        brand: 'Trane',
        model: 'XV80',
        serialNumber: 'TR-42',
        purchaseDate: DateTime(2022, 10, 1),
        purchasePrice: 4500,
        warrantyExpiryDate: DateTime(2027, 1, 10),
        notes: 'Filter 16x25x4',
      ),
    );
    await repo.createTask(
      MaintenanceTaskDraft(
        itemId: itemId,
        title: 'Change filter',
        intervalDays: 90,
        startDate: fixedNow,
      ),
    );
    await repo.createServiceLog(
      ServiceLogDraft(
        itemId: itemId,
        title: 'Tune up',
        serviceType: ServiceType.inspection,
        performedAt: fixedNow,
        cost: 150,
        provider: 'Warmth Co',
      ),
    );
    await repo.createDocument(
      ItemDocumentDraft(
        itemId: itemId,
        title: 'Manual',
        docType: DocumentType.manual,
        date: fixedNow,
        notes: 'Stored in drawer',
      ),
    );

    await repo.setItemArchived(itemId, archived: true);
    await pumpEventQueue();
    expect(controller.activeItems, isEmpty);
    expect(controller.items.single.isArchived, isTrue);

    await repo.setItemArchived(itemId, archived: false);
    await pumpEventQueue();
    expect(controller.activeItems.length, 1);

    // Snapshot & delete item, then delete the room, then restore snapshot!
    final snapshot = await controller.deleteItemWithSnapshot(itemId);
    expect(snapshot, isNotNull);
    await pumpEventQueue();
    expect(controller.items, isEmpty);
    expect(controller.tasks, isEmpty);
    expect(controller.serviceLogs, isEmpty);
    expect(controller.documents, isEmpty);

    await repo.deleteRoom(roomId);
    await controller.restoreItemSnapshot(snapshot!);
    await pumpEventQueue();

    expect(controller.items.single.name, 'Furnace');
    expect(controller.items.single.roomId, isNull); // gracefully cleared
    expect(controller.tasks.length, 1);
    expect(controller.serviceLogs.length, 1);
    expect(controller.documents.length, 1);
  });

  test('completeTask advances schedule, logs entry, and undoServiceLog restores exactly', () async {
    final originalDue = DateTime(2026, 12, 20);
    final taskId = await repo.createTask(
      MaintenanceTaskDraft(
        title: 'Clean dryer vent',
        intervalDays: 180,
        startDate: originalDue,
        nextDueAt: originalDue,
      ),
    );

    // Snooze first to verify undo restores snoozedUntil too!
    await repo.snoozeTask(taskId: taskId, days: 4);
    await pumpEventQueue();
    final snoozedDate = controller.tasks.single.snoozedUntil;
    expect(snoozedDate, DateTime(2026, 12, 30));

    final logId = await repo.completeTask(
      taskId: taskId,
      cost: 40,
      provider: 'Vent Pros',
      notes: 'Lint cleared',
    );
    await pumpEventQueue();

    final afterComplete = controller.tasks.single;
    expect(afterComplete.lastCompletedAt, fixedNow);
    expect(afterComplete.nextDueAt, DateTime(2027, 6, 24));
    expect(afterComplete.snoozedUntil, isNull);
    expect(controller.serviceLogs.single.wasSkipped, isFalse);
    expect(controller.serviceLogs.single.cost, 40);

    final undone = await repo.undoServiceLog(logId);
    expect(undone, isTrue);
    await pumpEventQueue();

    final restored = controller.tasks.single;
    expect(restored.nextDueAt, originalDue);
    expect(restored.lastCompletedAt, isNull);
    expect(restored.snoozedUntil, snoozedDate);
    expect(controller.serviceLogs, isEmpty);
  });

  test('skipTask logs skipped entry, advances past today, and is undoable', () async {
    final pastDue = DateTime(2026, 11, 1);
    final taskId = await repo.createTask(
      MaintenanceTaskDraft(
        title: 'Test GFCI outlets',
        intervalDays: 30,
        startDate: pastDue,
        nextDueAt: pastDue,
      ),
    );

    final logId = await repo.skipTask(taskId: taskId, notes: 'Out of town');
    await pumpEventQueue();

    expect(controller.tasks.single.nextDueAt, DateTime(2027, 1, 25));
    expect(controller.serviceLogs.single.wasSkipped, isTrue);
    expect(controller.serviceLogs.single.notes, 'Out of town');

    await repo.undoServiceLog(logId);
    await pumpEventQueue();
    expect(controller.tasks.single.nextDueAt, pastDue);
    expect(controller.serviceLogs, isEmpty);
  });

  test('undoServiceLog returns false for missing id', () async {
    expect(await repo.undoServiceLog(9999), isFalse);
  });

  test('completeTask and skipTask throw StateError for missing task', () async {
    expect(
      () => repo.completeTask(taskId: 9999),
      throwsA(isA<StateError>()),
    );
    expect(
      () => repo.skipTask(taskId: 9999),
      throwsA(isA<StateError>()),
    );
    expect(
      () => repo.snoozeTask(taskId: 9999, days: 3),
      throwsA(isA<StateError>()),
    );
  });

  test('service log update and document delete work cleanly', () async {
    final itemId = await repo.createItem(
      const HomeItemDraft(name: 'Boiler', category: ItemCategory.hvac),
    );
    final logId = await repo.createServiceLog(
      ServiceLogDraft(
        itemId: itemId,
        title: 'Inspection',
        serviceType: ServiceType.inspection,
        performedAt: fixedNow,
        cost: 100,
      ),
    );
    await repo.updateServiceLog(
      logId,
      ServiceLogDraft(
        itemId: itemId,
        title: 'Annual Inspection',
        serviceType: ServiceType.repair,
        performedAt: fixedNow,
        cost: 175,
        provider: 'Heat Fix',
      ),
    );
    final docId = await repo.createDocument(
      ItemDocumentDraft(
        itemId: itemId,
        title: 'Invoice',
        docType: DocumentType.invoice,
        date: fixedNow,
      ),
    );
    await pumpEventQueue();
    expect(controller.serviceLogs.single.title, 'Annual Inspection');
    expect(controller.serviceLogs.single.cost, 175);
    expect(controller.documents.length, 1);

    await repo.deleteDocument(docId);
    await pumpEventQueue();
    expect(controller.documents, isEmpty);
  });

  test('settings persist theme, currency, notifications, and onboarding', () async {
    await controller.setThemeMode(AppThemeChoice.dark);
    await controller.setCurrency(CurrencyChoice.gbp);
    await controller.setNotificationsEnabled(true);
    await controller.completeOnboarding();
    await pumpEventQueue();

    final persisted = await repo.getSettings();
    expect(persisted.themeMode, AppThemeChoice.dark);
    expect(persisted.currency, CurrencyChoice.gbp);
    expect(persisted.notificationsEnabled, isTrue);
    expect(persisted.onboardingCompleted, isTrue);
    expect(controller.preferences.themeMode, AppThemeChoice.dark);
    expect(controller.preferences.currency, CurrencyChoice.gbp);
    expect(controller.preferences.notificationsEnabled, isTrue);
    expect(controller.preferences.onboardingCompleted, isTrue);
    expect(controller.formatMoney(125.5), '£125.50');
  });

  test('export/import backup round-trips atomically and invalid import preserves data', () async {
    final roomId = await repo.createRoom(const RoomDraft(name: 'Garage'));
    final itemId = await repo.createItem(
      HomeItemDraft(
        name: 'Door Opener',
        roomId: roomId,
        category: ItemCategory.security,
        warrantyExpiryDate: DateTime(2027, 1, 5),
      ),
    );
    await repo.createTask(
      MaintenanceTaskDraft(
        itemId: itemId,
        title: 'Lube tracks',
        intervalDays: 180,
        startDate: fixedNow,
      ),
    );
    await repo.createServiceLog(
      ServiceLogDraft(
        itemId: itemId,
        title: 'Sensor aligned',
        serviceType: ServiceType.repair,
        performedAt: fixedNow,
        cost: 65,
      ),
    );
    await repo.createDocument(
      ItemDocumentDraft(
        itemId: itemId,
        title: 'Warranty Card',
        docType: DocumentType.warranty,
        date: fixedNow,
      ),
    );
    await controller.setCurrency(CurrencyChoice.cad);

    final exported = await controller.exportBackupJson();

    // Invalid JSON must fail without mutating existing rows
    await expectLater(
      () => controller.importBackupJson('{"app":"wrong"}'),
      throwsA(isA<BackupValidationException>()),
    );
    await pumpEventQueue();
    expect(controller.rooms.length, 1);
    expect(controller.items.length, 1);

    // Clear and re-import
    await controller.clearAllData(resetOnboarding: true);
    await pumpEventQueue();
    expect(controller.rooms, isEmpty);
    expect(controller.items, isEmpty);

    await controller.importBackupJson(exported);
    await pumpEventQueue();

    expect(controller.rooms.single.name, 'Garage');
    expect(controller.items.single.name, 'Door Opener');
    expect(controller.tasks.single.title, 'Lube tracks');
    expect(controller.serviceLogs.single.cost, 65);
    expect(controller.documents.single.title, 'Warranty Card');
    expect(controller.currency, CurrencyChoice.cad);
    expect(controller.warrantiesExpiringSoonCount, 1);
    expect(controller.activeTasks.single.status, DueStatus.dueToday);
  });

  test('clearAllData respects resetOnboarding flag', () async {
    await controller.completeOnboarding();
    await repo.createRoom(const RoomDraft(name: 'Attic'));
    await controller.clearAllData(resetOnboarding: false);
    await pumpEventQueue();
    expect(controller.rooms, isEmpty);
    expect(controller.preferences.onboardingCompleted, isTrue);

    await controller.clearAllData(resetOnboarding: true);
    await pumpEventQueue();
    expect(controller.preferences.onboardingCompleted, isFalse);
  });
}
