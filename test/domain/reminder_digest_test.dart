import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/reminder_digest.dart';
import 'package:homekeep/domain/models/app_preferences.dart';

void main() {
  const prefs = UserPreferences(
    digestEnabled: true,
    digestHour: 8,
    quietStartHour: 22,
    quietEndHour: 7,
  );

  test('quiet hours wrap past midnight', () {
    expect(
      ReminderScheduler.isQuietAt(DateTime(2026, 6, 15, 23), prefs),
      isTrue,
    );
    expect(
      ReminderScheduler.isQuietAt(DateTime(2026, 6, 15, 3), prefs),
      isTrue,
    );
    expect(
      ReminderScheduler.isQuietAt(DateTime(2026, 6, 15, 7), prefs),
      isFalse,
    );
    expect(
      ReminderScheduler.isQuietAt(DateTime(2026, 6, 15, 12), prefs),
      isFalse,
    );
    expect(
      ReminderScheduler.isQuietAt(DateTime(2026, 6, 15, 22), prefs),
      isTrue,
    );
  });

  test('equal quiet bounds disable quiet hours', () {
    const open = UserPreferences(quietStartHour: 8, quietEndHour: 8);
    expect(
      ReminderScheduler.isQuietAt(DateTime(2026, 6, 15, 8), open),
      isFalse,
    );
  });

  test('next delivery rolls to tomorrow and out of quiet', () {
    expect(
      ReminderScheduler.nextDelivery(DateTime(2026, 6, 15, 6), prefs),
      DateTime(2026, 6, 15, 8),
    );
    expect(
      ReminderScheduler.nextDelivery(DateTime(2026, 6, 15, 9), prefs),
      DateTime(2026, 6, 16, 8),
    );
    const earlyDigest = UserPreferences(
      digestHour: 6,
      quietStartHour: 22,
      quietEndHour: 7,
    );
    expect(
      ReminderScheduler.nextDelivery(DateTime(2026, 6, 15, 5), earlyDigest),
      DateTime(2026, 6, 15, 7),
      reason: '6 AM digest is inside quiet hours, pushed to 7 AM',
    );
  });

  test('hour formatting', () {
    expect(ReminderScheduler.formatHour(0), '12 AM');
    expect(ReminderScheduler.formatHour(8), '8 AM');
    expect(ReminderScheduler.formatHour(12), '12 PM');
    expect(ReminderScheduler.formatHour(22), '10 PM');
  });

  test('digest sorts by urgency and groups', () {
    final digest = DigestBuilder.build(
      now: DateTime(2026, 6, 15, 9),
      prefs: prefs,
      overdueTasks: ['Clean gutters'],
      dueTodayTasks: ['Water plants'],
      warrantiesExpiringSoon: ['Washer'],
      safetyAttention: ['Hall smoke alarm'],
      documentsAttention: const [],
      staleClaims: const [],
      lowStock: ['HVAC filter'],
      overBudget: const [],
    );
    expect(digest.totalCount, 5);
    expect(digest.entries.first.category, 'Safety');
    expect(digest.entries[1].title, 'Clean gutters');
    expect(digest.grouped['Tasks']!.length, 2);
    expect(digest.suppressedByQuietHours, isFalse);
    expect(digest.toPlainText(), contains('Hall smoke alarm'));
  });

  test('empty digest text', () {
    final digest = DigestBuilder.build(
      now: DateTime(2026, 6, 15, 23),
      prefs: prefs,
      overdueTasks: const [],
      dueTodayTasks: const [],
      warrantiesExpiringSoon: const [],
      safetyAttention: const [],
      documentsAttention: const [],
      staleClaims: const [],
      lowStock: const [],
      overBudget: const [],
    );
    expect(digest.isEmpty, isTrue);
    expect(digest.suppressedByQuietHours, isTrue);
    expect(digest.toPlainText(), contains('nothing needs attention'));
  });
}
