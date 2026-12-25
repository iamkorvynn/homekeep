import 'package:drift/drift.dart';

import '../domain/logic/backup_serializer.dart';
import '../domain/logic/date_utils.dart';
import '../domain/logic/schedule_calculator.dart';
import '../domain/models/app_preferences.dart';
import '../domain/models/document_type.dart';
import '../domain/models/home_records.dart';
import '../domain/models/item_category.dart';
import '../domain/models/room_icon.dart';
import '../domain/models/service_type.dart';
import 'homekeep_database.dart';

/// Input payload for creating or updating a room or area.
class RoomDraft {
  const RoomDraft({
    required this.name,
    this.iconKey = RoomIconKey.house,
    this.notes,
  });

  final String name;
  final RoomIconKey iconKey;
  final String? notes;
}

/// Input payload for creating or updating an appliance or home system.
class HomeItemDraft {
  const HomeItemDraft({
    required this.name,
    this.roomId,
    required this.category,
    this.brand,
    this.model,
    this.serialNumber,
    this.purchaseDate,
    this.purchasePrice,
    this.warrantyExpiryDate,
    this.photoPath,
    this.notes,
    this.isArchived = false,
  });

  final String name;
  final int? roomId;
  final ItemCategory category;
  final String? brand;
  final String? model;
  final String? serialNumber;
  final DateTime? purchaseDate;
  final double? purchasePrice;
  final DateTime? warrantyExpiryDate;
  final String? photoPath;
  final String? notes;
  final bool isArchived;
}

/// Input payload for creating or updating a recurring maintenance task.
class MaintenanceTaskDraft {
  const MaintenanceTaskDraft({
    this.itemId,
    this.roomId,
    required this.title,
    required this.intervalDays,
    required this.startDate,
    this.nextDueAt,
    this.notes,
    this.isEnabled = true,
  });

  final int? itemId;
  final int? roomId;
  final String title;
  final int intervalDays;
  final DateTime startDate;
  final DateTime? nextDueAt;
  final String? notes;
  final bool isEnabled;
}

/// Input payload for creating or updating a service/repair history entry.
class ServiceLogDraft {
  const ServiceLogDraft({
    this.itemId,
    this.roomId,
    required this.title,
    required this.serviceType,
    required this.performedAt,
    this.cost,
    this.provider,
    this.notes,
  });

  final int? itemId;
  final int? roomId;
  final String title;
  final ServiceType serviceType;
  final DateTime performedAt;
  final double? cost;
  final String? provider;
  final String? notes;
}

/// Input payload for creating or updating an item document/note record.
class ItemDocumentDraft {
  const ItemDocumentDraft({
    required this.itemId,
    required this.title,
    required this.docType,
    required this.date,
    this.filePath,
    this.notes,
  });

  final int itemId;
  final String title;
  final DocumentType docType;
  final DateTime date;
  final String? filePath;
  final String? notes;
}

