import 'dart:convert';

import '../models/app_preferences.dart';
import '../models/document_type.dart';
import '../models/home_records.dart';
import '../models/item_category.dart';
import '../models/room_icon.dart';
import '../models/service_type.dart';

/// Thrown when an imported JSON backup fails schema or integrity validation.
class BackupValidationException implements Exception {
  const BackupValidationException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Complete serializable snapshot of HomeKeep data.
class HomeKeepBackup {
  const HomeKeepBackup({
    this.schemaVersion = BackupSerializer.currentSchemaVersion,
    required this.exportedAt,
    required this.preferences,
    required this.rooms,
    required this.items,
    required this.tasks,
    required this.serviceLogs,
    required this.documents,
  });

  final int schemaVersion;
  final DateTime exportedAt;
  final UserPreferences preferences;
  final List<RoomRecord> rooms;
  final List<HomeItemRecord> items;
  final List<MaintenanceTaskRecord> tasks;
  final List<ServiceLogRecord> serviceLogs;
  final List<ItemDocumentRecord> documents;
}

/// Strict JSON encoder/decoder with schema, type, enum, and FK validation.
abstract final class BackupSerializer {
  /// Backup format version. v2 adds digest/quiet-hours/accessibility
  /// preferences and a record-count manifest; v1 backups still import.
  static const int currentSchemaVersion = 2;
  static const int minSupportedSchemaVersion = 1;
  static const String appIdentifier = 'homekeep';

  static String encode(HomeKeepBackup backup) {
    final map = <String, dynamic>{
      'app': appIdentifier,
      'schemaVersion': backup.schemaVersion,
      'exportedAt': backup.exportedAt.toIso8601String(),
      'recordCounts': {
        'rooms': backup.rooms.length,
        'items': backup.items.length,
        'tasks': backup.tasks.length,
        'serviceLogs': backup.serviceLogs.length,
        'documents': backup.documents.length,
        'total':
            backup.rooms.length +
            backup.items.length +
            backup.tasks.length +
            backup.serviceLogs.length +
            backup.documents.length,
      },
      'preferences': {
        'themeMode': backup.preferences.themeMode.storageKey,
        'currency': backup.preferences.currency.storageKey,
        'notificationsEnabled': backup.preferences.notificationsEnabled,
        'onboardingCompleted': backup.preferences.onboardingCompleted,
        'digestEnabled': backup.preferences.digestEnabled,
        'digestHour': backup.preferences.digestHour,
        'quietStartHour': backup.preferences.quietStartHour,
        'quietEndHour': backup.preferences.quietEndHour,
        'reduceMotion': backup.preferences.reduceMotion,
        'largeText': backup.preferences.largeText,
      },
      'rooms': backup.rooms
          .map(
            (r) => {
              'id': r.id,
              'name': r.name,
              'iconKey': r.iconKey.storageKey,
              'notes': r.notes,
              'createdAt': r.createdAt.toIso8601String(),
              'updatedAt': r.updatedAt.toIso8601String(),
            },
          )
          .toList(),
      'items': backup.items
          .map(
            (i) => {
              'id': i.id,
              'name': i.name,
              'roomId': i.roomId,
              'category': i.category.storageKey,
              'brand': i.brand,
              'model': i.model,
              'serialNumber': i.serialNumber,
              'purchaseDate': i.purchaseDate?.toIso8601String(),
              'purchasePrice': i.purchasePrice,
              'warrantyExpiryDate': i.warrantyExpiryDate?.toIso8601String(),
              'photoPath': i.photoPath,
              'notes': i.notes,
              'isArchived': i.isArchived,
              'createdAt': i.createdAt.toIso8601String(),
              'updatedAt': i.updatedAt.toIso8601String(),
            },
          )
          .toList(),
      'tasks': backup.tasks
          .map(
            (t) => {
              'id': t.id,
              'itemId': t.itemId,
              'roomId': t.roomId,
              'title': t.title,
              'intervalDays': t.intervalDays,
              'startDate': t.startDate.toIso8601String(),
              'lastCompletedAt': t.lastCompletedAt?.toIso8601String(),
              'nextDueAt': t.nextDueAt.toIso8601String(),
              'snoozedUntil': t.snoozedUntil?.toIso8601String(),
              'notes': t.notes,
              'isEnabled': t.isEnabled,
            },
          )
          .toList(),
      'serviceLogs': backup.serviceLogs
          .map(
            (l) => {
              'id': l.id,
              'itemId': l.itemId,
              'taskId': l.taskId,
              'roomId': l.roomId,
              'title': l.title,
              'serviceType': l.serviceType.storageKey,
              'performedAt': l.performedAt.toIso8601String(),
              'cost': l.cost,
              'provider': l.provider,
              'notes': l.notes,
              'wasSkipped': l.wasSkipped,
              'previousDueAt': l.previousDueAt?.toIso8601String(),
              'previousLastCompletedAt': l.previousLastCompletedAt
                  ?.toIso8601String(),
              'previousSnoozedUntil': l.previousSnoozedUntil?.toIso8601String(),
            },
          )
          .toList(),
      'documents': backup.documents
          .map(
            (d) => {
              'id': d.id,
              'itemId': d.itemId,
              'title': d.title,
              'docType': d.docType.storageKey,
              'date': d.date.toIso8601String(),
              'filePath': d.filePath,
              'notes': d.notes,
              'createdAt': d.createdAt.toIso8601String(),
            },
          )
          .toList(),
    };
    return const JsonEncoder.withIndent('  ').convert(map);
  }

