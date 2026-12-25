import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/date_utils.dart';
import 'package:homekeep/domain/logic/validators.dart';

void main() {
  final now = DateTime(2026, 12, 26, 14, 30);

  group('HomeDateUtils', () {
    test('dateOnly strips time component', () {
      expect(HomeDateUtils.dateOnly(now), DateTime(2026, 12, 26));
    });

    test('addDays crosses month, year, and leap day cleanly', () {
      expect(
        HomeDateUtils.addDays(DateTime(2024, 2, 28), 1),
        DateTime(2024, 2, 29),
      );
      expect(
        HomeDateUtils.addDays(DateTime(2024, 2, 28), 2),
        DateTime(2024, 3, 1),
      );
      expect(
        HomeDateUtils.addDays(DateTime(2026, 12, 30), 5),
        DateTime(2027, 1, 4),
      );
      expect(
        HomeDateUtils.addDays(DateTime(2026, 1, 2), -3),
        DateTime(2025, 12, 30),
      );
    });

    test('isSameDay ignores hours and minutes', () {
      expect(
        HomeDateUtils.isSameDay(
          DateTime(2026, 12, 26, 0, 1),
          DateTime(2026, 12, 26, 23, 59),
        ),
        isTrue,
      );
      expect(
        HomeDateUtils.isSameDay(
          DateTime(2026, 12, 26),
          DateTime(2026, 12, 27),
        ),
        isFalse,
      );
    });

    test('daysBetween uses calendar days across DST transitions', () {
      expect(
        HomeDateUtils.daysBetween(
          DateTime(2026, 3, 7),
          DateTime(2026, 3, 9),
        ),
        2,
      );
      expect(
        HomeDateUtils.daysBetween(
          DateTime(2026, 12, 26),
          DateTime(2026, 12, 20),
        ),
        -6,
      );
    });

    test('monthStart returns first day of month', () {
      expect(
        HomeDateUtils.monthStart(DateTime(2026, 7, 19, 8, 15)),
        DateTime(2026, 7, 1),
      );
    });

    test('formatShort and formatIsoDate', () {
      expect(HomeDateUtils.formatShort(DateTime(2026, 1, 5)), '5 Jan');
      expect(
        HomeDateUtils.formatShort(DateTime(2026, 12, 26), includeYear: true),
        '26 Dec 2026',
      );
      expect(HomeDateUtils.formatIsoDate(DateTime(2026, 1, 5)), '2026-01-05');
    });

    test('ageLabel covers null, future, days, months, years', () {
      expect(HomeDateUtils.ageLabel(null, now: now), '—');
      expect(HomeDateUtils.ageLabel(DateTime(2027, 1, 1), now: now), 'New');
      expect(HomeDateUtils.ageLabel(DateTime(2026, 12, 20), now: now), '6d');
      expect(HomeDateUtils.ageLabel(DateTime(2026, 9, 26), now: now), '3mo');
      expect(HomeDateUtils.ageLabel(DateTime(2024, 12, 26), now: now), '2y');
      expect(HomeDateUtils.ageLabel(DateTime(2024, 9, 20), now: now), '2y 3m');
    });

    test('relativeDueLabel covers overdue, today, tomorrow, days, weeks, date', () {
      expect(
        HomeDateUtils.relativeDueLabel(DateTime(2026, 12, 23), now: now),
        '3d overdue',
      );
      expect(
        HomeDateUtils.relativeDueLabel(DateTime(2026, 12, 25), now: now),
        '1d overdue',
      );
      expect(
        HomeDateUtils.relativeDueLabel(DateTime(2026, 12, 26), now: now),
        'Due today',
      );
      expect(
        HomeDateUtils.relativeDueLabel(DateTime(2026, 12, 27), now: now),
        'Tomorrow',
      );
      expect(
        HomeDateUtils.relativeDueLabel(DateTime(2027, 1, 2), now: now),
        'In 7d',
      );
      expect(
        HomeDateUtils.relativeDueLabel(DateTime(2027, 1, 23), now: now),
        'In 4w',
      );
      expect(
        HomeDateUtils.relativeDueLabel(DateTime(2027, 6, 1), now: now),
        '1 Jun 2027',
      );
    });

    test('warrantyDaysLabel covers all ranges', () {
      expect(HomeDateUtils.warrantyDaysLabel(null, now: now), 'None');
      expect(
        HomeDateUtils.warrantyDaysLabel(DateTime(2026, 12, 16), now: now),
        '10d ago',
      );
      expect(
        HomeDateUtils.warrantyDaysLabel(DateTime(2026, 12, 26), now: now),
        'Today',
      );
      expect(
        HomeDateUtils.warrantyDaysLabel(DateTime(2026, 12, 27), now: now),
        '1 day',
      );
      expect(
        HomeDateUtils.warrantyDaysLabel(DateTime(2027, 1, 25), now: now),
        '30 days',
      );
      expect(
        HomeDateUtils.warrantyDaysLabel(DateTime(2027, 6, 26), now: now),
        '6mo',
      );
      expect(
        HomeDateUtils.warrantyDaysLabel(DateTime(2029, 12, 26), now: now),
        '3y',
      );
    });

    final intervals = <(int, String)>[
      (1, 'Daily'),
      (7, 'Weekly'),
      (14, 'Every 2 weeks'),
      (21, 'Every 3 wks'),
      (30, 'Monthly'),
      (60, 'Every 2 months'),
      (90, 'Quarterly'),
      (120, 'Every 4 mos'),
      (180, 'Every 6 months'),
      (365, 'Yearly'),
      (730, 'Every 2 yrs'),
      (45, 'Every 45 days'),
    ];
    for (final (days, expected) in intervals) {
      test('intervalLabel($days) == $expected', () {
        expect(HomeDateUtils.intervalLabel(days), expected);
      });
    }

    test('greeting reflects time of day', () {
      expect(HomeDateUtils.greeting(DateTime(2026, 12, 26, 8)), 'Good morning');
      expect(
        HomeDateUtils.greeting(DateTime(2026, 12, 26, 13)),
        'Good afternoon',
      );
      expect(HomeDateUtils.greeting(DateTime(2026, 12, 26, 20)), 'Good evening');
    });
  });

  group('HomeValidators', () {
    test('roomName enforces non-empty and max length', () {
      expect(HomeValidators.roomName(null), isNotNull);
      expect(HomeValidators.roomName('   '), isNotNull);
      expect(HomeValidators.roomName('a' * 61), isNotNull);
      expect(HomeValidators.roomName('Basement'), isNull);
    });

    test('itemName enforces non-empty and max length', () {
      expect(HomeValidators.itemName(''), isNotNull);
      expect(HomeValidators.itemName('a' * 81), isNotNull);
      expect(HomeValidators.itemName('Heat pump'), isNull);
    });

    test('taskTitle, serviceTitle, documentTitle enforce non-empty & max', () {
      expect(HomeValidators.taskTitle(' '), isNotNull);
      expect(HomeValidators.taskTitle('a' * 101), isNotNull);
      expect(HomeValidators.taskTitle('Swap filter'), isNull);

      expect(HomeValidators.serviceTitle(''), isNotNull);
      expect(HomeValidators.serviceTitle('a' * 101), isNotNull);
      expect(HomeValidators.serviceTitle('Coil cleaning'), isNull);

      expect(HomeValidators.documentTitle(''), isNotNull);
      expect(HomeValidators.documentTitle('a' * 101), isNotNull);
      expect(HomeValidators.documentTitle('Warranty card'), isNull);
    });

    test('optionalShortField and optionalNotes enforce max lengths', () {
      expect(HomeValidators.optionalShortField(null, 'brand'), isNull);
      expect(HomeValidators.optionalShortField('x' * 81, 'brand'), isNotNull);
      expect(HomeValidators.optionalNotes('x' * 1001), isNotNull);
      expect(HomeValidators.optionalNotes('Clean annually'), isNull);
    });

    final intervalCases = <(String?, bool)>[
      (null, false),
      ('', false),
      ('abc', false),
      ('12.5', false),
      ('0', false),
      ('-5', false),
      ('3651', false),
      ('1', true),
      ('90', true),
      ('3650', true),
    ];
    for (final (raw, valid) in intervalCases) {
      test('intervalDays("$raw") valid=$valid', () {
        expect(HomeValidators.intervalDays(raw) == null, valid);
      });
    }

    final costCases = <(String?, bool)>[
      (null, true),
      ('', true),
      ('0', true),
      ('125.50', true),
      (r'$1,250.00', true),
      ('€99', true),
      ('CA\$45.20', true),
      ('A\$10', true),
      ('-1', false),
      ('abc', false),
      ('99999999', false),
    ];
    for (final (raw, valid) in costCases) {
      test('optionalCost("$raw") valid=$valid', () {
        expect(HomeValidators.optionalCost(raw, label: 'price') == null, valid);
      });
    }

    test('parseCost strips symbols and commas', () {
      expect(HomeValidators.parseCost(r'$1,234.56'), 1234.56);
      expect(HomeValidators.parseCost('£450'), 450.0);
      expect(HomeValidators.parseCost('¥5,000'), 5000.0);
      expect(HomeValidators.parseCost('₹820.5'), 820.5);
      expect(HomeValidators.parseCost('   '), isNull);
      expect(HomeValidators.parseCost('not-a-number'), isNull);
    });

    test('warrantyRange rejects expiry before purchase date', () {
      final p = DateTime(2025, 6, 1);
      expect(HomeValidators.warrantyRange(null, p), isNull);
      expect(HomeValidators.warrantyRange(p, null), isNull);
      expect(HomeValidators.warrantyRange(p, DateTime(2025, 5, 31)), isNotNull);
      expect(HomeValidators.warrantyRange(p, DateTime(2025, 6, 1)), isNull);
      expect(HomeValidators.warrantyRange(p, DateTime(2027, 6, 1)), isNull);
    });

    test('notFutureDate rejects dates after now', () {
      expect(
        HomeValidators.notFutureDate(null, now: now, label: 'Purchase date'),
        isNull,
      );
      expect(
        HomeValidators.notFutureDate(
          DateTime(2026, 12, 27),
          now: now,
          label: 'Purchase date',
        ),
        isNotNull,
      );
      expect(
        HomeValidators.notFutureDate(
          DateTime(2026, 12, 26),
          now: now,
          label: 'Purchase date',
        ),
        isNull,
      );
    });
  });
}
