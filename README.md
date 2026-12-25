# HomeKeep

Offline-first home maintenance tracker built with Flutter, Material 3, and Drift/SQLite. Starts completely empty — no demo or fake data is ever pre-populated.

## Features

- **Rooms & areas CRUD** — Organise the home with selectable Phosphor icons, notes, item counts, and urgent-task counts. Deleting a room unassigns items, tasks, and logs (`ON DELETE SET NULL`) so appliance history and warranties are never lost.
- **Appliances & home systems CRUD** — Track name, room, category (`appliance`, `hvac`, `plumbing`, `electrical`, `structure`, `security`, `other`), brand, model, serial number, purchase date, purchase price, warranty expiry date, local photo (`image_picker` with graceful glyph fallback), and notes. Supports archive/unarchive and delete with undo snapshot.
- **Recurring maintenance tasks** — Attach tasks to items, rooms, or the whole home with repeat intervals in days, due status (`overdue` / `due today` / `upcoming`), snooze (+1/+3/+7/+14 days), skip (advances schedule and logs an auditable, undoable `wasSkipped = true` entry), and complete (atomically advances schedule and logs service history with snackbar undo).
- **Tasks checklist** — Grouped Overdue / Due today / Upcoming view across all active items, rooms, and whole home.
- **Service & repair history** — Log maintenance, repair, inspection, installation, and other work with cost, provider, and notes. Filterable global timeline and per-item history with undo/delete.
- **Warranty expiry alerts** — Grouped Expired / ≤30 days / ≤90 days / Active alerts sorted by expiry date, plus dashboard counter and animated warranty ring on item detail.
- **Documents & notes** — Attach manuals, receipts, warranties, invoices, certificates, and photos (via `image_picker`) or plain notes to any item.
- **Search, filter & sort** — Search name, brand, model, serial, room, or category; filter by room, category, and archived state; sort by name, warranty expiry, next due, or recently added.
- **Dashboard & charts** — Animated counters, urgent tasks first, upcoming preview, and hand-painted CustomPainter animated bar charts (upcoming tasks, spend by category, spend by provider).
- **First-run flow & settings** — Animated splash mark, 3-step onboarding (persisted flag), system/light/dark theme, multi-currency selection with proper formatting (`USD`, `EUR`, `GBP`, `CAD`, `AUD`, `JPY`, `INR`), persisted reminder preference toggle, strict JSON backup export/import with schema and foreign-key validation, clear-all confirmation, and bundled licences screen.

- **Budgets & cost forecasting** — Monthly limits for the whole home, a room, or a category, tracked against real service-log spend with pace forecasts, spend-history chart, trend-blended next-month forecast, and rest-of-year outlook (Insights hub).

- **Contractor directory** — Providers by trade with phone/email, star ratings, favourites, search, and per-contractor visit history (cost, per-visit rating, linked item) ranked by blended rating.

- **Warranty claim tracker** — Claims per item from draft → filed → in review → approved/denied/resolved, with claim numbers, amounts claimed vs approved, approval/recovery rates, and stale-claim follow-up nudges.

- **Lifespan & depreciation** — Category-based expected life, age/remaining-life bands, straight-line depreciated value with salvage floor, inflation-adjusted replacement cost, and 3-year replacement horizon, also shown on item detail.

- **Seasonal checklist generator** — Eight reviewable suggestions per season (HVAC, plumbing, exterior, safety…); tasks are created only for suggestions the user selects and confirms, with a plan history. Nothing is ever seeded.

- **Meter readings** — Energy, water, and gas readings with per-period consumption chart, daily averages, cost estimates, trend direction, and 30-day projection (meter resets handled).

- **Consumables & spares** — Inventory with categories, storage room, quantities, reorder thresholds, low/out-of-stock alerts, expiry watch, stock value, restock estimate, quick +/- adjustment, and copyable restock list.

- **Room inspections** — Score structure, cleanliness, safety, and systems (1–5) per room with animated score bars, condition bands, weakest-dimension callouts, per-room trends, home condition index, and rooms-due reminders.

- **Safety checks** — Smoke/CO alarms, extinguishers, first-aid kits, and emergency lights with test intervals, expiry dates, urgency ordering, compliance rate, and one-tap mark-tested.

- **Document expiry tracker** — Insurance, permits, certificates, contracts, and licences with reminder windows, grouped expired/expiring/active views, validity progress, linked items, and one-tap renewal.

- **Project planner** — Renovation projects by room with status, budget, start/target dates, task checklists with estimated vs actual costs, committed-cost projection, progress, and overdue tracking.

- **Reminder digest & quiet hours** — Cross-module daily digest (safety, overdue/due tasks, documents, warranties, stale claims, over-budget, low stock) sorted by urgency, with digest time, wrapping quiet-hours window, next-delivery computation, and copyable plain text.

- **CSV export & backup versioning** — RFC 4180 CSV for items, tasks, history, budgets, contractors, consumables, meters, projects, and safety checks; JSON backup format v2 with record-count manifest and full preferences (v1 still imports); labelled on-device snapshots with validated restore.

- **Deep stats** — 12-month spend trend, year-over-year comparison, overdue-risk score, completion rate, average job cost, warranty-expiry horizon, category spend share, and top providers.

- **Accessibility** — Reduce-motion and large-text (125%) preferences applied app-wide on top of system settings, live preview, status-pill semantics, text-labelled statuses (never colour-only), and WCAG-checked contrast.

- **Saved filters** — Save any Items search/room/category/archived/sort combination under a name and re-apply it in one tap from filter chips; manage them in the Insights hub.

- **Photo timeline** — Per-item and whole-home photo timelines grouped by month with captions, taken dates, span summary, gallery picker, detail view, and a photo strip on item detail. Photos stay on-device.

## Stack

- **Flutter** 3.50.4 / **Dart** 3.14.4
- **UI**: `material_ui ^1.1.0` (Material 3)
- **Database**: `drift ^2.22.0` + `sqlite3_flutter_libs` (`PRAGMA foreign_keys = ON`), schema v5 with sequential migrations from v1 (21 tables). See `ARCHITECTURE.md`, `USER_GUIDE.md`, and `CHANGELOG.md`.
- **Media**: `image_picker` (local file paths only)
- **Icons**: MIT-licensed Phosphor Icons via local shim (`lib/widgets/phosphor_shim.dart`, Flutter 3.50 compatible; zero Material `Icons.` usages)
- **Fonts**: Sora (SIL OFL 1.1) & Manrope (SIL OFL 1.1), bundled locally

## Design System

Locked palette from `DESIGN.md`:
- Deep Slate `#22333B` (primary, headers, dark surfaces)
- Brass `#C98A2B` (accent fills, rings, charts, icons ≥20dp) / Brass Deep `#8F5E14` (small text)
- Stone `#E8E0D0` (card surfaces) / Paper `#FAF7F0` (background) / Ink `#1E2A30` (body text)
- Moss `#5B7553` / Moss Deep `#3E5A38` (success) / Rust `#A63D2A` (overdue/danger)

All onboarding and empty-state illustrations are hand-painted with `CustomPainter` in the locked palette.

## Build & Run

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test -j 1
flutter build apk --release
```

Note: Release APKs are built via GitHub Actions (`.github/workflows/release-apk.yml`) using Temurin JDK 21 and Flutter 3.50.4.

## Licences

Bundled licence texts live in `assets/licenses/` and are viewable in-app under **Settings → Licences & about**:
- `OFL_Sora.txt` — SIL Open Font License 1.1
- `OFL_Manrope.txt` — SIL Open Font License 1.1
- `LICENSE_Phosphor.txt` — MIT License