  static HomeKeepBackup decodeAndValidate(String jsonText) {
    final trimmed = jsonText.trim();
    if (trimmed.isEmpty) {
      throw const BackupValidationException('Backup JSON is empty.');
    }

    final Object? decoded;
    try {
      decoded = jsonDecode(trimmed);
    } on FormatException catch (e) {
      throw BackupValidationException('Invalid JSON syntax: ${e.message}');
    }

    if (decoded is! Map<String, dynamic>) {
      throw const BackupValidationException(
        'Backup root must be a JSON object.',
      );
    }

    final app = decoded['app'];
    if (app != appIdentifier) {
      throw const BackupValidationException(
        'Unrecognised backup format (expected HomeKeep backup).',
      );
    }

    final schemaVersion = _requireInt(decoded, 'schemaVersion');
    if (schemaVersion < minSupportedSchemaVersion ||
        schemaVersion > currentSchemaVersion) {
      throw BackupValidationException(
        'Unsupported backup schema version: $schemaVersion.',
      );
    }

    final exportedAt = _requireDate(decoded, 'exportedAt');
    final prefs = _parsePreferences(decoded['preferences']);

    final roomsRaw = _requireList(decoded, 'rooms');
    final itemsRaw = _requireList(decoded, 'items');
    final tasksRaw = _requireList(decoded, 'tasks');
    final logsRaw = _requireList(decoded, 'serviceLogs');
    final docsRaw = _requireList(decoded, 'documents');

    final rooms = <RoomRecord>[];
    final roomIds = <int>{};
    for (var i = 0; i < roomsRaw.length; i++) {
      final m = _requireMap(roomsRaw[i], 'rooms[$i]');
      final id = _requirePositiveId(m, 'id', 'rooms[$i]');
      if (!roomIds.add(id)) {
        throw BackupValidationException('Duplicate room id: $id.');
      }
      final name = _requireNonEmptyString(m, 'name', 'rooms[$i]');
      final iconKeyStr = _requireString(m, 'iconKey', 'rooms[$i]');
      if (!RoomIconKey.isValidStorageKey(iconKeyStr)) {
        throw BackupValidationException('Invalid room iconKey: $iconKeyStr.');
      }
      rooms.add(
        RoomRecord(
          id: id,
          name: name,
          iconKey: RoomIconKey.fromStorage(iconKeyStr),
          notes: _optionalString(m, 'notes', 'rooms[$i]'),
          createdAt: _requireDate(m, 'createdAt', 'rooms[$i]'),
          updatedAt: _requireDate(m, 'updatedAt', 'rooms[$i]'),
        ),
      );
    }

    final items = <HomeItemRecord>[];
    final itemIds = <int>{};
    for (var i = 0; i < itemsRaw.length; i++) {
      final m = _requireMap(itemsRaw[i], 'items[$i]');
      final id = _requirePositiveId(m, 'id', 'items[$i]');
      if (!itemIds.add(id)) {
        throw BackupValidationException('Duplicate item id: $id.');
      }
      final roomId = _optionalInt(m, 'roomId', 'items[$i]');
      if (roomId != null && !roomIds.contains(roomId)) {
        throw BackupValidationException(
          'items[$i] references missing roomId: $roomId.',
        );
      }
      final categoryStr = _requireString(m, 'category', 'items[$i]');
      if (!ItemCategory.isValidStorageKey(categoryStr)) {
        throw BackupValidationException('Invalid item category: $categoryStr.');
      }
      final price = _optionalNonNegativeDouble(m, 'purchasePrice', 'items[$i]');
      final purchaseDate = _optionalDate(m, 'purchaseDate', 'items[$i]');
      final warrantyDate = _optionalDate(m, 'warrantyExpiryDate', 'items[$i]');
      items.add(
        HomeItemRecord(
          id: id,
          name: _requireNonEmptyString(m, 'name', 'items[$i]'),
          roomId: roomId,
          category: ItemCategory.fromStorage(categoryStr),
          brand: _optionalString(m, 'brand', 'items[$i]'),
          model: _optionalString(m, 'model', 'items[$i]'),
          serialNumber: _optionalString(m, 'serialNumber', 'items[$i]'),
          purchaseDate: purchaseDate,
          purchasePrice: price,
          warrantyExpiryDate: warrantyDate,
          photoPath: _optionalString(m, 'photoPath', 'items[$i]'),
          notes: _optionalString(m, 'notes', 'items[$i]'),
          isArchived: _optionalBool(m, 'isArchived', 'items[$i]') ?? false,
          createdAt: _requireDate(m, 'createdAt', 'items[$i]'),
          updatedAt: _requireDate(m, 'updatedAt', 'items[$i]'),
        ),
      );
    }

    final tasks = <MaintenanceTaskRecord>[];
    final taskIds = <int>{};
    for (var i = 0; i < tasksRaw.length; i++) {
      final m = _requireMap(tasksRaw[i], 'tasks[$i]');
      final id = _requirePositiveId(m, 'id', 'tasks[$i]');
      if (!taskIds.add(id)) {
        throw BackupValidationException('Duplicate task id: $id.');
      }
      final itemId = _optionalInt(m, 'itemId', 'tasks[$i]');
      if (itemId != null && !itemIds.contains(itemId)) {
        throw BackupValidationException(
          'tasks[$i] references missing itemId: $itemId.',
        );
      }
      final roomId = _optionalInt(m, 'roomId', 'tasks[$i]');
      if (roomId != null && !roomIds.contains(roomId)) {
        throw BackupValidationException(
          'tasks[$i] references missing roomId: $roomId.',
        );
      }
      final intervalDays = _requireInt(m, 'intervalDays', 'tasks[$i]');
      if (intervalDays < 1) {
        throw BackupValidationException('tasks[$i].intervalDays must be >= 1.');
      }
      tasks.add(
        MaintenanceTaskRecord(
          id: id,
          itemId: itemId,
          roomId: roomId,
          title: _requireNonEmptyString(m, 'title', 'tasks[$i]'),
          intervalDays: intervalDays,
          startDate: _requireDate(m, 'startDate', 'tasks[$i]'),
          lastCompletedAt: _optionalDate(m, 'lastCompletedAt', 'tasks[$i]'),
          nextDueAt: _requireDate(m, 'nextDueAt', 'tasks[$i]'),
          snoozedUntil: _optionalDate(m, 'snoozedUntil', 'tasks[$i]'),
          notes: _optionalString(m, 'notes', 'tasks[$i]'),
          isEnabled: _optionalBool(m, 'isEnabled', 'tasks[$i]') ?? true,
        ),
      );
    }

    final logs = <ServiceLogRecord>[];
    final logIds = <int>{};
    for (var i = 0; i < logsRaw.length; i++) {
      final m = _requireMap(logsRaw[i], 'serviceLogs[$i]');
      final id = _requirePositiveId(m, 'id', 'serviceLogs[$i]');
      if (!logIds.add(id)) {
        throw BackupValidationException('Duplicate service log id: $id.');
      }
      final itemId = _optionalInt(m, 'itemId', 'serviceLogs[$i]');
      if (itemId != null && !itemIds.contains(itemId)) {
        throw BackupValidationException(
          'serviceLogs[$i] references missing itemId: $itemId.',
        );
      }
      final taskId = _optionalInt(m, 'taskId', 'serviceLogs[$i]');
      if (taskId != null && !taskIds.contains(taskId)) {
        throw BackupValidationException(
          'serviceLogs[$i] references missing taskId: $taskId.',
        );
      }
      final roomId = _optionalInt(m, 'roomId', 'serviceLogs[$i]');
      if (roomId != null && !roomIds.contains(roomId)) {
        throw BackupValidationException(
          'serviceLogs[$i] references missing roomId: $roomId.',
        );
      }
      final typeStr = _requireString(m, 'serviceType', 'serviceLogs[$i]');
      if (!ServiceType.isValidStorageKey(typeStr)) {
        throw BackupValidationException(
          'Invalid serviceLogs[$i].serviceType: $typeStr.',
        );
      }
      logs.add(
        ServiceLogRecord(
          id: id,
          itemId: itemId,
          taskId: taskId,
          roomId: roomId,
          title: _requireNonEmptyString(m, 'title', 'serviceLogs[$i]'),
          serviceType: ServiceType.fromStorage(typeStr),
          performedAt: _requireDate(m, 'performedAt', 'serviceLogs[$i]'),
          cost: _optionalNonNegativeDouble(m, 'cost', 'serviceLogs[$i]'),
          provider: _optionalString(m, 'provider', 'serviceLogs[$i]'),
          notes: _optionalString(m, 'notes', 'serviceLogs[$i]'),
          wasSkipped:
              _optionalBool(m, 'wasSkipped', 'serviceLogs[$i]') ?? false,
          previousDueAt: _optionalDate(m, 'previousDueAt', 'serviceLogs[$i]'),
          previousLastCompletedAt: _optionalDate(
            m,
            'previousLastCompletedAt',
            'serviceLogs[$i]',
          ),
          previousSnoozedUntil: _optionalDate(
            m,
            'previousSnoozedUntil',
            'serviceLogs[$i]',
          ),
        ),
      );
    }

    final documents = <ItemDocumentRecord>[];
    final docIds = <int>{};
    for (var i = 0; i < docsRaw.length; i++) {
      final m = _requireMap(docsRaw[i], 'documents[$i]');
      final id = _requirePositiveId(m, 'id', 'documents[$i]');
      if (!docIds.add(id)) {
        throw BackupValidationException('Duplicate document id: $id.');
      }
      final itemId = _requireInt(m, 'itemId', 'documents[$i]');
      if (!itemIds.contains(itemId)) {
        throw BackupValidationException(
          'documents[$i] references missing itemId: $itemId.',
        );
      }
      final docTypeStr = _requireString(m, 'docType', 'documents[$i]');
      if (!DocumentType.isValidStorageKey(docTypeStr)) {
        throw BackupValidationException(
          'Invalid documents[$i].docType: $docTypeStr.',
        );
      }
      documents.add(
        ItemDocumentRecord(
          id: id,
          itemId: itemId,
          title: _requireNonEmptyString(m, 'title', 'documents[$i]'),
          docType: DocumentType.fromStorage(docTypeStr),
          date: _requireDate(m, 'date', 'documents[$i]'),
          filePath: _optionalString(m, 'filePath', 'documents[$i]'),
          notes: _optionalString(m, 'notes', 'documents[$i]'),
          createdAt: _requireDate(m, 'createdAt', 'documents[$i]'),
        ),
      );
    }

    return HomeKeepBackup(
      schemaVersion: schemaVersion,
      exportedAt: exportedAt,
      preferences: prefs,
      rooms: rooms,
      items: items,
      tasks: tasks,
      serviceLogs: logs,
      documents: documents,
    );
  }

