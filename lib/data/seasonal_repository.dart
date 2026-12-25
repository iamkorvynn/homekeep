import 'package:drift/drift.dart';

import '../domain/logic/seasonal_checklist.dart';
import '../domain/models/seasonal_plan.dart';
import 'homekeep_database.dart';
import 'homekeep_repository.dart';

/// Seasonal plan persistence and user-confirmed task creation.
///
/// Suggestions are never seeded: tasks are created only for the exact
/// suggestions the user selected and confirmed in the UI.
extension SeasonalRepository on HomeKeepRepository {
  Stream<List<SeasonalPlanRecord>> watchSeasonalPlans() =>
      (db.select(db.seasonalPlans)
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .watch()
          .map((rows) => rows.map(mapSeasonalPlanRow).toList());

  /// Creates one maintenance task per confirmed suggestion plus a plan
  /// record, atomically. Returns the number of tasks created.
  Future<int> confirmSeasonalSuggestions({
    required Season season,
    required List<SeasonalSuggestion> selected,
    DateTime? startDate,
  }) async {
    if (selected.isEmpty) return 0;
    final now = nowForWrite;
    final start = startDate ?? now;
    await db.transaction(() async {
      for (final suggestion in selected) {
        await db
            .into(db.maintenanceTasks)
            .insert(
              MaintenanceTasksCompanion.insert(
                title: suggestion.title,
                intervalDays: suggestion.intervalDays,
                startDate: start,
                nextDueAt: start.add(Duration(days: suggestion.intervalDays)),
                notes: Value('${suggestion.area} · ${suggestion.detail}'),
              ),
            );
      }
      await db
          .into(db.seasonalPlans)
          .insert(
            SeasonalPlansCompanion.insert(
              season: season.storageKey,
              year: now.year,
              confirmedCount: Value(selected.length),
              createdAt: now,
            ),
          );
    });
    return selected.length;
  }

  Future<void> deleteSeasonalPlan(int id) async {
    await (db.delete(db.seasonalPlans)..where((t) => t.id.equals(id))).go();
  }
}

SeasonalPlanRecord mapSeasonalPlanRow(SeasonalPlan row) => SeasonalPlanRecord(
  id: row.id,
  season: Season.fromStorage(row.season),
  year: row.year,
  confirmedCount: row.confirmedCount,
  createdAt: row.createdAt,
);
