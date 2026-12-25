import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/currency_formatter.dart';
import 'package:homekeep/domain/models/app_preferences.dart';
import 'package:homekeep/domain/models/document_type.dart';
import 'package:homekeep/domain/models/due_status.dart';
import 'package:homekeep/domain/models/home_records.dart';
import 'package:homekeep/domain/models/item_category.dart';
import 'package:homekeep/domain/models/room_icon.dart';
import 'package:homekeep/domain/models/service_type.dart';

void main() {
  group('ItemCategory enum', () {
    for (final cat in ItemCategory.values) {
      test('round-trips ${cat.storageKey}', () {
        expect(ItemCategory.fromStorage(cat.storageKey), cat);
        expect(ItemCategory.isValidStorageKey(cat.storageKey), isTrue);
        expect(cat.label, isNotEmpty);
        expect(cat.shortLabel, isNotEmpty);
      });
    }

    test('falls back to other and rejects unknown keys', () {
      expect(ItemCategory.fromStorage('unknown'), ItemCategory.other);
      expect(ItemCategory.fromStorage(null), ItemCategory.other);
      expect(ItemCategory.isValidStorageKey('unknown'), isFalse);
      expect(ItemCategory.isValidStorageKey(null), isFalse);
    });
  });

  group('RoomIconKey enum', () {
    for (final key in RoomIconKey.values) {
      test('round-trips ${key.storageKey}', () {
        expect(RoomIconKey.fromStorage(key.storageKey), key);
        expect(RoomIconKey.isValidStorageKey(key.storageKey), isTrue);
        expect(key.label, isNotEmpty);
      });
    }

    test('falls back to house and rejects invalid keys', () {
      expect(RoomIconKey.fromStorage('missing'), RoomIconKey.house);
      expect(RoomIconKey.fromStorage(null), RoomIconKey.house);
      expect(RoomIconKey.isValidStorageKey('missing'), isFalse);
      expect(RoomIconKey.isValidStorageKey(null), isFalse);
    });
  });

  group('ServiceType enum', () {
    for (final type in ServiceType.values) {
      test('round-trips ${type.storageKey}', () {
        expect(ServiceType.fromStorage(type.storageKey), type);
        expect(ServiceType.isValidStorageKey(type.storageKey), isTrue);
        expect(type.label, isNotEmpty);
      });
    }

    test('falls back to other and rejects invalid keys', () {
      expect(ServiceType.fromStorage('bogus'), ServiceType.other);
      expect(ServiceType.isValidStorageKey('bogus'), isFalse);
      expect(ServiceType.isValidStorageKey(null), isFalse);
    });
  });

  group('DocumentType enum', () {
    for (final type in DocumentType.values) {
      test('round-trips ${type.storageKey}', () {
        expect(DocumentType.fromStorage(type.storageKey), type);
        expect(DocumentType.isValidStorageKey(type.storageKey), isTrue);
        expect(type.label, isNotEmpty);
      });
    }

    test('falls back to other and rejects invalid keys', () {
      expect(DocumentType.fromStorage('pdf_v9'), DocumentType.other);
      expect(DocumentType.isValidStorageKey('pdf_v9'), isFalse);
      expect(DocumentType.isValidStorageKey(null), isFalse);
    });
  });

  group('DueStatus & WarrantyStatus', () {
    test('DueStatus actionability flags', () {
      expect(DueStatus.overdue.isActionable, isTrue);
      expect(DueStatus.dueToday.isActionable, isTrue);
      expect(DueStatus.upcoming.isActionable, isFalse);
    });

    test('WarrantyStatus alert flags', () {
      expect(WarrantyStatus.expired.isAlert, isTrue);
      expect(WarrantyStatus.expiringSoon.isAlert, isTrue);
      expect(WarrantyStatus.expiringQuarter.isAlert, isFalse);
      expect(WarrantyStatus.active.isAlert, isFalse);
      expect(WarrantyStatus.none.isAlert, isFalse);
    });
  });

  group('AppThemeChoice & CurrencyChoice & UserPreferences', () {
    for (final mode in AppThemeChoice.values) {
      test('theme round-trips ${mode.storageKey}', () {
        expect(AppThemeChoice.fromStorage(mode.storageKey), mode);
        expect(AppThemeChoice.isValidStorageKey(mode.storageKey), isTrue);
      });
    }

    for (final currency in CurrencyChoice.values) {
      test('currency round-trips ${currency.code}', () {
        expect(CurrencyChoice.fromStorage(currency.code), currency);
        expect(CurrencyChoice.isValidStorageKey(currency.code), isTrue);
        expect(currency.symbol, isNotEmpty);
      });
    }

    test('invalid preference keys fall back cleanly', () {
      expect(AppThemeChoice.fromStorage('neon'), AppThemeChoice.system);
      expect(AppThemeChoice.isValidStorageKey('neon'), isFalse);
      expect(CurrencyChoice.fromStorage('XYZ'), CurrencyChoice.usd);
      expect(CurrencyChoice.isValidStorageKey('XYZ'), isFalse);
    });

    test('UserPreferences copyWith and equality', () {
      const base = UserPreferences();
      final changed = base.copyWith(
        themeMode: AppThemeChoice.dark,
        currency: CurrencyChoice.eur,
        notificationsEnabled: true,
        onboardingCompleted: true,
      );
      expect(base == changed, isFalse);
      expect(
        changed,
        const UserPreferences(
          themeMode: AppThemeChoice.dark,
          currency: CurrencyChoice.eur,
          notificationsEnabled: true,
          onboardingCompleted: true,
        ),
      );
      expect(changed.hashCode, isA<int>());
      expect(changed.copyWith(), changed);
    });
  });

  group('Domain record helpers', () {
    final ts = DateTime(2026, 12, 26);

    test('brandModelLabel handles both, single, blank, and null values', () {
      HomeItemRecord make(String? b, String? m) => HomeItemRecord(
            id: 1,
            name: 'Unit',
            category: ItemCategory.hvac,
            brand: b,
            model: m,
            createdAt: ts,
            updatedAt: ts,
          );
      expect(make('Carrier', '58SC0A').brandModelLabel, 'Carrier · 58SC0A');
      expect(make('Carrier', null).brandModelLabel, 'Carrier');
      expect(make('   ', 'M-100').brandModelLabel, 'M-100');
      expect(make('', '  ').brandModelLabel, isNull);
      expect(make(null, null).brandModelLabel, isNull);
    });

    test('MaintenanceTaskRecord effectiveDueAt and scope flags', () {
      final base = MaintenanceTaskRecord(
        id: 1,
        title: 'Filter',
        intervalDays: 90,
        startDate: ts,
        nextDueAt: DateTime(2026, 12, 20),
        snoozedUntil: DateTime(2026, 12, 28),
      );
      expect(base.effectiveDueAt, DateTime(2026, 12, 28));
      expect(base.isHomeLevel, isTrue);
      expect(base.isRoomLevel, isFalse);

      final earlierSnooze = MaintenanceTaskRecord(
        id: 2,
        roomId: 3,
        title: 'Vacuum vents',
        intervalDays: 30,
        startDate: ts,
        nextDueAt: DateTime(2026, 12, 30),
        snoozedUntil: DateTime(2026, 12, 25),
      );
      expect(earlierSnooze.effectiveDueAt, DateTime(2026, 12, 30));
      expect(earlierSnooze.isHomeLevel, isFalse);
      expect(earlierSnooze.isRoomLevel, isTrue);
    });

    test('ServiceLogRecord canUndoTaskState', () {
      final undoable = ServiceLogRecord(
        id: 1,
        taskId: 4,
        title: 'Done',
        serviceType: ServiceType.maintenance,
        performedAt: ts,
        previousDueAt: ts,
      );
      final manual = ServiceLogRecord(
        id: 2,
        title: 'Repair',
        serviceType: ServiceType.repair,
        performedAt: ts,
      );
      expect(undoable.canUndoTaskState, isTrue);
      expect(manual.canUndoTaskState, isFalse);
    });

    test('ScheduledTaskView contextLabel combinations', () {
      final room = RoomRecord(
        id: 1,
        name: 'Kitchen',
        createdAt: ts,
        updatedAt: ts,
      );
      final item = HomeItemRecord(
        id: 2,
        name: 'Dishwasher',
        roomId: 1,
        category: ItemCategory.appliance,
        createdAt: ts,
        updatedAt: ts,
      );
      final task = MaintenanceTaskRecord(
        id: 3,
        title: 'Clean trap',
        intervalDays: 30,
        startDate: ts,
        nextDueAt: ts,
      );

      expect(
        ScheduledTaskView(
          task: task,
          item: item,
          room: room,
          effectiveDueDate: ts,
          status: DueStatus.dueToday,
          daysFromToday: 0,
        ).contextLabel,
        'Dishwasher · Kitchen',
      );
      expect(
        ScheduledTaskView(
          task: task,
          item: item,
          effectiveDueDate: ts,
          status: DueStatus.dueToday,
          daysFromToday: 0,
        ).contextLabel,
        'Dishwasher',
      );
      expect(
        ScheduledTaskView(
          task: task,
          room: room,
          effectiveDueDate: ts,
          status: DueStatus.dueToday,
          daysFromToday: 0,
        ).contextLabel,
        'Kitchen',
      );
      expect(
        ScheduledTaskView(
          task: task,
          effectiveDueDate: ts,
          status: DueStatus.dueToday,
          daysFromToday: 0,
        ).contextLabel,
        'Whole home',
      );
    });

    test('RoomWithSummary totalItemCount sums active and archived', () {
      final summary = RoomWithSummary(
        room: RoomRecord(id: 1, name: 'Garage', createdAt: ts, updatedAt: ts),
        activeItemCount: 3,
        archivedItemCount: 2,
        overdueTaskCount: 1,
        dueTodayTaskCount: 0,
        nextDueAt: ts,
      );
      expect(summary.totalItemCount, 5);
    });
  });

  group('CurrencyFormatter', () {
    final formatCases = <(double, CurrencyChoice, bool, String)>[
      (0, CurrencyChoice.usd, false, r'$0'),
      (0, CurrencyChoice.usd, true, r'$0.00'),
      (45.5, CurrencyChoice.usd, false, r'$45.50'),
      (1234, CurrencyChoice.usd, false, r'$1,234'),
      (1234567.89, CurrencyChoice.usd, false, r'$1,234,567.89'),
      (-99.25, CurrencyChoice.eur, false, '-€99.25'),
      (2500, CurrencyChoice.gbp, true, '£2,500.00'),
      (1999.9, CurrencyChoice.cad, false, r'CA$1,999.90'),
      (750, CurrencyChoice.aud, false, r'A$750'),
      (12500, CurrencyChoice.jpy, true, '¥12,500'),
      (12500.7, CurrencyChoice.jpy, false, '¥12,501'),
      (9999.5, CurrencyChoice.inr, false, '₹9,999.50'),
    ];

    for (final (amount, currency, showZero, expected) in formatCases) {
      test('formats $amount in ${currency.code} (zeros=$showZero)', () {
        expect(
          CurrencyFormatter.format(
            amount,
            currency: currency,
            showZeroDecimals: showZero,
          ),
          expected,
        );
      });
    }

    final compactCases = <(double, CurrencyChoice, String)>[
      (0, CurrencyChoice.usd, r'$0'),
      (840, CurrencyChoice.usd, r'$840'),
      (1000, CurrencyChoice.usd, r'$1k'),
      (1450, CurrencyChoice.eur, '€1.4k'),
      (12400, CurrencyChoice.gbp, '£12k'),
      (2500000, CurrencyChoice.usd, r'$2.5M'),
      (-3200, CurrencyChoice.usd, r'-$3.2k'),
    ];

    for (final (amount, currency, expected) in compactCases) {
      test('compact formats $amount in ${currency.code}', () {
        expect(
          CurrencyFormatter.formatCompact(amount, currency: currency),
          expected,
        );
      });
    }
  });
}
