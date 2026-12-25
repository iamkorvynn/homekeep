import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/safety_calculator.dart';
import 'package:homekeep/domain/models/safety_check.dart';

SafetyCheckRecord check({
  int id = 1,
  DateTime? lastCheckedAt,
  DateTime? expiresAt,
  int intervalDays = 30,
}) => SafetyCheckRecord(
  id: id,
  name: 'Device $id',
  safetyType: SafetyType.smoke,
  expiresAt: expiresAt,
  lastCheckedAt: lastCheckedAt,
  intervalDays: intervalDays,
  createdAt: DateTime(2026, 1, 1),
  updatedAt: DateTime(2026, 1, 1),
);

void main() {
  final now = DateTime(2026, 6, 15);

  test('status classification', () {
    expect(
      SafetyCalculator.statusOf(check(), now: now),
      SafetyStatus.neverChecked,
    );
    expect(
      SafetyCalculator.statusOf(
        check(lastCheckedAt: DateTime(2026, 6, 10)),
        now: now,
      ),
      SafetyStatus.ok,
    );
    expect(
      SafetyCalculator.statusOf(
        check(lastCheckedAt: DateTime(2026, 5, 20)),
        now: now,
      ),
      SafetyStatus.dueSoon,
    );
    expect(
      SafetyCalculator.statusOf(
        check(lastCheckedAt: DateTime(2026, 5, 1)),
        now: now,
      ),
      SafetyStatus.overdue,
    );
    expect(
      SafetyCalculator.statusOf(
        check(
          lastCheckedAt: DateTime(2026, 6, 14),
          expiresAt: DateTime(2026, 6, 1),
        ),
        now: now,
      ),
      SafetyStatus.expired,
      reason: 'expiry beats recent test',
    );
  });

  test('urgency ordering and compliance', () {
    final checks = [
      check(id: 1, lastCheckedAt: DateTime(2026, 6, 14)),
      check(id: 2, expiresAt: DateTime(2026, 1, 1)),
      check(id: 3),
      check(id: 4, lastCheckedAt: DateTime(2026, 4, 1)),
    ];
    final sorted = SafetyCalculator.sortedByUrgency(checks, now: now);
    expect(sorted.map((c) => c.id), [2, 3, 4, 1]);
    expect(SafetyCalculator.attentionCount(checks, now: now), 3);
    expect(SafetyCalculator.complianceRate(checks, now: now), 0.25);
    expect(SafetyCalculator.complianceRate(const [], now: now), isNull);
  });

  test('days until due and expiry', () {
    final device = check(
      lastCheckedAt: DateTime(2026, 6, 1),
      expiresAt: DateTime(2027, 6, 1),
    );
    expect(SafetyCalculator.daysUntilDue(device, now), 16);
    expect(SafetyCalculator.daysUntilExpiry(device, now), 351);
    expect(SafetyCalculator.daysUntilDue(check(), now), isNull);
  });

  test('default intervals per type', () {
    expect(SafetyType.smoke.defaultIntervalDays, 30);
    expect(SafetyType.extinguisher.defaultIntervalDays, 90);
    expect(SafetyType.firstAid.defaultIntervalDays, 180);
  });
}