  static UserPreferences _parsePreferences(Object? raw) {
    if (raw == null) return const UserPreferences();
    if (raw is! Map<String, dynamic>) {
      throw const BackupValidationException('preferences must be an object.');
    }
    final themeStr = _optionalString(raw, 'themeMode', 'preferences');
    if (themeStr != null && !AppThemeChoice.isValidStorageKey(themeStr)) {
      throw BackupValidationException('Invalid themeMode: $themeStr.');
    }
    final currencyStr = _optionalString(raw, 'currency', 'preferences');
    if (currencyStr != null && !CurrencyChoice.isValidStorageKey(currencyStr)) {
      throw BackupValidationException('Invalid currency: $currencyStr.');
    }
    return UserPreferences(
      themeMode: AppThemeChoice.fromStorage(themeStr),
      currency: CurrencyChoice.fromStorage(currencyStr),
      notificationsEnabled:
          _optionalBool(raw, 'notificationsEnabled', 'preferences') ?? false,
      onboardingCompleted:
          _optionalBool(raw, 'onboardingCompleted', 'preferences') ?? false,
      digestEnabled:
          _optionalBool(raw, 'digestEnabled', 'preferences') ?? false,
      digestHour: (_optionalInt(raw, 'digestHour', 'preferences') ?? 8).clamp(
        0,
        23,
      ),
      quietStartHour: (_optionalInt(raw, 'quietStartHour', 'preferences') ?? 22)
          .clamp(0, 23),
      quietEndHour: (_optionalInt(raw, 'quietEndHour', 'preferences') ?? 7)
          .clamp(0, 23),
      reduceMotion: _optionalBool(raw, 'reduceMotion', 'preferences') ?? false,
      largeText: _optionalBool(raw, 'largeText', 'preferences') ?? false,
    );
  }

