import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/seasonal_checklist.dart';

void main() {
  test('season for date uses meteorological boundaries', () {
    expect(Season.forDate(DateTime(2026, 3, 1)), Season.spring);
    expect(Season.forDate(DateTime(2026, 5, 31)), Season.spring);
    expect(Season.forDate(DateTime(2026, 6, 1)), Season.summer);
    expect(Season.forDate(DateTime(2026, 9, 1)), Season.autumn);
    expect(Season.forDate(DateTime(2026, 12, 1)), Season.winter);
    expect(Season.forDate(DateTime(2026, 2, 28)), Season.winter);
  });

  test('eight unique suggestions per season with sane intervals', () {
    final ids = <String>{};
    for (final season in Season.values) {
      final suggestions = SeasonalChecklist.suggestionsFor(season);
      expect(suggestions.length, 8, reason: season.label);
      for (final s in suggestions) {
        expect(s.season, season);
        expect(ids.add(s.id), isTrue, reason: 'duplicate ${s.id}');
        expect(s.intervalDays, inInclusiveRange(30, 365));
        expect(s.title, isNotEmpty);
        expect(s.detail, isNotEmpty);
      }
    }
    expect(ids.length, 32);
  });

  test('next season and season start', () {
    expect(SeasonalChecklist.nextSeason(Season.winter), Season.spring);
    expect(SeasonalChecklist.nextSeason(Season.spring), Season.summer);
    expect(
      SeasonalChecklist.seasonStart(Season.autumn, 2026),
      DateTime(2026, 9, 1),
    );
  });

  test('days until next season', () {
    expect(SeasonalChecklist.daysUntilNextSeason(DateTime(2026, 5, 30)), 2);
    expect(
      SeasonalChecklist.daysUntilNextSeason(DateTime(2026, 12, 30)),
      greaterThan(50),
    );
  });

  test('upcoming returns current season suggestions', () {
    final upcoming = SeasonalChecklist.upcoming(now: DateTime(2026, 7, 15));
    expect(upcoming.every((s) => s.season == Season.summer), isTrue);
  });
}
