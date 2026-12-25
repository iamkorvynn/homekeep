import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/backup_serializer.dart';
import 'package:homekeep/domain/models/app_preferences.dart';
import 'package:homekeep/domain/models/document_type.dart';
import 'package:homekeep/domain/models/home_records.dart';
import 'package:homekeep/domain/models/item_category.dart';
import 'package:homekeep/domain/models/room_icon.dart';
import 'package:homekeep/domain/models/service_type.dart';

void main() {
  final ts = DateTime(2026, 12, 26, 9, 0);

  HomeKeepBackup validBackup() => HomeKeepBackup(
        exportedAt: ts,
        preferences: const UserPreferences(
          themeMode: AppThemeChoice.dark,
          currency: CurrencyChoice.eur,
          notificationsEnabled: true,
          onboardingCompleted: true,
        ),
        rooms: [
          RoomRecord(
            id: 1,
            name: 'Utility Room',
            iconKey: RoomIconKey.toolbox,
            notes: 'Main shutoff valve',
            createdAt: ts,
            updatedAt: ts,
          ),
        ],
        items: [
          HomeItemRecord(
            id: 10,
            name: 'Water Heater',
            roomId: 1,
            category: ItemCategory.plumbing,
            brand: 'Rheem',
            model: 'PRO-50',
            serialNumber: 'RH-9901',
            purchaseDate: DateTime(2023, 5, 10),
            purchasePrice: 1299.95,
            warrantyExpiryDate: DateTime(2029, 5, 10),
            photoPath: '/tmp/heater.jpg',
            notes: 'Gas 50gal',
            createdAt: ts,
            updatedAt: ts,
          ),
        ],
        tasks: [
          MaintenanceTaskRecord(
            id: 100,
            itemId: 10,
            title: 'Flush tank',
            intervalDays: 365,
            startDate: DateTime(2026, 5, 10),
            nextDueAt: DateTime(2027, 5, 10),
            notes: 'Use garden hose',
          ),
        ],
        serviceLogs: [
          ServiceLogRecord(
            id: 200,
            itemId: 10,
            taskId: 100,
            roomId: 1,
            title: 'Flush tank',
            serviceType: ServiceType.maintenance,
            performedAt: DateTime(2026, 5, 10),
            cost: 0,
            provider: 'Self',
            previousDueAt: DateTime(2026, 5, 10),
          ),
        ],
        documents: [
          ItemDocumentRecord(
            id: 300,
            itemId: 10,
            title: 'Receipt',
            docType: DocumentType.receipt,
            date: DateTime(2023, 5, 10),
            filePath: '/tmp/receipt.jpg',
            notes: 'Purchased locally',
            createdAt: ts,
          ),
        ],
      );

  Map<String, dynamic> validMap() =>
      jsonDecode(BackupSerializer.encode(validBackup())) as Map<String, dynamic>;

  test('round-trips full backup accurately', () {
    final encoded = BackupSerializer.encode(validBackup());
    final decoded = BackupSerializer.decodeAndValidate(encoded);

    expect(decoded.schemaVersion, BackupSerializer.currentSchemaVersion);
    expect(decoded.preferences.themeMode, AppThemeChoice.dark);
    expect(decoded.preferences.currency, CurrencyChoice.eur);
    expect(decoded.preferences.notificationsEnabled, isTrue);
    expect(decoded.preferences.onboardingCompleted, isTrue);
    expect(decoded.rooms.single.iconKey, RoomIconKey.toolbox);
    expect(decoded.items.single.purchasePrice, 1299.95);
    expect(decoded.tasks.single.intervalDays, 365);
    expect(decoded.serviceLogs.single.provider, 'Self');
    expect(decoded.documents.single.docType, DocumentType.receipt);
  });

  test('round-trips empty backup', () {
    final empty = HomeKeepBackup(
      exportedAt: ts,
      preferences: const UserPreferences(),
      rooms: const [],
      items: const [],
      tasks: const [],
      serviceLogs: const [],
      documents: const [],
    );
    final decoded =
        BackupSerializer.decodeAndValidate(BackupSerializer.encode(empty));
    expect(decoded.rooms, isEmpty);
    expect(decoded.items, isEmpty);
    expect(decoded.tasks, isEmpty);
    expect(decoded.serviceLogs, isEmpty);
    expect(decoded.documents, isEmpty);
  });

  final invalidPayloads = <String, String>{
    'empty string': '   ',
    'invalid json': '{broken',
    'list root': '[]',
  };
  invalidPayloads.forEach((name, payload) {
    test('rejects $name', () {
      expect(
        () => BackupSerializer.decodeAndValidate(payload),
        throwsA(isA<BackupValidationException>()),
      );
    });
  });

  final mutations = <String, void Function(Map<String, dynamic>)>{
    'wrong app identifier': (m) => m['app'] = 'otherapp',
    'wrong schema version': (m) => m['schemaVersion'] = 99,
    'non-int schema version': (m) => m['schemaVersion'] = '1',
    'invalid exportedAt': (m) => m['exportedAt'] = 'not-a-date',
    'preferences not map': (m) => m['preferences'] = 'bad',
    'invalid themeMode': (m) =>
        (m['preferences'] as Map<String, dynamic>)['themeMode'] = 'sepia',
    'invalid currency': (m) =>
        (m['preferences'] as Map<String, dynamic>)['currency'] = 'ZZZ',
    'missing rooms list': (m) => m['rooms'] = {},
    'duplicate room id': (m) {
      final list = m['rooms'] as List<dynamic>;
      list.add(Map<String, dynamic>.from(list.first as Map));
    },
    'non-positive room id': (m) =>
        ((m['rooms'] as List).first as Map)['id'] = 0,
    'blank room name': (m) =>
        ((m['rooms'] as List).first as Map)['name'] = '   ',
    'invalid room iconKey': (m) =>
        ((m['rooms'] as List).first as Map)['iconKey'] = 'laser',
    'duplicate item id': (m) {
      final list = m['items'] as List<dynamic>;
      list.add(Map<String, dynamic>.from(list.first as Map));
    },
    'item dangling roomId': (m) =>
        ((m['items'] as List).first as Map)['roomId'] = 999,
    'invalid item category': (m) =>
        ((m['items'] as List).first as Map)['category'] = 'vehicle',
    'negative purchasePrice': (m) =>
        ((m['items'] as List).first as Map)['purchasePrice'] = -10,
    'string purchasePrice': (m) =>
        ((m['items'] as List).first as Map)['purchasePrice'] = '100',
    'duplicate task id': (m) {
      final list = m['tasks'] as List<dynamic>;
      list.add(Map<String, dynamic>.from(list.first as Map));
    },
    'task dangling itemId': (m) =>
        ((m['tasks'] as List).first as Map)['itemId'] = 888,
    'task dangling roomId': (m) =>
        ((m['tasks'] as List).first as Map)['roomId'] = 777,
    'task zero intervalDays': (m) =>
        ((m['tasks'] as List).first as Map)['intervalDays'] = 0,
    'duplicate serviceLog id': (m) {
      final list = m['serviceLogs'] as List<dynamic>;
      list.add(Map<String, dynamic>.from(list.first as Map));
    },
    'serviceLog dangling itemId': (m) =>
        ((m['serviceLogs'] as List).first as Map)['itemId'] = 888,
    'serviceLog dangling taskId': (m) =>
        ((m['serviceLogs'] as List).first as Map)['taskId'] = 888,
    'serviceLog dangling roomId': (m) =>
        ((m['serviceLogs'] as List).first as Map)['roomId'] = 888,
    'serviceLog invalid type': (m) =>
        ((m['serviceLogs'] as List).first as Map)['serviceType'] = 'magic',
    'serviceLog negative cost': (m) =>
        ((m['serviceLogs'] as List).first as Map)['cost'] = -5,
    'duplicate document id': (m) {
      final list = m['documents'] as List<dynamic>;
      list.add(Map<String, dynamic>.from(list.first as Map));
    },
    'document dangling itemId': (m) =>
        ((m['documents'] as List).first as Map)['itemId'] = 888,
    'document invalid docType': (m) =>
        ((m['documents'] as List).first as Map)['docType'] = 'blueprint',
    'document bad date': (m) =>
        ((m['documents'] as List).first as Map)['date'] = 12345,
    'item bad isArchived type': (m) =>
        ((m['items'] as List).first as Map)['isArchived'] = 'yes',
  };

  mutations.forEach((label, mutate) {
    test('strictly rejects $label', () {
      final map = validMap();
      mutate(map);
      expect(
        () => BackupSerializer.decodeAndValidate(jsonEncode(map)),
        throwsA(isA<BackupValidationException>()),
      );
    });
  });
}
