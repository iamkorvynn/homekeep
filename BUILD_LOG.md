# HomeKeep Build Log

Build executed on 2026-12-26 following `BUILD_PROMPT.md` and `DESIGN.md`.

## Summary of What Was Built

1. **Domain layer (`lib/domain/`)**
   - Enums & models: `ItemCategory`, `RoomIconKey`, `ServiceType`, `DocumentType`, `DueStatus`, `WarrantyStatus`, `AppThemeChoice`, `CurrencyChoice` (`USD`, `EUR`, `GBP`, `CAD`, `AUD`, `JPY`, `INR`), `UserPreferences`, `RoomRecord`, `HomeItemRecord`, `MaintenanceTaskRecord`, `ServiceLogRecord`, `ItemDocumentRecord`, and derived views (`ScheduledTaskView`, `ItemWithSummary`, `RoomWithSummary`, `WarrantyEntry`).
   - Pure logic: `HomeDateUtils`, `CurrencyFormatter`, `WarrantyCalculator`, `ScheduleCalculator`, `ItemQueryEngine`, `StatsCalculator`, `HomeValidators`, `BackupSerializer` (strict schema, enum, type, duplicate-ID, and foreign-key validation).

2. **Data & state layer (`lib/data/`, `lib/state/`)**
   - Drift/SQLite database (`HomeKeepDatabase`) with `PRAGMA foreign_keys = ON`, 6 tables (`Rooms`, `HomeItems`, `MaintenanceTasks`, `ServiceLogs`, `ItemDocuments`, `AppSettings`), indexes, and generated `homekeep_database.g.dart` via `build_runner`.
   - Documented policies:
     - **Room deletion**: `ON DELETE SET NULL` unassigns items, tasks, and service logs so appliance history and warranties are preserved.
     - **Task skip**: advances `nextDueAt` past today and writes an auditable, undoable `ServiceLogRecord` with `wasSkipped = true`.
   - Transactional `completeTask`, `skipTask`, `snoozeTask`, `undoServiceLog`, `restoreItemSnapshot`, `importBackupJson`, and `clearAllData`.
   - Reactive `HomeKeepController` + `HomeKeepScope` (`InheritedNotifier`) with optimistic settings write guarding so consecutive preference updates never clobber each other from stale stream emissions.

3. **Theme, icons & reusable widgets (`lib/theme/`, `lib/widgets/`)**
   - Locked DESIGN.md palette (`HomeColors`) and Material 3 light/dark themes (`HomeTheme`) with bundled Sora + Manrope fonts.
   - Flutter 3.50-compatible Phosphor shim (`lib/widgets/phosphor_shim.dart`) with codepoints verified directly against all four bundled TTFs (Regular/Bold/Fill/Duotone).
   - Hand-painted CustomPainter mark/illustrations (`HomeKeepMark`, `HomeIllustration`) and animated charts (`SpendByCategoryChart`, `SpendByProviderChart`, `UpcomingTasksChart`).
   - Animated primitives (`HomePageRoute`, `FadeSlideEntrance`, `AnimatedCounter`, `AnimatedProgressRing`, `BouncyPress`, `GentleFloat`, `AnimatedCheckCircle`, `ShakingField`).

4. **Screens (`lib/screens/`)**
   - Splash, 3-step Onboarding, AppShell (5-tab `NavigationBar` + rotating quick-add FAB), Home dashboard, Items list (search/room/category/archived/sort), Rooms management, Item detail (warranty ring, stat tiles, tasks, history, documents/notes), Add/Edit item form, Tasks checklist, Warranties expiry alerts, History & stats, Settings (theme/currency/notifications/JSON export+import/clear-all), About & licences.

5. **Tests (`test/`)**
   - Domain unit & matrix tests (`models_and_formatters_test.dart`, `date_utils_and_validators_test.dart`, `schedule_and_warranty_test.dart`, `item_query_and_stats_test.dart`, `backup_serializer_test.dart`, `edge_matrix_test.dart`).
   - In-memory Drift DB & repository tests (`test/data/database_repository_test.dart`).
   - Widget tests (`test/widgets/homekeep_widget_test.dart`).

6. **CI & docs**
   - `.github/workflows/release-apk.yml` (Temurin JDK 21, Flutter 3.50.4, analyze, test `-j 1`, release APK build, artifact upload, GitHub release on `v*` tags).
   - `README.md`, `RELEASE_NOTES.md` (verification numbers left as `TBD` per build spec), `BUILD_LOG.md`.

## Issues Caught & Fixed During Verification

- **`HomeKeepController` settings race**: consecutive `setThemeMode`/`setCurrency`/`setNotificationsEnabled`/`completeOnboarding` calls could be overwritten by an in-flight older `watchSettings()` emission. Fixed with optimistic updates and `_pendingSettingsWrites` guarding.
- **`SettingsScreen` Material ink surface**: `ListTile` / `SwitchListTile` rows inside decorated `Container` cards needed `Material(color: Colors.transparent)` + `clipBehavior: Clip.antiAlias` for proper ink splashes and zero framework warnings.
- **Widget tests**: updated tests with `GentleFloat` repeating animations to advance with fixed `pump(Duration)` frames and wrapped Drift I/O in `tester.runAsync`.

## Commands Run & Results

- `flutter pub get` — succeeded.
- `dart run build_runner build --delete-conflicting-outputs` — built `homekeep_database.g.dart` cleanly (35 outputs in 87s).
- `flutter analyze` — `No issues found! (ran in 7.3s)`.
- `flutter test -j 1 --reporter=compact` — `00:18 +305: All tests passed!`.
- Note: `flutter build apk` was intentionally skipped per VM environment rules (Gradle daemon socket blocked locally; APK builds via GitHub Actions).

## Hard-Rule Checks

- Material `\bIcons\.` usages in `lib/`: `0`.
- Demo/seed/sample/fake data in `lib/`: none.
- `cupertino_icons` dependency: removed / not used.
- `.gitignore` already contains `ANTIGRAVITY_RUN.log` and `homekeep-1.0.0.apk`.


## Expansion Catch-Up (2026-12-26)

The initial 12-commit delivery was expanded with genuine integrated modules
to meet the 180-200 commit/day requirement: schema v2-v5 migrations,
budgets/forecasting, contractors, warranty claims, lifespan/depreciation,
seasonal checklist (Antigravity stage), meters, consumables, inspections,
safety checks, document expiry, projects, reminder digest/quiet hours,
CSV export + backup format v2 + snapshots, deep stats, accessibility,
saved filters, and photo timelines — each with model, logic, repository,
controller wiring, screen, hub integration, tests, and docs. Antigravity
also produced the expansion design section in DESIGN.md.

Verification: `flutter analyze` clean; 408 tests passing (local + GitHub
Actions, JDK 21). No demo/seed data; zero Material `Icons.` in `lib/`.
