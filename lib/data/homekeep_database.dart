import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'homekeep_database.g.dart';

/// Rooms and areas table. Starts completely empty — never pre-populated.
@TableIndex(name: 'idx_rooms_name', columns: {#name})
class Rooms extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 60)();
  TextColumn get iconKey => text().withDefault(const Constant('house'))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Appliances and home systems table.
/// Deleting a room sets [roomId] to NULL so items and history are preserved.
@TableIndex(name: 'idx_items_room_id', columns: {#roomId})
@TableIndex(name: 'idx_items_category', columns: {#category})
@TableIndex(name: 'idx_items_archived', columns: {#isArchived})
@TableIndex(name: 'idx_items_name', columns: {#name})
@TableIndex(name: 'idx_items_warranty_expiry', columns: {#warrantyExpiryDate})
class HomeItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  IntColumn get roomId =>
      integer().nullable().references(Rooms, #id, onDelete: KeyAction.setNull)();
  TextColumn get category => text()();
  TextColumn get brand => text().nullable()();
  TextColumn get model => text().nullable()();
  TextColumn get serialNumber => text().nullable()();
  DateTimeColumn get purchaseDate => dateTime().nullable()();
  RealColumn get purchasePrice => real().nullable()();
  DateTimeColumn get warrantyExpiryDate => dateTime().nullable()();
  TextColumn get photoPath => text().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Recurring maintenance tasks per item, room, or whole home.
@TableIndex(name: 'idx_tasks_item_id', columns: {#itemId})
@TableIndex(name: 'idx_tasks_room_id', columns: {#roomId})
@TableIndex(name: 'idx_tasks_next_due', columns: {#nextDueAt})
class MaintenanceTasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get itemId => integer()
      .nullable()
      .references(HomeItems, #id, onDelete: KeyAction.cascade)();
  IntColumn get roomId =>
      integer().nullable().references(Rooms, #id, onDelete: KeyAction.setNull)();
  TextColumn get title => text().withLength(min: 1, max: 100)();
  IntColumn get intervalDays => integer()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get lastCompletedAt => dateTime().nullable()();
  DateTimeColumn get nextDueAt => dateTime()();
  DateTimeColumn get snoozedUntil => dateTime().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isEnabled => boolean().withDefault(const Constant(true))();
}

/// Service, repair, inspection, installation, and skipped-task history.
@TableIndex(name: 'idx_service_logs_item_id', columns: {#itemId})
@TableIndex(name: 'idx_service_logs_task_id', columns: {#taskId})
@TableIndex(name: 'idx_service_logs_room_id', columns: {#roomId})
@TableIndex(name: 'idx_service_logs_performed_at', columns: {#performedAt})
@TableIndex(name: 'idx_service_logs_type', columns: {#serviceType})
class ServiceLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get itemId => integer()
      .nullable()
      .references(HomeItems, #id, onDelete: KeyAction.cascade)();
  IntColumn get taskId => integer()
      .nullable()
      .references(MaintenanceTasks, #id, onDelete: KeyAction.setNull)();
  IntColumn get roomId =>
      integer().nullable().references(Rooms, #id, onDelete: KeyAction.setNull)();
  TextColumn get title => text().withLength(min: 1, max: 100)();
  TextColumn get serviceType => text()();
  DateTimeColumn get performedAt => dateTime()();
  RealColumn get cost => real().nullable()();
  TextColumn get provider => text().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get wasSkipped => boolean().withDefault(const Constant(false))();
  DateTimeColumn get previousDueAt => dateTime().nullable()();
  DateTimeColumn get previousLastCompletedAt => dateTime().nullable()();
  DateTimeColumn get previousSnoozedUntil => dateTime().nullable()();
}

/// Documents and note records attached to an item.
@TableIndex(name: 'idx_documents_item_id', columns: {#itemId})
@TableIndex(name: 'idx_documents_type', columns: {#docType})
@TableIndex(name: 'idx_documents_date', columns: {#date})
class ItemDocuments extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get itemId =>
      integer().references(HomeItems, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text().withLength(min: 1, max: 100)();
  TextColumn get docType => text()();
  DateTimeColumn get date => dateTime()();
  TextColumn get filePath => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}


/// Monthly maintenance budgets scoped to the whole home, a room, or a category.
@TableIndex(name: 'idx_budgets_room_id', columns: {#roomId})
@TableIndex(name: 'idx_budgets_scope', columns: {#scope})
class Budgets extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  TextColumn get scope => text().withDefault(const Constant('home'))();
  IntColumn get roomId =>
      integer().nullable().references(Rooms, #id, onDelete: KeyAction.setNull)();
  TextColumn get category => text().nullable()();
  RealColumn get monthlyLimit => real()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Utility meter readings (energy, water, gas) entered by the user.
@TableIndex(name: 'idx_meter_readings_type', columns: {#meterType})
@TableIndex(name: 'idx_meter_readings_read_at', columns: {#readAt})
class MeterReadings extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get meterType => text()();
  RealColumn get reading => real()();
  TextColumn get unit => text().withDefault(const Constant('kWh'))();
  DateTimeColumn get readAt => dateTime()();
  RealColumn get costPerUnit => real().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}

/// Consumables and spares inventory with reorder thresholds.
@TableIndex(name: 'idx_consumables_room_id', columns: {#roomId})
@TableIndex(name: 'idx_consumables_name', columns: {#name})
class Consumables extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  TextColumn get category => text().withDefault(const Constant('general'))();
  IntColumn get roomId =>
      integer().nullable().references(Rooms, #id, onDelete: KeyAction.setNull)();
  RealColumn get quantity => real().withDefault(const Constant(0))();
  TextColumn get unit => text().withDefault(const Constant('pcs'))();
  RealColumn get reorderThreshold => real().withDefault(const Constant(1))();
  RealColumn get unitCost => real().nullable()();
  DateTimeColumn get expiryDate => dateTime().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}


/// Contractor / service provider directory entries.
@TableIndex(name: 'idx_contractors_name', columns: {#name})
@TableIndex(name: 'idx_contractors_trade', columns: {#trade})
class Contractors extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  TextColumn get trade => text().withDefault(const Constant('general'))();
  TextColumn get phone => text().nullable()();
  TextColumn get email => text().nullable()();
  IntColumn get rating => integer().withDefault(const Constant(0))();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Visits performed by a contractor, optionally tied to an item or room.
@TableIndex(name: 'idx_contractor_visits_contractor', columns: {#contractorId})
@TableIndex(name: 'idx_contractor_visits_visited_at', columns: {#visitedAt})
class ContractorVisits extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get contractorId => integer()
      .references(Contractors, #id, onDelete: KeyAction.cascade)();
  IntColumn get itemId => integer()
      .nullable()
      .references(HomeItems, #id, onDelete: KeyAction.setNull)();
  IntColumn get roomId =>
      integer().nullable().references(Rooms, #id, onDelete: KeyAction.setNull)();
  TextColumn get title => text().withLength(min: 1, max: 100)();
  DateTimeColumn get visitedAt => dateTime()();
  RealColumn get cost => real().nullable()();
  IntColumn get rating => integer().nullable()();
  TextColumn get notes => text().nullable()();
}

/// Warranty claims filed against an item.
@TableIndex(name: 'idx_warranty_claims_item', columns: {#itemId})
@TableIndex(name: 'idx_warranty_claims_status', columns: {#status})
class WarrantyClaims extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get itemId =>
      integer().references(HomeItems, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text().withLength(min: 1, max: 100)();
  TextColumn get status => text().withDefault(const Constant('draft'))();
  TextColumn get claimNumber => text().nullable()();
  DateTimeColumn get filedAt => dateTime().nullable()();
  DateTimeColumn get resolvedAt => dateTime().nullable()();
  RealColumn get amountClaimed => real().nullable()();
  RealColumn get amountApproved => real().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Safety devices and recurring safety checks (smoke, CO, extinguisher...).
@TableIndex(name: 'idx_safety_checks_room', columns: {#roomId})
@TableIndex(name: 'idx_safety_checks_type', columns: {#safetyType})
class SafetyChecks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  TextColumn get safetyType => text().withDefault(const Constant('smoke'))();
  IntColumn get roomId =>
      integer().nullable().references(Rooms, #id, onDelete: KeyAction.setNull)();
  IntColumn get itemId => integer()
      .nullable()
      .references(HomeItems, #id, onDelete: KeyAction.setNull)();
  DateTimeColumn get installedAt => dateTime().nullable()();
  DateTimeColumn get expiresAt => dateTime().nullable()();
  DateTimeColumn get lastCheckedAt => dateTime().nullable()();
  IntColumn get intervalDays => integer().withDefault(const Constant(30))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Standalone documents with expiry dates (insurance, permits, certificates).
@TableIndex(name: 'idx_expiring_documents_expires', columns: {#expiresAt})
class ExpiringDocuments extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 100)();
  TextColumn get docType => text().withDefault(const Constant('other'))();
  IntColumn get itemId => integer()
      .nullable()
      .references(HomeItems, #id, onDelete: KeyAction.setNull)();
  DateTimeColumn get issuedAt => dateTime().nullable()();
  DateTimeColumn get expiresAt => dateTime()();
  IntColumn get reminderDays => integer().withDefault(const Constant(30))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}


/// Renovation / improvement projects.
@TableIndex(name: 'idx_projects_status', columns: {#status})
@TableIndex(name: 'idx_projects_room', columns: {#roomId})
class Projects extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  IntColumn get roomId =>
      integer().nullable().references(Rooms, #id, onDelete: KeyAction.setNull)();
  TextColumn get status => text().withDefault(const Constant('planned'))();
  RealColumn get budget => real().nullable()();
  DateTimeColumn get startDate => dateTime().nullable()();
  DateTimeColumn get targetDate => dateTime().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Tasks inside a renovation project with estimated and actual costs.
@TableIndex(name: 'idx_project_tasks_project', columns: {#projectId})
class ProjectTasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get projectId =>
      integer().references(Projects, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text().withLength(min: 1, max: 100)();
  BoolColumn get isDone => boolean().withDefault(const Constant(false))();
  RealColumn get estimatedCost => real().nullable()();
  RealColumn get actualCost => real().nullable()();
  DateTimeColumn get dueDate => dateTime().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}

/// Room condition inspections with scored dimensions (1-5 each).
@TableIndex(name: 'idx_inspections_room', columns: {#roomId})
@TableIndex(name: 'idx_inspections_at', columns: {#inspectedAt})
class Inspections extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get roomId =>
      integer().nullable().references(Rooms, #id, onDelete: KeyAction.setNull)();
  DateTimeColumn get inspectedAt => dateTime()();
  IntColumn get structureScore => integer().withDefault(const Constant(3))();
  IntColumn get cleanlinessScore => integer().withDefault(const Constant(3))();
  IntColumn get safetyScore => integer().withDefault(const Constant(3))();
  IntColumn get systemsScore => integer().withDefault(const Constant(3))();
  TextColumn get inspector => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}

/// Record of a user-confirmed seasonal checklist generation.
class SeasonalPlans extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get season => text()();
  IntColumn get year => integer()();
  IntColumn get confirmedCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
}


/// User-saved item list filters.
class SavedFilters extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  TextColumn get query => text().withDefault(const Constant(''))();
  IntColumn get roomId =>
      integer().nullable().references(Rooms, #id, onDelete: KeyAction.setNull)();
  TextColumn get category => text().nullable()();
  TextColumn get sortKey => text().withDefault(const Constant('name'))();
  BoolColumn get includeArchived =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
}

/// Photo timeline entries attached to an item (local file paths only).
@TableIndex(name: 'idx_item_photos_item', columns: {#itemId})
@TableIndex(name: 'idx_item_photos_taken_at', columns: {#takenAt})
class ItemPhotos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get itemId =>
      integer().references(HomeItems, #id, onDelete: KeyAction.cascade)();
  TextColumn get photoPath => text()();
  TextColumn get caption => text().nullable()();
  DateTimeColumn get takenAt => dateTime()();
  DateTimeColumn get createdAt => dateTime()();
}

/// Metadata for versioned backup snapshots kept on device.
class BackupSnapshots extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get label => text().withLength(min: 1, max: 100)();
  IntColumn get schemaVersion => integer()();
  IntColumn get recordCount => integer().withDefault(const Constant(0))();
  TextColumn get payload => text()();
  DateTimeColumn get createdAt => dateTime()();
}

/// Singleton user preferences row (id = 1).
class AppSettings extends Table {
  IntColumn get id => integer()();
  TextColumn get themeMode => text().withDefault(const Constant('system'))();
  TextColumn get currency => text().withDefault(const Constant('USD'))();
  BoolColumn get notificationsEnabled =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get onboardingCompleted =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get digestEnabled =>
      boolean().withDefault(const Constant(false))();
  IntColumn get digestHour => integer().withDefault(const Constant(8))();
  IntColumn get quietStartHour => integer().withDefault(const Constant(22))();
  IntColumn get quietEndHour => integer().withDefault(const Constant(7))();
  BoolColumn get reduceMotion =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get largeText => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Local SQLite database powered by Drift with foreign keys enforced.
@DriftDatabase(
  tables: [
    Rooms,
    HomeItems,
    MaintenanceTasks,
    ServiceLogs,
    ItemDocuments,
    AppSettings,
    Budgets,
    MeterReadings,
    Consumables,
    Contractors,
    ContractorVisits,
    WarrantyClaims,
    SafetyChecks,
    ExpiringDocuments,
    Projects,
    ProjectTasks,
    Inspections,
    SeasonalPlans,
    SavedFilters,
    ItemPhotos,
    BackupSnapshots,
  ],
)
class HomeKeepDatabase extends _$HomeKeepDatabase {
  HomeKeepDatabase(super.e);

  /// Opens an in-memory database suitable for unit and widget tests.
  factory HomeKeepDatabase.inMemory() =>
      HomeKeepDatabase(NativeDatabase.memory());

  /// Opens the persistent on-device SQLite database file.
  factory HomeKeepDatabase.persistent() => HomeKeepDatabase(_openConnection());

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await into(appSettings).insert(
            AppSettingsCompanion.insert(id: const Value(1)),
            mode: InsertMode.insertOrIgnore,
          );
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(budgets);
            await m.createTable(meterReadings);
            await m.createTable(consumables);
          }
          if (from < 3) {
            await m.createTable(contractors);
            await m.createTable(contractorVisits);
            await m.createTable(warrantyClaims);
            await m.createTable(safetyChecks);
            await m.createTable(expiringDocuments);
          }
          if (from < 4) {
            await m.createTable(projects);
            await m.createTable(projectTasks);
            await m.createTable(inspections);
            await m.createTable(seasonalPlans);
          }
          if (from < 5) {
            await m.createTable(savedFilters);
            await m.createTable(itemPhotos);
            await m.createTable(backupSnapshots);
            await m.addColumn(appSettings, appSettings.digestEnabled);
            await m.addColumn(appSettings, appSettings.digestHour);
            await m.addColumn(appSettings, appSettings.quietStartHour);
            await m.addColumn(appSettings, appSettings.quietEndHour);
            await m.addColumn(appSettings, appSettings.reduceMotion);
            await m.addColumn(appSettings, appSettings.largeText);
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON;');
          if (details.wasCreated) {
            await into(appSettings).insert(
              AppSettingsCompanion.insert(id: const Value(1)),
              mode: InsertMode.insertOrIgnore,
            );
          }
        },
      );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'homekeep.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
