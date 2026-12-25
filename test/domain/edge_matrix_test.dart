import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/currency_formatter.dart';
import 'package:homekeep/domain/logic/date_utils.dart';
import 'package:homekeep/domain/logic/item_query.dart';
import 'package:homekeep/domain/logic/schedule_calculator.dart';
import 'package:homekeep/domain/logic/stats_calculator.dart';
import 'package:homekeep/domain/logic/validators.dart';
import 'package:homekeep/domain/logic/warranty_calculator.dart';
import 'package:homekeep/domain/models/app_preferences.dart';
import 'package:homekeep/domain/models/due_status.dart';
import 'package:homekeep/domain/models/home_records.dart';
import 'package:homekeep/domain/models/item_category.dart';
import 'package:homekeep/domain/models/service_type.dart';

void main() {
  final baseNow = DateTime(2026, 12, 26);

  group('Date matrix edge cases', () {
    for (final offset in [-400, -91, -30, -1, 0, 1, 7, 13, 14, 30, 59, 60, 180, 365]) {
      test('relativeDueLabel produces non-empty output for offset=$offset', () {
        final target = HomeDateUtils.addDays(baseNow, offset);
        final label = HomeDateUtils.relativeDueLabel(target, now: baseNow);
        expect(label, isNotEmpty);
        if (offset < 0) expect(label, contains('overdue'));
        if (offset == 0) expect(label, 'Due today');
        if (offset == 1) expect(label, 'Tomorrow');
      });
    }

    for (final offset in [-365, -30, -1, 0, 1, 29, 30, 31, 60, 90, 91, 365, 900]) {
      test('warrantyDaysLabel and classify stay aligned for offset=$offset', () {
        final expiry = HomeDateUtils.addDays(baseNow, offset);
        final status = WarrantyCalculator.classify(expiry, now: baseNow);
        final label = HomeDateUtils.warrantyDaysLabel(expiry, now: baseNow);
        expect(label, isNotEmpty);
        if (offset < 0) {
          expect(status, WarrantyStatus.expired);
          expect(label, contains('ago'));
        } else if (offset <= 30) {
          expect(status, WarrantyStatus.expiringSoon);
        } else if (offset <= 90) {
          expect(status, WarrantyStatus.expiringQuarter);
        } else {
          expect(status, WarrantyStatus.active);
        }
      });
    }
  });

  group('Validator boundary matrix', () {
    final roomLengths = <(int, bool)>[
      (0, false),
      (1, true),
      (30, true),
      (60, true),
      (61, false),
    ];
    for (final (len, ok) in roomLengths) {
      test('roomName length=$len valid=$ok', () {
        expect(HomeValidators.roomName('R' * len) == null, ok);
      });
    }

    final itemLengths = <(int, bool)>[
      (0, false),
      (1, true),
      (80, true),
      (81, false),
    ];
    for (final (len, ok) in itemLengths) {
      test('itemName length=$len valid=$ok', () {
        expect(HomeValidators.itemName('I' * len) == null, ok);
      });
    }

    final titleLengths = <(int, bool)>[
      (0, false),
      (1, true),
      (100, true),
      (101, false),
    ];
    for (final (len, ok) in titleLengths) {
      test('task/service/doc title length=$len valid=$ok', () {
        final s = 'T' * len;
        expect(HomeValidators.taskTitle(s) == null, ok);
        expect(HomeValidators.serviceTitle(s) == null, ok);
        expect(HomeValidators.documentTitle(s) == null, ok);
      });
    }
  });

  group('Currency formatting matrix', () {
    for (final currency in CurrencyChoice.values) {
      for (final value in [0.0, 0.5, 9.99, 100.0, 1234.56, 50000.0]) {
        test('${currency.code} formats $value with symbol ${currency.symbol}', () {
          final formatted = CurrencyFormatter.format(value, currency: currency);
          expect(formatted, startsWith(currency.symbol));
          final compact =
              CurrencyFormatter.formatCompact(value, currency: currency);
          expect(compact, startsWith(currency.symbol));
        });
      }
    }
  });

  group('Sorting tie-breaker and null-last matrix', () {
    final items = [
      HomeItemRecord(
        id: 1,
        name: 'Bravo',
        category: ItemCategory.appliance,
        warrantyExpiryDate: DateTime(2027, 6, 1),
        createdAt: DateTime(2026, 1, 1),
        updatedAt: baseNow,
      ),
      HomeItemRecord(
        id: 2,
        name: 'Alpha',
        category: ItemCategory.appliance,
        warrantyExpiryDate: null,
        createdAt: DateTime(2026, 1, 1),
        updatedAt: baseNow,
      ),
      HomeItemRecord(
        id: 3,
        name: 'Charlie',
        category: ItemCategory.hvac,
        warrantyExpiryDate: DateTime(2027, 6, 1),
        createdAt: DateTime(2026, 2, 1),
        updatedAt: baseNow,
      ),
    ];

    final summaries = items
        .map(
          (i) => ScheduleCalculator.summarizeItem(
            i,
            const [],
            const [],
            const [],
            const [],
            now: baseNow,
          ),
        )
        .toList();

    test('warrantyExpiry keeps nulls last and tie-breaks alphabetically', () {
      final sorted = ItemQueryEngine.apply(
        summaries,
        const ItemFilter(sort: ItemSort.warrantyExpiry),
      );
      expect(sorted.map((s) => s.item.name).toList(), ['Bravo', 'Charlie', 'Alpha']);
    });

    test('recentlyAdded tie-breaks by descending id', () {
      final sorted = ItemQueryEngine.apply(
        summaries,
        const ItemFilter(sort: ItemSort.recentlyAdded),
      );
      expect(sorted.map((s) => s.item.id).toList(), [3, 2, 1]);
    });

    test('nextDue with all nulls falls back to alphabetical name order', () {
      final sorted = ItemQueryEngine.apply(
        summaries,
        const ItemFilter(sort: ItemSort.nextDue),
      );
      expect(sorted.map((s) => s.item.name).toList(), ['Alpha', 'Bravo', 'Charlie']);
    });
  });

  group('Stats edge cases', () {
    test('empty logs produce zeroed summary', () {
      final summary = StatsCalculator.summarize(
        items: const [],
        logs: const [],
        now: baseNow,
      );
      expect(summary.totalCompleted, 0);
      expect(summary.totalSkipped, 0);
      expect(summary.completedThisMonth, 0);
      expect(summary.completedToday, 0);
      expect(summary.totalServiceSpend, 0);
      expect(summary.spendThisYear, 0);
      expect(summary.spendByCategory, isEmpty);
      expect(summary.spendByProvider, isEmpty);
    });

    test('zero-cost logs count completions without polluting spend charts', () {
      final log = ServiceLogRecord(
        id: 1,
        title: 'Filter rinsed',
        serviceType: ServiceType.maintenance,
        performedAt: baseNow,
        cost: 0,
      );
      final summary = StatsCalculator.summarize(
        items: const [],
        logs: [log],
        now: baseNow,
      );
      expect(summary.totalCompleted, 1);
      expect(summary.spendByCategory, isEmpty);
      expect(summary.spendByProvider, isEmpty);
    });
  });
}
