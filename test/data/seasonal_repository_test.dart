import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/data/homekeep_database.dart';
import 'package:homekeep/data/homekeep_repository.dart';
import 'package:homekeep/data/seasonal_repository.dart';
import 'package:homekeep/domain/logic/seasonal_checklist.dart';

void main() {
  late HomeKeepDatabase db;
  late HomeKeepRepository repo;

  setUp(() {
    db = HomeKeepDatabase.inMemory();
    repo = HomeKeepRepository(db, clock: () => DateTime(2026, 4, 1));
  });
  tearDown(() async => db.close());

  test('nothing is seeded before confirmation', () async {
    expect(await repo.watchTasks().first, isEmpty);
    expect(await repo.watchSeasonalPlans().first, isEmpty);
  });

  test('confirming creates only selected tasks plus plan record', () async {
    final suggestions = SeasonalChecklist.suggestionsFor(Season.spring);
    final created = await repo.confirmSeasonalSuggestions(
      season: Season.spring,
      selected: suggestions.take(3).toList(),
    );
    expect(created, 3);
    final tasks = await repo.watchTasks().first;
    expect(tasks.length, 3);
    expect(
      tasks.map((t) => t.title).toSet(),
      suggestions.take(3).map((s) => s.title).toSet(),
    );
    final plans = await repo.watchSeasonalPlans().first;
    expect(plans.single.confirmedCount, 3);
    expect(plans.single.season, Season.spring);
    expect(plans.single.year, 2026);
  });

  test('empty selection creates nothing', () async {
    final created = await repo.confirmSeasonalSuggestions(
      season: Season.winter,
      selected: const [],
    );
    expect(created, 0);
    expect(await repo.watchTasks().first, isEmpty);
    expect(await repo.watchSeasonalPlans().first, isEmpty);
  });
}
