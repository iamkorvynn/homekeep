# HomeKeep Architecture

## Layers

- **Domain models** (`lib/domain/models/`) — immutable records and enums
  with stable storage keys. No Flutter or database imports.
- **Domain logic** (`lib/domain/logic/`) — pure calculators (scheduling,
  warranty, budgets/forecast, lifespan, meters, safety, digest, deep
  stats, CSV export, backup serialization). All unit-tested without a
  database.
- **Data** (`lib/data/`) — Drift/SQLite schema (`homekeep_database.dart`,
  schema v5 with sequential migrations from v1), the core
  `HomeKeepRepository`, and one repository extension file per expansion
  module (`budget_repository.dart`, `contractor_repository.dart`, …).
  Extensions share the core repository's database and clock.
- **State** (`lib/state/homekeep_controller.dart`) — a single
  `ChangeNotifier` subscribing to every table stream, exposing derived
  getters (statuses, summaries, digest, deep stats) and mutation methods.
  Core-stream loading gates the splash screen; expansion streams notify
  independently.
- **UI** (`lib/screens/`, `lib/widgets/`) — Material 3 screens in the
  locked DESIGN.md palette (Deep Slate, Brass, Stone, Paper, Moss, Rust),
  Sora/Manrope type, Phosphor icons only (local shim, zero Material
  `Icons.`), hand-painted charts/illustrations, staggered entrances that
  respect reduced motion. Shared module building blocks (summary cards,
  list cards, form sheets, empty/error/loading states) live in
  `lib/widgets/module_widgets.dart`.

## Data rules

- The database starts empty. Nothing is seeded; seasonal suggestions become
  tasks only after explicit user confirmation.
- Foreign keys are enforced (`PRAGMA foreign_keys = ON`). Deleting a room
  unassigns dependents (`SET NULL`); deleting an item cascades its tasks,
  documents, claims, and photos; deleting a contractor/project cascades
  visits/tasks.
- Clear-all deletes every table in FK-safe order.
- Backup JSON is format v2 (record-count manifest + full preferences);
  the importer accepts v1 and v2 and validates schema, enums, and foreign
  keys before replacing data atomically. Snapshots store the same payload
  on-device with label/version/count metadata.
- CSV export follows RFC 4180 quoting with ISO dates.

## Schema history

- v1: rooms, items, tasks, service logs, documents, settings.
- v2: budgets, meter readings, consumables.
- v3: contractors, contractor visits, warranty claims, safety checks,
  expiring documents.
- v4: projects, project tasks, inspections, seasonal plans.
- v5: saved filters, item photos, backup snapshots, digest/quiet-hours/
  accessibility preference columns.

## Testing

Domain calculators, repository round-trips (in-memory Drift), backup
validation, and widget tests (empty states, hub, accessibility) run with
`flutter test -j 1`. `flutter analyze` must be clean.