  static List<dynamic> _requireList(Map<String, dynamic> map, String key) {
    final val = map[key];
    if (val is! List<dynamic>) {
      throw BackupValidationException('Field "$key" must be a list.');
    }
    return val;
  }

  static Map<String, dynamic> _requireMap(Object? raw, String ctx) {
    if (raw is! Map<String, dynamic>) {
      throw BackupValidationException('$ctx must be an object.');
    }
    return raw;
  }

  static int _requirePositiveId(
    Map<String, dynamic> m,
    String key,
    String ctx,
  ) {
    final val = _requireInt(m, key, ctx);
    if (val < 1) {
      throw BackupValidationException('$ctx.$key must be a positive integer.');
    }
    return val;
  }

  static int _requireInt(Map<String, dynamic> m, String key, [String? ctx]) {
    final val = m[key];
    if (val is! int) {
      final path = ctx == null ? key : '$ctx.$key';
      throw BackupValidationException('Field "$path" must be an integer.');
    }
    return val;
  }

  static int? _optionalInt(Map<String, dynamic> m, String key, String ctx) {
    final val = m[key];
    if (val == null) return null;
    if (val is! int) {
      throw BackupValidationException('Field "$ctx.$key" must be an integer.');
    }
    return val;
  }

  static double? _optionalNonNegativeDouble(
    Map<String, dynamic> m,
    String key,
    String ctx,
  ) {
    final val = m[key];
    if (val == null) return null;
    if (val is! num) {
      throw BackupValidationException('Field "$ctx.$key" must be a number.');
    }
    final d = val.toDouble();
    if (!d.isFinite || d < 0) {
      throw BackupValidationException(
        'Field "$ctx.$key" must be a non-negative number.',
      );
    }
    return d;
  }

