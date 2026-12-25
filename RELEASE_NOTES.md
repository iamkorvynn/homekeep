# HomeKeep v1.0.0 — Release Notes

First public release of **HomeKeep**, an offline-first home maintenance tracker built with Flutter, Material 3, and Drift/SQLite.

## Highlights

- **Rooms & areas** with icon choices, item/overdue counts, and safe deletion (items and room tasks become unassigned instead of losing history).
- **Appliances & home systems** tracking with categories, brand/model/serial, purchase date/price, warranty expiry date, local photo picker, archive/unarchive, and delete undo.
- **Recurring maintenance tasks** for items, rooms, or the whole home with overdue/due-today/upcoming grouping, snooze, auditable skip, and complete with snackbar undo.
- **Service & repair history** with cost, provider, type filtering, global timeline, per-item timeline, and undo restoration for task-generated entries.
- **Warranty expiry alerts** grouped into Expired, ≤30 days, ≤90 days, and Active, plus an animated warranty ring on item detail.
- **Documents & notes** attached per item with optional photo/scan picking.
- **Dashboard & charts** featuring animated counters, urgent tasks first, and hand-painted animated bar charts (upcoming tasks, spend by category, spend by provider).
- **Backup & preferences** with persisted light/dark/system theme, multi-currency formatting, reminder preference toggle, strict validated JSON export/import, and clear-all confirmation.
- **Empty by design** — no demo, seed, or sample data is bundled.
- **Insights hub** — budgets & cost forecasting, contractor directory,
  warranty claims, lifespan/depreciation, seasonal checklist generator
  (user-confirmed only), meter readings, consumables with low-stock alerts,
  room inspections, safety checks, document expiry, project planner,
  reminder digest with quiet hours, deep stats, accessibility settings,
  saved filters, and photo timelines.
- **Export & backups** — CSV for nine data sets, JSON backup format v2
  (v1 still imports), and versioned on-device snapshots with restore.

## Design & Assets

- Palette: Deep Slate `#22333B`, Brass `#C98A2B` / Brass Deep `#8F5E14`, Stone `#E8E0D0`, Paper `#FAF7F0`, Ink `#1E2A30`, Moss Deep `#3E5A38`, Rust `#A63D2A`.
- Typography: Sora (OFL) & Manrope (OFL), bundled offline.
- Iconography: Phosphor Icons (MIT) via Flutter 3.50-compatible shim. Zero Material Icons in `lib/`.
- Illustrations: hand-painted `CustomPainter` vector scenes.

## Verification

- `flutter analyze`: No issues found
- `flutter test -j 1`: 408 tests passing
- Commits: 195 genuine conventional commits
- Built with Flutter 3.50.4 / Dart 3.14.4 and Temurin JDK 21 (CI).
