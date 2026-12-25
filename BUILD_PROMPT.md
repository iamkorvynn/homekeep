# HomeKeep build spec (Antigravity)

Build the complete HomeKeep Flutter app in this directory
(~/workspace/daily-apps/HomeKeep). Read DESIGN.md and STITCH_PROMPT.md first
and follow them exactly (palette, type, screens, animations-everywhere).

## Already done — do not redo
- Flutter scaffold exists: package homekeep, version 1.0.0+1,
  applicationId com.iamkorvynn.homekeep, Android label HomeKeep.
- pubspec.yaml already declares: material_ui ^1.1.0, drift ^2.22.0,
  sqlite3_flutter_libs, path_provider, path, image_picker; dev flutter_lints
  ^6, drift_dev, build_runner. Fonts declared: Sora, Manrope,
  PhosphorRegular/Bold/Fill/Duotone; assets/licenses/ bundled.
- assets/fonts + assets/licenses already contain the TTFs and licences.
- Git repo initialized on main with initial commits; git identity is
  configured. Check `git log --oneline` before committing.

## Reference implementation (pattern only, different domain)
~/workspace/daily-apps/PawLog is a shipped sibling app with the same stack.
Study its structure and reuse patterns: lib/domain/{models,logic},
lib/data (Drift DB + repository), lib/state controller, lib/theme,
lib/widgets/phosphor_shim.dart (copy/adapt the shim — phosphor_flutter is
incompatible with Flutter 3.50, IconData is final; bundle pattern already set
up), lib/screens, test/{domain,data,widgets}. Do NOT copy pet domain code;
write home-maintenance domain code. You may read PawLog files freely.

## Environment
- Before flutter/dart commands: `source ~/workspace/toolchains/env.sh` and
  `export GRADLE_USER_HOME=$HOME/.gradle`.
- Flutter 3.50.4 / Dart 3.14.4. `flutter pub get`, drift codegen via
  `dart run build_runner build --delete-conflicting-outputs`.
- Do NOT run `flutter build apk` (local Gradle daemon socket is blocked on
  this VM; APK ships via GitHub Actions). Verify with analyze + tests only.
- Never print environment variables, credentials, or proxy values.

## Hard rules
- App starts EMPTY. No demo/seed/sample/fake data anywhere in lib/ (tests may
  construct their own fixtures). No hardcoded item/room names in UI beyond
  form hint text. Category/room suggestions in UI copy are fine only if no
  DB rows are seeded.
- One icon set: Phosphor via the shim. `Icons.` (Material Icons) usages in
  lib/ must be exactly 0. No cupertino_icons.
- Animations everywhere per DESIGN.md §6: page transitions, staggered
  entrances, micro-interactions, animated counters/ring/charts.
- Genuine conventional commits as each piece lands (feat(domain): ...,
  feat(data): ..., test: ..., docs: ...). Commit often in logical increments;
  never pad, split artificially, or backdate. Leave tree clean at the end
  (commit BUILD_LOG.md too).
- flutter analyze must be clean; flutter test -j 1 must pass with hundreds of
  meaningful tests (domain logic, in-memory Drift DB/repository, widgets).
  No trivial padding tests.

## Features (all required)
1. Rooms/areas CRUD: name, notes/icon choice, item counts, delete handling
   (items become unassigned or block with message — pick one, document).
2. Appliances & home systems (items) CRUD + archive/unarchive + delete:
   name, room, category (appliance/HVAC/plumbing/electrical/structure/
   security/other as code-level enum), brand, model, serial number,
   purchase date, purchase price, warranty expiry date, photo
   (image_picker, stored path; graceful no-photo glyph), notes.
3. Maintenance tasks per item (and optionally room/home-level): title,
   recurrence interval days, start/next-due dates, due status
   (overdue / due today / upcoming), snooze (days), skip (advance; log
   skipped or not — pick one, document), complete (advances schedule +
   writes service/history log) with undo.
4. Tasks checklist: grouped overdue/due today/upcoming across all items,
   complete with undo (snackbar + history undo), snooze/skip actions.
5. Service/repair history: date, title, type (maintenance/repair/
   inspection/installation/other), cost, provider, notes; timeline per item
   and globally; delete/undo where completion created it.
6. Warranty expiry alerts view: grouped expired / expiring ≤30d / ≤90d /
   active, days-left badges, sorted by expiry; dashboard counter.
7. Documents/notes per item: document records (title, type, date, notes,
   optional photo/file path via image_picker) + free notes; list/add/delete.
8. Search/filter/sort items: text search (name/brand/model/serial/room),
   room + category filters, sort by name / warranty expiry / next due /
   recently added; archived toggle.
9. Home dashboard: animated counters (items, due today, overdue,
   warranties expiring ≤30d), urgent tasks first, upcoming preview,
   spend-by-category animated bar chart, upcoming-tasks chart.
10. Item detail: warranty ring, stat tiles (age, warranty days left, last
    service, total spend), tasks, service history, documents/notes,
    edit/archive/delete.
11. Add/edit forms (room, item, task, service, document) with real
    validation and inline errors.
12. Splash + 3-step onboarding (first run only, persisted flag), empty
    states everywhere with one clear CTA.
13. Settings: theme system/light/dark (persisted), currency selection
    (persisted, formatting correct), notifications preference toggle
    (persisted preference only — no plugin needed), JSON export/import with
    strict validation and error reporting, clear-all with confirmation,
    licences screen (read bundled licence assets), about/version.
14. Drift/SQLite persistence with foreign keys, indexes, transactions for
    complete/undo/import/clear. Repository + reactive controller pattern
    like PawLog.

## Docs to write
- README.md (features, stack, build/run, design summary, licence notes).
- RELEASE_NOTES.md (v1.0.0 notes; leave exact test/commit numbers as
  placeholders "TBD" — coordinator fills verified numbers).
- BUILD_LOG.md (what was built, commands run, analyze/test results you saw).
- .github/workflows/release-apk.yml — copy PawLog's workflow pattern:
  JDK 21 temurin (REQUIRED, JDK17 crashes Android lint), Flutter 3.50.4
  pinned, flutter pub get, flutter analyze, flutter test -j 1,
  flutter build apk --release, cp to homekeep-1.0.0.apk, upload-artifact,
  softprops/action-gh-release on v* tags with body_path RELEASE_NOTES.md,
  permissions contents: write, release name "HomeKeep v1.0.0".
- .gitignore additions: ANTIGRAVITY_RUN.log and homekeep-1.0.0.apk.

## Finish criteria
- flutter analyze: No issues found.
- flutter test -j 1: all pass, hundreds of tests; report exact count.
- grep: no demo/seed/sample data in lib/, `Icons.` count in lib/ = 0.
- All work committed, clean tree. Final message: summary, test count,
  commit count, any blocker plainly.