  static String _requireString(Map<String, dynamic> m, String key, String ctx) {
    final val = m[key];
    if (val is! String) {
      throw BackupValidationException('Field "$ctx.$key" must be a string.');
    }
    return val;
  }

  static String _requireNonEmptyString(
    Map<String, dynamic> m,
    String key,
    String ctx,
  ) {
    final val = _requireString(m, key, ctx).trim();
    if (val.isEmpty) {
      throw BackupValidationException('Field "$ctx.$key" cannot be empty.');
    }
    return val;
  }

  static String? _optionalString(
    Map<String, dynamic> m,
    String key,
    String ctx,
  ) {
    final val = m[key];
    if (val == null) return null;
    if (val is! String) {
      throw BackupValidationException('Field "$ctx.$key" must be a string.');
    }
    return val;
  }

  static bool? _optionalBool(Map<String, dynamic> m, String key, String ctx) {
    final val = m[key];
    if (val == null) return null;
    if (val is! bool) {
      throw BackupValidationException('Field "$ctx.$key" must be a boolean.');
    }
    return val;
  }

  static DateTime _requireDate(
    Map<String, dynamic> m,
    String key, [
    String? ctx,
  ]) {
    final path = ctx == null ? key : '$ctx.$key';
    final val = m[key];
    if (val is! String) {
      throw BackupValidationException(
        'Field "$path" must be an ISO date string.',
      );
    }
    final parsed = DateTime.tryParse(val);
    if (parsed == null) {
      throw BackupValidationException('Field "$path" is not a valid ISO date.');
    }
    return parsed;
  }

  static DateTime? _optionalDate(
    Map<String, dynamic> m,
    String key,
    String ctx,
  ) {
    final val = m[key];
    if (val == null) return null;
    if (val is! String) {
      throw BackupValidationException(
        'Field "$ctx.$key" must be an ISO date string.',
      );
    }
    final parsed = DateTime.tryParse(val);
    if (parsed == null) {
      throw BackupValidationException(
        'Field "$ctx.$key" is not a valid ISO date.',
      );
    }
    return parsed;
  }
}