/// Repository wrapping [HomeKeepDatabase] with transactional operations,
/// undo restoration, strict JSON backup/import, and reactive streams.
///
/// Key domain policies:
/// - Deleting a room sets `roomId = null` on associated items, tasks, and logs
///   so appliance history and warranties are never lost.
/// - Skipping a task advances `nextDueAt` and inserts a [ServiceLogRecord] with
///   `wasSkipped = true` so the skip is auditable and undoable.
class HomeKeepRepository {
  HomeKeepRepository(this.db, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final HomeKeepDatabase db;
  final DateTime Function() _clock;

  DateTime get _now => _clock();

  /// Clock exposed for repository extensions in sibling files.
  DateTime get nowForWrite => _clock();

  // ---------------------------------------------------------------------------
  // Reactive streams
  // ---------------------------------------------------------------------------

  Stream<List<RoomRecord>> watchRooms() =>
      (db.select(db.rooms)..orderBy([(t) => OrderingTerm.asc(t.name)]))
          .watch()
          .map((rows) => rows.map(_mapRoom).toList());

  Stream<List<HomeItemRecord>> watchItems() =>
      (db.select(db.homeItems)..orderBy([(t) => OrderingTerm.asc(t.name)]))
          .watch()
          .map((rows) => rows.map(_mapItem).toList());

  Stream<List<MaintenanceTaskRecord>> watchTasks() =>
      (db.select(db.maintenanceTasks)
            ..orderBy([(t) => OrderingTerm.asc(t.nextDueAt)]))
          .watch()
          .map((rows) => rows.map(_mapTask).toList());

  Stream<List<ServiceLogRecord>> watchServiceLogs() =>
      (db.select(db.serviceLogs)..orderBy([
            (t) => OrderingTerm.desc(t.performedAt),
            (t) => OrderingTerm.desc(t.id),
          ]))
          .watch()
          .map((rows) => rows.map(_mapServiceLog).toList());

  Stream<List<ItemDocumentRecord>> watchDocuments() =>
      (db.select(db.itemDocuments)..orderBy([
            (t) => OrderingTerm.desc(t.date),
            (t) => OrderingTerm.desc(t.id),
          ]))
          .watch()
          .map((rows) => rows.map(_mapDocument).toList());

  Stream<UserPreferences> watchSettings() =>
      (db.select(
        db.appSettings,
      )..where((t) => t.id.equals(1))).watchSingleOrNull().map(
        (row) => row == null ? const UserPreferences() : _mapSettings(row),
      );

  // ---------------------------------------------------------------------------
  // Rooms CRUD
  // ---------------------------------------------------------------------------

  Future<int> createRoom(RoomDraft draft) async {
    final now = _now;
    return db
        .into(db.rooms)
        .insert(
          RoomsCompanion.insert(
            name: draft.name.trim(),
            iconKey: Value(draft.iconKey.storageKey),
            notes: Value(_nullIfBlank(draft.notes)),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  Future<void> updateRoom(int roomId, RoomDraft draft) async {
    await (db.update(db.rooms)..where((t) => t.id.equals(roomId))).write(
      RoomsCompanion(
        name: Value(draft.name.trim()),
        iconKey: Value(draft.iconKey.storageKey),
        notes: Value(_nullIfBlank(draft.notes)),
        updatedAt: Value(_now),
      ),
    );
  }

  /// Deletes a room. Items, tasks, and logs referencing it become unassigned
  /// (`roomId = null`) via `ON DELETE SET NULL`.
  Future<void> deleteRoom(int roomId) async {
    await (db.delete(db.rooms)..where((t) => t.id.equals(roomId))).go();
  }

  // ---------------------------------------------------------------------------
  // Items CRUD
  // ---------------------------------------------------------------------------

  Future<HomeItemRecord?> getItemById(int id) async {
    final row = await (db.select(
      db.homeItems,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row == null ? null : _mapItem(row);
  }

  Future<int> createItem(HomeItemDraft draft) async {
    final now = _now;
    return db
        .into(db.homeItems)
        .insert(
          HomeItemsCompanion.insert(
            name: draft.name.trim(),
            roomId: Value(draft.roomId),
            category: draft.category.storageKey,
            brand: Value(_nullIfBlank(draft.brand)),
            model: Value(_nullIfBlank(draft.model)),
            serialNumber: Value(_nullIfBlank(draft.serialNumber)),
            purchaseDate: Value(
              draft.purchaseDate == null
                  ? null
                  : HomeDateUtils.dateOnly(draft.purchaseDate!),
            ),
            purchasePrice: Value(draft.purchasePrice),
            warrantyExpiryDate: Value(
              draft.warrantyExpiryDate == null
                  ? null
                  : HomeDateUtils.dateOnly(draft.warrantyExpiryDate!),
            ),
            photoPath: Value(_nullIfBlank(draft.photoPath)),
            notes: Value(_nullIfBlank(draft.notes)),
            isArchived: Value(draft.isArchived),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  Future<void> updateItem(int itemId, HomeItemDraft draft) async {
    await (db.update(db.homeItems)..where((t) => t.id.equals(itemId))).write(
      HomeItemsCompanion(
        name: Value(draft.name.trim()),
        roomId: Value(draft.roomId),
        category: Value(draft.category.storageKey),
        brand: Value(_nullIfBlank(draft.brand)),
        model: Value(_nullIfBlank(draft.model)),
        serialNumber: Value(_nullIfBlank(draft.serialNumber)),
        purchaseDate: Value(
          draft.purchaseDate == null
              ? null
              : HomeDateUtils.dateOnly(draft.purchaseDate!),
        ),
        purchasePrice: Value(draft.purchasePrice),
        warrantyExpiryDate: Value(
          draft.warrantyExpiryDate == null
              ? null
              : HomeDateUtils.dateOnly(draft.warrantyExpiryDate!),
        ),
        photoPath: Value(_nullIfBlank(draft.photoPath)),
        notes: Value(_nullIfBlank(draft.notes)),
        isArchived: Value(draft.isArchived),
        updatedAt: Value(_now),
      ),
    );
  }

  Future<void> setItemArchived(int itemId, {required bool archived}) async {
    await (db.update(db.homeItems)..where((t) => t.id.equals(itemId))).write(
      HomeItemsCompanion(isArchived: Value(archived), updatedAt: Value(_now)),
    );
  }

  Future<void> deleteItem(int itemId) async {
    await (db.delete(db.homeItems)..where((t) => t.id.equals(itemId))).go();
  }

  /// Captures a single item and its dependent records for undo after deletion.
  Future<HomeKeepBackup?> snapshotSingleItem(int itemId) async {
    final itemRow = await (db.select(
      db.homeItems,
    )..where((t) => t.id.equals(itemId))).getSingleOrNull();
    if (itemRow == null) return null;

    final taskRows = await (db.select(
      db.maintenanceTasks,
    )..where((t) => t.itemId.equals(itemId))).get();
    final logRows = await (db.select(
      db.serviceLogs,
    )..where((t) => t.itemId.equals(itemId))).get();
    final docRows = await (db.select(
      db.itemDocuments,
    )..where((t) => t.itemId.equals(itemId))).get();

    return HomeKeepBackup(
      exportedAt: _now,
      preferences: await getSettings(),
      rooms: const [],
      items: [_mapItem(itemRow)],
      tasks: taskRows.map(_mapTask).toList(),
      serviceLogs: logRows.map(_mapServiceLog).toList(),
      documents: docRows.map(_mapDocument).toList(),
    );
  }

  Future<void> restoreItemSnapshot(HomeKeepBackup snapshot) async {
    await db.transaction(() async {
      // Ensure referenced room still exists; fall back to unassigned if deleted.
      final existingRoomIds = (await db.select(db.rooms).get())
          .map((r) => r.id)
          .toSet();

      for (final i in snapshot.items) {
        final safeRoomId =
            i.roomId != null && existingRoomIds.contains(i.roomId)
            ? i.roomId
            : null;
        await db
            .into(db.homeItems)
            .insert(
              HomeItemsCompanion.insert(
                id: Value(i.id),
                name: i.name,
                roomId: Value(safeRoomId),
                category: i.category.storageKey,
                brand: Value(i.brand),
                model: Value(i.model),
                serialNumber: Value(i.serialNumber),
                purchaseDate: Value(i.purchaseDate),
                purchasePrice: Value(i.purchasePrice),
                warrantyExpiryDate: Value(i.warrantyExpiryDate),
                photoPath: Value(i.photoPath),
                notes: Value(i.notes),
                isArchived: Value(i.isArchived),
                createdAt: i.createdAt,
                updatedAt: i.updatedAt,
              ),
              mode: InsertMode.insertOrReplace,
            );
      }
      for (final t in snapshot.tasks) {
        final safeRoomId =
            t.roomId != null && existingRoomIds.contains(t.roomId)
            ? t.roomId
            : null;
        await db
            .into(db.maintenanceTasks)
            .insert(
              MaintenanceTasksCompanion.insert(
                id: Value(t.id),
                itemId: Value(t.itemId),
                roomId: Value(safeRoomId),
                title: t.title,
                intervalDays: t.intervalDays,
                startDate: t.startDate,
                lastCompletedAt: Value(t.lastCompletedAt),
                nextDueAt: t.nextDueAt,
                snoozedUntil: Value(t.snoozedUntil),
                notes: Value(t.notes),
                isEnabled: Value(t.isEnabled),
              ),
              mode: InsertMode.insertOrReplace,
            );
      }
      for (final l in snapshot.serviceLogs) {
        final safeRoomId =
            l.roomId != null && existingRoomIds.contains(l.roomId)
            ? l.roomId
            : null;
        await db
            .into(db.serviceLogs)
            .insert(
              ServiceLogsCompanion.insert(
                id: Value(l.id),
                itemId: Value(l.itemId),
                taskId: Value(l.taskId),
                roomId: Value(safeRoomId),
                title: l.title,
                serviceType: l.serviceType.storageKey,
                performedAt: l.performedAt,
                cost: Value(l.cost),
                provider: Value(l.provider),
                notes: Value(l.notes),
                wasSkipped: Value(l.wasSkipped),
                previousDueAt: Value(l.previousDueAt),
                previousLastCompletedAt: Value(l.previousLastCompletedAt),
                previousSnoozedUntil: Value(l.previousSnoozedUntil),
              ),
              mode: InsertMode.insertOrReplace,
            );
      }
      for (final d in snapshot.documents) {
        await db
            .into(db.itemDocuments)
            .insert(
              ItemDocumentsCompanion.insert(
                id: Value(d.id),
                itemId: d.itemId,
                title: d.title,
                docType: d.docType.storageKey,
                date: d.date,
                filePath: Value(d.filePath),
                notes: Value(d.notes),
                createdAt: d.createdAt,
              ),
              mode: InsertMode.insertOrReplace,
            );
      }
    });
  }

  // ---------------------------------------------------------------------------
  // Maintenance tasks CRUD & transactional actions
  // ---------------------------------------------------------------------------

  Future<int> createTask(MaintenanceTaskDraft draft) async {
    final start = HomeDateUtils.dateOnly(draft.startDate);
    final nextDue = HomeDateUtils.dateOnly(draft.nextDueAt ?? start);
    return db
        .into(db.maintenanceTasks)
        .insert(
          MaintenanceTasksCompanion.insert(
            itemId: Value(draft.itemId),
            roomId: Value(draft.roomId),
            title: draft.title.trim(),
            intervalDays: draft.intervalDays < 1 ? 1 : draft.intervalDays,
            startDate: start,
            nextDueAt: nextDue,
            notes: Value(_nullIfBlank(draft.notes)),
            isEnabled: Value(draft.isEnabled),
          ),
        );
  }

  Future<void> updateTask(int taskId, MaintenanceTaskDraft draft) async {
    final start = HomeDateUtils.dateOnly(draft.startDate);
    final nextDue = HomeDateUtils.dateOnly(draft.nextDueAt ?? start);
    await (db.update(
      db.maintenanceTasks,
    )..where((t) => t.id.equals(taskId))).write(
      MaintenanceTasksCompanion(
        itemId: Value(draft.itemId),
        roomId: Value(draft.roomId),
        title: Value(draft.title.trim()),
        intervalDays: Value(draft.intervalDays < 1 ? 1 : draft.intervalDays),
        startDate: Value(start),
        nextDueAt: Value(nextDue),
        snoozedUntil: const Value(null),
        notes: Value(_nullIfBlank(draft.notes)),
        isEnabled: Value(draft.isEnabled),
      ),
    );
  }

  Future<void> deleteTask(int taskId) async {
    await (db.delete(
      db.maintenanceTasks,
    )..where((t) => t.id.equals(taskId))).go();
  }

  /// Completes a task atomically: writes an undoable [ServiceLogRecord],
  /// updates `lastCompletedAt`, advances `nextDueAt`, and clears any snooze.
  Future<int> completeTask({
    required int taskId,
    DateTime? performedAt,
    double? cost,
    String? provider,
    String? notes,
  }) async {
    final when = performedAt ?? _now;
    return db.transaction(() async {
      final task = await (db.select(
        db.maintenanceTasks,
      )..where((t) => t.id.equals(taskId))).getSingleOrNull();
      if (task == null) {
        throw StateError('Maintenance task $taskId not found.');
      }

      final nextDue = ScheduleCalculator.nextDueAfterComplete(
        completedAt: when,
        intervalDays: task.intervalDays,
      );

      final logId = await db
          .into(db.serviceLogs)
          .insert(
            ServiceLogsCompanion.insert(
              itemId: Value(task.itemId),
              taskId: Value(task.id),
              roomId: Value(task.roomId),
              title: task.title,
              serviceType: ServiceType.maintenance.storageKey,
              performedAt: when,
              cost: Value(cost),
              provider: Value(_nullIfBlank(provider)),
              notes: Value(_nullIfBlank(notes)),
              wasSkipped: const Value(false),
              previousDueAt: Value(task.nextDueAt),
              previousLastCompletedAt: Value(task.lastCompletedAt),
              previousSnoozedUntil: Value(task.snoozedUntil),
            ),
          );

      await (db.update(
        db.maintenanceTasks,
      )..where((t) => t.id.equals(taskId))).write(
        MaintenanceTasksCompanion(
          lastCompletedAt: Value(when),
          nextDueAt: Value(nextDue),
          snoozedUntil: const Value(null),
        ),
      );

      return logId;
    });
  }

  /// Skips a task atomically: advances `nextDueAt` past today and logs an
  /// auditable, undoable `ServiceLogRecord` with `wasSkipped = true`.
  Future<int> skipTask({
    required int taskId,
    DateTime? performedAt,
    String? notes,
  }) async {
    final when = performedAt ?? _now;
    return db.transaction(() async {
      final task = await (db.select(
        db.maintenanceTasks,
      )..where((t) => t.id.equals(taskId))).getSingleOrNull();
      if (task == null) {
        throw StateError('Maintenance task $taskId not found.');
      }

      final nextDue = ScheduleCalculator.nextDueAfterSkip(
        currentDueAt: task.nextDueAt,
        intervalDays: task.intervalDays,
        now: when,
      );

      final logId = await db
          .into(db.serviceLogs)
          .insert(
            ServiceLogsCompanion.insert(
              itemId: Value(task.itemId),
              taskId: Value(task.id),
              roomId: Value(task.roomId),
              title: task.title,
              serviceType: ServiceType.maintenance.storageKey,
              performedAt: when,
              notes: Value(_nullIfBlank(notes)),
              wasSkipped: const Value(true),
              previousDueAt: Value(task.nextDueAt),
              previousLastCompletedAt: Value(task.lastCompletedAt),
              previousSnoozedUntil: Value(task.snoozedUntil),
            ),
          );

      await (db.update(
        db.maintenanceTasks,
      )..where((t) => t.id.equals(taskId))).write(
        MaintenanceTasksCompanion(
          nextDueAt: Value(nextDue),
          snoozedUntil: const Value(null),
        ),
      );

      return logId;
    });
  }

  /// Snoozes a task forward by [days] without logging completion.
  Future<void> snoozeTask({required int taskId, required int days}) async {
    await db.transaction(() async {
      final task = await (db.select(
        db.maintenanceTasks,
      )..where((t) => t.id.equals(taskId))).getSingleOrNull();
      if (task == null) {
        throw StateError('Maintenance task $taskId not found.');
      }

      final until = ScheduleCalculator.snoozeUntil(
        currentDueAt: task.nextDueAt,
        days: days,
        now: _now,
      );

      await (db.update(db.maintenanceTasks)..where((t) => t.id.equals(taskId)))
          .write(MaintenanceTasksCompanion(snoozedUntil: Value(until)));
    });
  }

  // ---------------------------------------------------------------------------
  // Service logs CRUD & undo
  // ---------------------------------------------------------------------------

  Future<int> createServiceLog(ServiceLogDraft draft) async {
    return db
        .into(db.serviceLogs)
        .insert(
          ServiceLogsCompanion.insert(
            itemId: Value(draft.itemId),
            roomId: Value(draft.roomId),
            title: draft.title.trim(),
            serviceType: draft.serviceType.storageKey,
            performedAt: draft.performedAt,
            cost: Value(draft.cost),
            provider: Value(_nullIfBlank(draft.provider)),
            notes: Value(_nullIfBlank(draft.notes)),
            wasSkipped: const Value(false),
          ),
        );
  }

  Future<void> updateServiceLog(int logId, ServiceLogDraft draft) async {
    await (db.update(db.serviceLogs)..where((t) => t.id.equals(logId))).write(
      ServiceLogsCompanion(
        itemId: Value(draft.itemId),
        roomId: Value(draft.roomId),
        title: Value(draft.title.trim()),
        serviceType: Value(draft.serviceType.storageKey),
        performedAt: Value(draft.performedAt),
        cost: Value(draft.cost),
        provider: Value(_nullIfBlank(draft.provider)),
        notes: Value(_nullIfBlank(draft.notes)),
      ),
    );
  }

  /// Deletes a service log and, if it originated from a task completion/skip,
  /// restores that task's prior due state inside the same transaction.
  Future<bool> undoServiceLog(int logId) async {
    return db.transaction(() async {
      final log = await (db.select(
        db.serviceLogs,
      )..where((t) => t.id.equals(logId))).getSingleOrNull();
      if (log == null) return false;

      if (log.taskId != null && log.previousDueAt != null) {
        await (db.update(
          db.maintenanceTasks,
        )..where((t) => t.id.equals(log.taskId!))).write(
          MaintenanceTasksCompanion(
            nextDueAt: Value(log.previousDueAt!),
            lastCompletedAt: Value(log.previousLastCompletedAt),
            snoozedUntil: Value(log.previousSnoozedUntil),
          ),
        );
      }

      await (db.delete(db.serviceLogs)..where((t) => t.id.equals(logId))).go();
      return true;
    });
  }

  // ---------------------------------------------------------------------------
  // Documents CRUD
  // ---------------------------------------------------------------------------

  Future<int> createDocument(ItemDocumentDraft draft) async {
    return db
        .into(db.itemDocuments)
        .insert(
          ItemDocumentsCompanion.insert(
            itemId: draft.itemId,
            title: draft.title.trim(),
            docType: draft.docType.storageKey,
            date: HomeDateUtils.dateOnly(draft.date),
            filePath: Value(_nullIfBlank(draft.filePath)),
            notes: Value(_nullIfBlank(draft.notes)),
            createdAt: _now,
          ),
        );
  }

  Future<void> deleteDocument(int docId) async {
    await (db.delete(db.itemDocuments)..where((t) => t.id.equals(docId))).go();
  }

  // ---------------------------------------------------------------------------
  // Settings
  // ---------------------------------------------------------------------------

  Future<UserPreferences> getSettings() async {
    final row = await (db.select(
      db.appSettings,
    )..where((t) => t.id.equals(1))).getSingleOrNull();
    return row == null ? const UserPreferences() : _mapSettings(row);
  }

  Future<void> updateSettings(UserPreferences prefs) async {
    await db
        .into(db.appSettings)
        .insert(
          AppSettingsCompanion.insert(
            id: const Value(1),
            themeMode: Value(prefs.themeMode.storageKey),
            currency: Value(prefs.currency.storageKey),
            notificationsEnabled: Value(prefs.notificationsEnabled),
            onboardingCompleted: Value(prefs.onboardingCompleted),
            digestEnabled: Value(prefs.digestEnabled),
            digestHour: Value(prefs.digestHour),
            quietStartHour: Value(prefs.quietStartHour),
            quietEndHour: Value(prefs.quietEndHour),
            reduceMotion: Value(prefs.reduceMotion),
            largeText: Value(prefs.largeText),
          ),
          mode: InsertMode.insertOrReplace,
        );
  }

  // ---------------------------------------------------------------------------
  // Backup export / import / clear-all
  // ---------------------------------------------------------------------------

  Future<String> exportBackupJson() async {
    final roomRows = await db.select(db.rooms).get();
    final itemRows = await db.select(db.homeItems).get();
    final taskRows = await db.select(db.maintenanceTasks).get();
    final logRows = await db.select(db.serviceLogs).get();
    final docRows = await db.select(db.itemDocuments).get();
    final prefs = await getSettings();

    final backup = HomeKeepBackup(
      exportedAt: _now,
      preferences: prefs,
      rooms: roomRows.map(_mapRoom).toList(),
      items: itemRows.map(_mapItem).toList(),
      tasks: taskRows.map(_mapTask).toList(),
      serviceLogs: logRows.map(_mapServiceLog).toList(),
      documents: docRows.map(_mapDocument).toList(),
    );
    return BackupSerializer.encode(backup);
  }

  /// Validates and atomically replaces all database records from [jsonText].
  /// Throws [BackupValidationException] without modifying data if invalid.
  Future<HomeKeepBackup> importBackupJson(String jsonText) async {
    final backup = BackupSerializer.decodeAndValidate(jsonText);

    await db.transaction(() async {
      await _clearAllRecordsInsideTransaction();

      await db
          .into(db.appSettings)
          .insert(
            AppSettingsCompanion.insert(
              id: const Value(1),
              themeMode: Value(backup.preferences.themeMode.storageKey),
              currency: Value(backup.preferences.currency.storageKey),
              notificationsEnabled: Value(
                backup.preferences.notificationsEnabled,
              ),
              onboardingCompleted: Value(
                backup.preferences.onboardingCompleted,
              ),
              digestEnabled: Value(backup.preferences.digestEnabled),
              digestHour: Value(backup.preferences.digestHour),
              quietStartHour: Value(backup.preferences.quietStartHour),
              quietEndHour: Value(backup.preferences.quietEndHour),
              reduceMotion: Value(backup.preferences.reduceMotion),
              largeText: Value(backup.preferences.largeText),
            ),
            mode: InsertMode.insertOrReplace,
          );

      for (final r in backup.rooms) {
        await db
            .into(db.rooms)
            .insert(
              RoomsCompanion.insert(
                id: Value(r.id),
                name: r.name,
                iconKey: Value(r.iconKey.storageKey),
                notes: Value(r.notes),
                createdAt: r.createdAt,
                updatedAt: r.updatedAt,
              ),
            );
      }

      for (final i in backup.items) {
        await db
            .into(db.homeItems)
            .insert(
              HomeItemsCompanion.insert(
                id: Value(i.id),
                name: i.name,
                roomId: Value(i.roomId),
                category: i.category.storageKey,
                brand: Value(i.brand),
                model: Value(i.model),
                serialNumber: Value(i.serialNumber),
                purchaseDate: Value(i.purchaseDate),
                purchasePrice: Value(i.purchasePrice),
                warrantyExpiryDate: Value(i.warrantyExpiryDate),
                photoPath: Value(i.photoPath),
                notes: Value(i.notes),
                isArchived: Value(i.isArchived),
                createdAt: i.createdAt,
                updatedAt: i.updatedAt,
              ),
            );
      }

      for (final t in backup.tasks) {
        await db
            .into(db.maintenanceTasks)
            .insert(
              MaintenanceTasksCompanion.insert(
                id: Value(t.id),
                itemId: Value(t.itemId),
                roomId: Value(t.roomId),
                title: t.title,
                intervalDays: t.intervalDays,
                startDate: t.startDate,
                lastCompletedAt: Value(t.lastCompletedAt),
                nextDueAt: t.nextDueAt,
                snoozedUntil: Value(t.snoozedUntil),
                notes: Value(t.notes),
                isEnabled: Value(t.isEnabled),
              ),
            );
      }

      for (final l in backup.serviceLogs) {
        await db
            .into(db.serviceLogs)
            .insert(
              ServiceLogsCompanion.insert(
                id: Value(l.id),
                itemId: Value(l.itemId),
                taskId: Value(l.taskId),
                roomId: Value(l.roomId),
                title: l.title,
                serviceType: l.serviceType.storageKey,
                performedAt: l.performedAt,
                cost: Value(l.cost),
                provider: Value(l.provider),
                notes: Value(l.notes),
                wasSkipped: Value(l.wasSkipped),
                previousDueAt: Value(l.previousDueAt),
                previousLastCompletedAt: Value(l.previousLastCompletedAt),
                previousSnoozedUntil: Value(l.previousSnoozedUntil),
              ),
            );
      }

      for (final d in backup.documents) {
        await db
            .into(db.itemDocuments)
            .insert(
              ItemDocumentsCompanion.insert(
                id: Value(d.id),
                itemId: d.itemId,
                title: d.title,
                docType: d.docType.storageKey,
                date: d.date,
                filePath: Value(d.filePath),
                notes: Value(d.notes),
                createdAt: d.createdAt,
              ),
            );
      }
    });

    return backup;
  }

  /// Clears all user records inside a transaction.
  Future<void> clearAllData({bool resetOnboarding = false}) async {
    await db.transaction(() async {
      await _clearAllRecordsInsideTransaction();
      if (resetOnboarding) {
        await (db.update(db.appSettings)..where((t) => t.id.equals(1))).write(
          const AppSettingsCompanion(onboardingCompleted: Value(false)),
        );
      }
    });
  }

  Future<void> _clearAllRecordsInsideTransaction() async {
    await db.delete(db.projectTasks).go();
    await db.delete(db.projects).go();
    await db.delete(db.contractorVisits).go();
    await db.delete(db.contractors).go();
    await db.delete(db.warrantyClaims).go();
    await db.delete(db.safetyChecks).go();
    await db.delete(db.expiringDocuments).go();
    await db.delete(db.inspections).go();
    await db.delete(db.seasonalPlans).go();
    await db.delete(db.savedFilters).go();
    await db.delete(db.itemPhotos).go();
    await db.delete(db.backupSnapshots).go();
    await db.delete(db.budgets).go();
    await db.delete(db.meterReadings).go();
    await db.delete(db.consumables).go();
    await db.delete(db.itemDocuments).go();
    await db.delete(db.serviceLogs).go();
    await db.delete(db.maintenanceTasks).go();
    await db.delete(db.homeItems).go();
    await db.delete(db.rooms).go();
  }

  // ---------------------------------------------------------------------------
  // Row mappers
  // ---------------------------------------------------------------------------

  static String? _nullIfBlank(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  static RoomRecord _mapRoom(Room row) => RoomRecord(
    id: row.id,
    name: row.name,
    iconKey: RoomIconKey.fromStorage(row.iconKey),
    notes: row.notes,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );

  static HomeItemRecord _mapItem(HomeItem row) => HomeItemRecord(
    id: row.id,
    name: row.name,
    roomId: row.roomId,
    category: ItemCategory.fromStorage(row.category),
    brand: row.brand,
    model: row.model,
    serialNumber: row.serialNumber,
    purchaseDate: row.purchaseDate,
    purchasePrice: row.purchasePrice,
    warrantyExpiryDate: row.warrantyExpiryDate,
    photoPath: row.photoPath,
    notes: row.notes,
    isArchived: row.isArchived,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );

  static MaintenanceTaskRecord _mapTask(MaintenanceTask row) =>
      MaintenanceTaskRecord(
        id: row.id,
        itemId: row.itemId,
        roomId: row.roomId,
        title: row.title,
        intervalDays: row.intervalDays,
        startDate: row.startDate,
        lastCompletedAt: row.lastCompletedAt,
        nextDueAt: row.nextDueAt,
        snoozedUntil: row.snoozedUntil,
        notes: row.notes,
        isEnabled: row.isEnabled,
      );

  static ServiceLogRecord _mapServiceLog(ServiceLog row) => ServiceLogRecord(
    id: row.id,
    itemId: row.itemId,
    taskId: row.taskId,
    roomId: row.roomId,
    title: row.title,
    serviceType: ServiceType.fromStorage(row.serviceType),
    performedAt: row.performedAt,
    cost: row.cost,
    provider: row.provider,
    notes: row.notes,
    wasSkipped: row.wasSkipped,
    previousDueAt: row.previousDueAt,
    previousLastCompletedAt: row.previousLastCompletedAt,
    previousSnoozedUntil: row.previousSnoozedUntil,
  );

  static ItemDocumentRecord _mapDocument(ItemDocument row) =>
      ItemDocumentRecord(
        id: row.id,
        itemId: row.itemId,
        title: row.title,
        docType: DocumentType.fromStorage(row.docType),
        date: row.date,
        filePath: row.filePath,
        notes: row.notes,
        createdAt: row.createdAt,
      );

  static UserPreferences _mapSettings(AppSetting row) => UserPreferences(
    themeMode: AppThemeChoice.fromStorage(row.themeMode),
    currency: CurrencyChoice.fromStorage(row.currency),
    notificationsEnabled: row.notificationsEnabled,
    onboardingCompleted: row.onboardingCompleted,
    digestEnabled: row.digestEnabled,
    digestHour: row.digestHour,
    quietStartHour: row.quietStartHour,
    quietEndHour: row.quietEndHour,
    reduceMotion: row.reduceMotion,
    largeText: row.largeText,
  );
}
