# HomeKeep — Design Document

Dec 25 owed daily app (home maintenance tracker). Design workflow run before
build, per Numaan's 2026-12-24 workflow: reference study → palette/type lock →
Material 3 component structure → Stitch prompts → asset layer →
animations-everywhere review.

## 1. Reference research (reference, never copy)

Coordinator research notes, cited honestly:

- **Mobbin** home-maintenance / home-inventory flows are largely Pro/login-
  gated; no personal Mobbin sign-in is available on this VPS, so full flows
  could not be studied. Public material shows room-first organisation,
  appliance profile cards, and due-task checklist patterns in home apps.
- **Refero** public screens show card/tile layouts, tab bars, bottom sheets,
  filter chips, and timeline/history patterns common to tracking apps.
- **Stitch** needs Numaan's personal Google sign-in, which is not available
  headlessly. Screens were therefore **not** generated in Stitch; complete
  master + per-screen prompts are in `STITCH_PROMPT.md` for generation later.
  No generated screens are claimed.

Abstract patterns adopted (not copied layouts):

1. Room/area-first organisation with appliance/system cards inside.
2. Dashboard with overdue/due-today maintenance first, spend summary below.
3. Item detail as profile header + warranty status + service timeline.
4. Empty states with exactly one clear call to action.
5. Bottom navigation (Material 3 NavigationBar + FAB), bottom sheets for
   quick actions (complete/snooze/skip, sort).

## 2. Palette (locked, contrast computed)

WCAG relative-luminance contrast computed 2026-12-26 against Paper/Stone.

| Token | Hex | On Paper #FAF7F0 | On Stone #E8E0D0 | Role |
|---|---|---|---|---|
| Deep Slate | `#22333B` | 12.23:1 | 9.97:1 | Primary, headers, dark surfaces |
| Brass | `#C98A2B` | 2.74:1 | 2.24:1 | Accent fills, large graphics, rings ONLY — never small text (4.46:1 on Deep Slate) |
| Brass Deep (derived) | `#8F5E14` | 5.19:1 | 4.23:1 | Brass-family text/links/buttons (white on it: 5.56:1) |
| Stone | `#E8E0D0` | — | — | Card/section surfaces (Ink on Stone 11.20:1) |
| Paper | `#FAF7F0` | — | — | App background (Ink on Paper 13.73:1) |
| Ink | `#1E2A30` | 13.73:1 | 11.20:1 | Body text |
| Moss | `#5B7553` | 4.77:1 | 3.89:1 | Success fills/icons; small success text on Stone uses Moss Deep |
| Moss Deep (derived) | `#3E5A38` | 7.20:1 | 5.87:1 | Small success text |
| Rust | `#A63D2A` | 5.91:1 | 4.82:1 | Danger/overdue text and fills (white on Rust 6.32:1) |

Rules: Brass is restricted to fills, icons ≥20dp, rings, charts and large
display type. Small text uses Ink, Deep Slate, Brass Deep, Moss Deep or Rust.
Dark theme: Slate-tinted surfaces, Paper text, Brass accents (pass on Slate
for large/UI elements).

## 3. Typography (locked, OFL, bundled)

- Display: **Sora** (Google Fonts, SIL OFL 1.1) — variable TTF bundled at
  `assets/fonts/Sora.ttf`, licence `assets/licenses/OFL_Sora.txt`.
  Downloaded from the google/fonts repository 2026-12-26.
- Body/UI: **Manrope** (Google Fonts, SIL OFL 1.1) — variable TTF bundled at
  `assets/fonts/Manrope.ttf`, licence `assets/licenses/OFL_Manrope.txt`.
- Both licences permit redistribution in this public repository. No Fontshare
  fonts are bundled (redistribution terms are less clear for public repos).

Scale: display 32/40 Sora 700, headline 24/32 Sora 600, title 18/24 Manrope
700, body 15/22 Manrope 400, label 12/16 Manrope 700 uppercase-ish tracking
for eyebrows.

## 4. Component structure (Material 3 / Untitled UI mapping)

- `NavigationBar` (M3) with Phosphor icons, animated indicator; FAB for
  "Add item / Log service".
- Cards: Stone/Paper surfaces, 20dp radius, 1dp Slate-8% outline, soft
  shadow — Untitled UI-style stat tiles with eyebrow label + animated counter.
- Chips: room/category filter chips, selected = Deep Slate fill/Paper text.
- Bottom sheets (M3 modal) for task actions, snooze/skip, sort options.
- Segmented buttons for theme/currency; switches for notification preference.
- List rows: leading Phosphor glyph in Brass/Stone disc, title, subtitle,
  trailing due/warranty badge (Rust/Moss Deep/Brass Deep).
- Charts: hand-painted CustomPainter spend-by-category bars + upcoming-task
  bars (animated), no chart package.

## 5. Screens

1. **Splash** — house/roof mark draws/scales in, wordmark letters stagger,
   auto-advance.
2. **Onboarding (3)** — (a) know your home, (b) never miss maintenance,
   (c) warranties & service history; progressive cards, page indicator,
   Skip/Get started.
3. **Home dashboard** — greeting, animated counters (items, due today,
   overdue, warranties expiring soon), urgent tasks first, upcoming preview,
   spend-by-category chart, empty state CTA "Add your first item".
4. **Items list** — search, room/category filter chips, sort menu, staggered
   item cards, archived toggle, empty states per filter.
5. **Rooms/areas** — room list with item counts, add/edit/delete room,
   tap through to filtered items.
6. **Item detail** — header, warranty status ring/badge, stat tiles
   (age, warranty days left, last service, total spend), maintenance tasks,
   service/repair history, documents/notes, edit/archive/delete.
7. **Add/edit item** — validated form (name, room, category, brand, model,
   serial, purchase date, warranty expiry, notes), inline errors.
8. **Tasks checklist** — overdue/due-today/upcoming groups, complete with
   micro-interaction + undo snackbar, snooze/skip via sheet.
9. **Warranties** — expiry alerts view grouped expired / expiring ≤30d /
   ≤90d / active, sorted by expiry.
10. **History/stats** — service timeline, spend by category/provider,
    completion stats.
11. **Settings** — theme (system/light/dark), currency, notifications
    preference, JSON export/import with validation, clear-all with confirm.
12. **Licences** — bundled font/icon licences, app version.

## 6. Animations-everywhere checklist (per screen)

- Transitions: shared-axis / fade-through page transitions, hero item icon.
- Staggered entrances: lists/cards fade+rise with index-based delay.
- Micro-interactions: checkbox morph on complete, button press scale,
  chip selection spring, FAB icon rotation, snackbar undo.
- Animated counters on dashboard; animated warranty ring sweep on detail;
  animated bar charts (spend by category, upcoming tasks) with tweened data.
- Splash mark draw-in; onboarding parallax illustration + indicator morph.
- Respect reduced-motion where practical via duration scaling.

## 7. Assets & licences

- Icons: **Phosphor only** (MIT), TTFs bundled in `assets/fonts/`
  (Regular/Bold/Fill/Duotone), licence `assets/licenses/LICENSE_Phosphor.txt`,
  via a local shim (phosphor_flutter is incompatible with Flutter 3.50).
  Material Icons usage in `lib/` must be 0; no cupertino_icons.
- Illustrations/motion: no unDraw/ManyPixels/Lottie/Rive assets are bundled
  in v1.0.0 — empty-state/onboarding art is hand-painted CustomPainter in
  the locked palette, so there is nothing licence-unclear to redistribute.
  This is stated plainly rather than faking an asset layer.
- Fonts: Sora + Manrope OFL as above.

## Expansion design (catch-up scope)

This section extends HomeKeep's v1.0.0 design to cover 17 integrated
expansion modules while preserving every locked invariant from §§1–7.

### Design invariants

- **Palette & contrast**: Only the locked tokens from §2 (`Deep Slate #22333B`,
  `Brass #C98A2B`, `Brass Deep #8F5E14`, `Stone #E8E0D0`, `Paper #FAF7F0`,
  `Ink #1E2A30`, `Moss #5B7553`, `Moss Deep #3E5A38`, `Rust #A63D2A`).
  `Brass` stays restricted to fills, rings, chart series, large display type,
  and icons ≥20dp. Small warning/accent text uses `Brass Deep` on `Paper`
  (5.19:1); on `Stone` surfaces (`Brass Deep` is 4.23:1 there), use `Ink` or
  place the label inside a `Paper` pill/badge so small text stays ≥4.5:1.
  Small success text on `Stone` uses `Moss Deep` (5.87:1); danger/overdue
  uses `Rust` (5.91:1 `Paper`, 4.82:1 `Stone`). Dark theme uses Slate-tinted
  surfaces, `Paper` text, `Brass` ≥20dp accents, and desaturated tint overlays
  matching the same semantic roles.
- **Typography**: `Sora` (display 32/40 700, headline 24/32 600) for screen
  headers, hero totals, and stat counters; `Manrope` (title 18/24 700,
  body 15/22 400, label 12/16 700) for rows, forms, badges, and eyebrows.
  All financial/meter figures use `tabular-nums` (`FontFeature.tabularFigures()`).
- **Icons & visuals**: **Phosphor only** (Regular/Bold/Fill/Duotone via
  `lib/widgets/phosphor_shim.dart`); zero Material `Icons.` or
  `cupertino_icons`. All charts, gauges, timelines, and empty-state
  illustrations are hand-painted `CustomPainter`s in the locked palette —
  no chart, animation, or illustration packages.
- **No demo data**: Every new module starts completely empty. Forecasts,
  seasonal suggestions, depreciation curves, deep stats, and photo timelines
  render explicit empty or insufficient-data states until the user adds real
  records. Suggestions never auto-write to the database.
- **Offline-first & safe deletes**: All data lives in Drift/SQLite with
  foreign keys enabled (`ON DELETE SET NULL` where historical logs, claims,
  or readings must outlive a deleted room, item, or contractor). Local media
  paths degrade gracefully to a Phosphor glyph placeholder if missing/moved.
- **Motion**: Every expansion screen uses the §6 language — fade-through
  between top-level destinations, shared-axis horizontal push into hub
  modules, staggered fade+rise list entrances, press-scale cards, chip
  selection springs, tweened `CustomPainter` paths/bars/rings, and snackbar
  undo. All durations scale to instant/reduced fades when system
  `disableAnimations` is enabled.

### Navigation plan (More / Insights hub)

Keep the M3 `NavigationBar` at **5 destinations max** so targets stay ≥48dp
wide without crowding or label truncation:

1. **Home** — Dashboard with urgent tasks, overdue safety/expiry/low-stock
   alert strip (renders only when real alerts exist), budget snapshot tile,
   and quick-access pinned shortcuts.
2. **Items** — Inventory list with search, saved-filter bar, room/category
   chips, sort sheet, and archived toggle.
3. **Tasks** — Recurring checklist plus quick segmented view switcher
   (*All* / *Safety* / *Seasonal*) and entry point to the user-confirmed
   seasonal generator.
4. **History** — Unified timeline switcher (*Service* / *Photos* / *Readings*
   / *Claims*) so temporal logs share one mental model.
5. **More** (*More / Insights* hub) — Replaces overflow clutter with a
   calm, scannable hub organised into four Stone-surface sections:
   - **Insights & Money**: Deep Stats, Budgets & Forecasting, Lifespan &
     Depreciation, Warranties & Claims.
   - **Safety & Upkeep**: Safety Checks, Room Inspections, Consumables &
     Low Stock, Seasonal Checklist Generator, Meter Readings.
   - **People & Records**: Contractors, Renovation Projects, Document Expiry,
     Saved Filters, Photo Timeline.
   - **App & Data**: Reminder Digest & Quiet Hours, CSV Export & Backup
     Versioning, Accessibility & Preferences, Settings / Licences.

**Hub layout & cross-links**
- Top of **More** shows a compact *Needs attention* row of count pills
  (Rust/Brass Deep/Moss Deep on `Paper`) only for modules with active
  alerts (expired documents, low consumables, overdue safety checks, open
  claims); zero-alert modules are omitted rather than showing empty noise.
- Contextual deep links keep daily flows 1 tap away:
  - *Item detail* links to Warranty Claims, Depreciation card, Item Photos,
    Assigned Contractor, Linked Consumables, and Document Expiry badges.
  - *Room detail* links to Room Inspections, Safety Checks for that room,
    Meter Readings (if assigned), and Renovation Projects affecting it.
  - *Settings* links straight to Reminder Digest & Quiet Hours, CSV Export &
    Backup Versioning, and Accessibility controls.
- **FAB behaviour**: Context-aware M3 FAB (rotating Phosphor plus/edit glyph
  transition) — adds item/service on *Home*/*Items*, adds task on *Tasks*,
  logs reading/photo/claim matching the active *History* segment, and opens
  a Quick Add bottom sheet on *More* (only showing actions for core logs,
  never cluttering with rare settings).
- **Transitions**: Fade-through across the 5 `NavigationBar` destinations;
  shared-axis push (`x` offset + fade) from *More* tiles into module screens;
  M3 modal bottom sheets for quick logs, snooze/skip, filter pickers, and
  export options.

### Shared empty, error, and loading states

- **Empty states** (zero user records, no demo data):
  - Hand-painted `CustomPainter` line illustration (max 160dp, `Deep Slate`
    strokes with `Brass` fill accent, never dense or noisy) + Sora headline
    + 1–2 line Manrope explanation + **exactly one** primary filled CTA
    (`Deep Slate` fill / `Paper` text).
  - *Filtered-empty* (data exists, active filter/search hides it): compact
    inline glyph + "No matches" copy + single *Clear filters* tonal button.
  - *Insufficient-data* (forecasts, depreciation, deep stats, photo
    comparisons): honest state naming the minimum real inputs needed (e.g.,
    "Log 2 readings for the same meter to chart usage") plus one CTA to add
    the missing record.
- **Error states**:
  - Inline field errors use `Rust` text (`12/16` Manrope 700) + Phosphor
    warning glyph directly beneath the control, never toast-only.
  - Screen-level load/IO errors (corrupt backup, unreadable local photo,
    storage write failure, CSV export error) show a `Stone` banner/card with
    1dp `Rust` outline, plain-language cause, and a single *Retry* or
    *Choose another file* action — preserving any unsaved form state.
  - Missing local image files never crash or render broken frames; they
    fall back to a `Stone` tile with the item/document category Phosphor
    glyph and a subtle *Relink* action on detail screens.
  - Destructive actions (delete record, restore backup, clear all) always
    require M3 confirmation dialog or provide an undo snackbar with the
    full snapshot restored.
- **Loading states**:
  - Fast local Drift queries resolve directly; transitions >150ms show
    `Stone`-tinted skeleton cards matching the target layout (no full-screen
    spinners blocking navigation chrome).
  - Long-running actions (JSON/CSV export, backup restore validation,
    photo-timeline thumbnail decode, checklist generation preview) use an
    inline determinate progress bar (`Brass` fill on `Stone` track) or
    subtle button progress state while keeping Cancel accessible where safe.
  - Under reduced motion, skeleton shimmer is static soft opacity instead
    of sweeping gradients.

### Per-module screen patterns

All modules inherit `Paper` backgrounds, `Stone` 20dp cards with 1dp
Slate-8% outlines, `NavigationBar` or back-arrow `AppBar` with Sora
title, and full dark-theme parity.

1. **Budgets & cost forecasting** (*More → Insights & Money*; summary tile on *Home*)
   - **Layout**: Hero period selector (Month / Quarter / Year segmented
     button), overall budget progress ring (`CustomPainter` sweep, `Moss`
     <80%, `Brass` 80–100%, `Rust` >100% with numeric label in `Ink`/`Rust`
     on `Paper`), category budget cards with thin horizontal progress bars,
     and a *Projected spend* line/bar `CustomPainter` chart plotting actuals
     (solid `Deep Slate`) against trailing-average + scheduled-task forecast
     (dashed `Brass`).
   - **Create/edit**: Modal sheet to set overall or per-category cap in the
     user's selected currency (no default caps invented).
   - **Empty / edge**: Zero budgets → single CTA *Set a budget*; budgets
     set with no spend logs → 0% baseline ring with *Log expense* action;
     forecasting requires ≥1 priced task or ≥2 months of logs, otherwise
     displays an honest *Insufficient history* card.
   - **Motion**: Animated ring sweep, bar fill tween, dashed forecast path
     reveal on period switch.

2. **Contractors** (*More → People & Records*; linked on *Item detail* & *Service log*)
   - **Layout**: Searchable directory of contractor cards (Phosphor Duotone
     trade badge in `Stone` disc, name, trade chip, phone/email quick-action
     row, rating dots in `Brass`/`Stone`, total spend & job count from real
     service logs). Filter chips by trade and *Preferred only*.
   - **Detail screen**: Contact actions (copy/call/email via system intent
     with graceful fallback message if unavailable), linked items/projects,
     license/insurance expiry badge (reusing document-expiry semantics), and
     chronological job/spend history.
   - **Safe delete**: `ON DELETE SET NULL` on service logs, claims, and
     project tasks; confirmation dialog states how many records will simply
     be unassigned.
   - **Empty / motion**: Single CTA *Add contractor*; staggered card rise
     and shared-axis push to detail.

3. **Warranty claims** (*More → Insights & Money*; tab in *History*; section on *Item detail*)
   - **Layout**: Status summary strip (`Draft`, `Submitted`, `In review`,
     `Approved`, `Denied`, `Closed`) as horizontal filter chips with live
     counts. Claim cards show linked item thumbnail/glyph, claim ID/ref,
     filed date, status pill (`Paper` inner surface with semantic text:
     `Moss Deep` approved, `Rust` denied, `Brass Deep` pending, `Deep Slate`
     draft/closed), and claimed vs. reimbursed amount.
   - **Detail screen**: Status stepper (`CustomPainter` vertical/horizontal
     progress rail), key dates (incident, filed, response due, resolved),
     linked contractor, reimbursement summary, attached evidence photos/PDFs,
     and communication log entries (timestamped notes).
   - **Create flow**: Launchable from *Item detail* (pre-fills item &
     warranty dates) or standalone (picker + optional manual link).
   - **Empty / motion**: Empty state *Start a warranty claim*; stepper node
     morph and animated pill transition on status update.

4. **Lifespan & depreciation** (*More → Insights & Money*; expandable card on *Item detail*)
   - **Layout**: Summary tiles (Total purchase value, Estimated current
     value, Annualised depreciation, Items nearing end-of-life) using Sora
     animated counters. List of item valuation rows with a compact remaining-
     life bar (`Moss` → `Brass` → `Rust`) and optional *Replacement outlook*
     year badge.
   - **Detail / calculator card**: Hand-painted `CustomPainter` curve
     chart (linear vs. declining-balance toggle via segmented button), user-
     editable expected lifespan (years) and salvage value, plus explicit
     disclaimer eyebrow: "Estimate only — based on your inputs."
   - **Empty / insufficient data**: Items without purchase price or purchase
     date are grouped under *Needs value info* with a one-tap *Add details*
     action rather than assuming fake prices or lifespans.
   - **Motion**: Curve path draw-in tween when switching depreciation method
     or updating lifespan slider.

5. **Seasonal checklist generator (user-confirmed only)** (*Tasks* action; *More → Safety & Upkeep*)
   - **Layout**: 3-step guided flow: (1) Select season (`Spring`, `Summer`,
     `Autumn`, `Winter`) + optional home profile toggles (e.g., HVAC, roof/
     gutters, garden, fireplace — all off until user selects); (2) Review
     **preview list** of proposed template tasks with editable interval,
     due date, and room/item assignment; checkboxes default to **selected
     only for review or explicit tap** with clear *Select all / None* and
     inline duplicate indicators if a matching task already exists; (3)
     Summary bar showing exact count ("Add N selected tasks").
   - **Hard rule**: Zero tasks are written until the user taps the explicit
     *Confirm & add tasks* button; navigating back discards the draft
     cleanly (with confirm prompt if edited). Confirmation shows an undo
     snackbar capable of removing the entire generated batch.
   - **Empty / motion**: No template matches selected toggles → calm prompt
     to pick a season/feature; step transitions use shared-axis slide,
     checkbox morphs on toggle, batch confirm pulses the count pill.

6. **Meter readings** (*More → Safety & Upkeep*; segment in *History*)
   - **Layout**: Meter switcher chips / carousel cards (Electricity, Gas,
     Water, Heating Oil, Solar, Custom — created solely by the user). Each
     card displays latest reading (`tabular-nums`), unit, delta vs. prior
     reading, and estimated cost if user entered a tariff rate. Primary view
     shows a `CustomPainter` consumption bar/line chart (delta per period)
     over a reverse-chronological reading log with optional photo proof and
     *Anomaly* indicator (`Rust` outline/badge) when a reading is lower than
     previous or spikes above user-set threshold.
   - **Quick log**: Modal bottom sheet with numeric keypad, auto-filled
     previous-reading hint, live calculated usage preview, and date picker.
   - **Validation**: Rejects non-numeric values; warns (allows override for
     meter replacement/rollover via toggle) if new reading < previous.
   - **Empty / motion**: Zero meters → *Add a meter*; 1 reading → *Log one
     more reading to see usage*; animated line draw + counter roll.

7. **Consumables & low-stock** (*More → Safety & Upkeep*; alert pill on *Home* when low)
   - **Layout**: Filter chips (*All*, *Low stock*, *Out of stock*, by room/
     category). Cards show item name (e.g., filters, bulbs, batteries, salt),
     linked appliance/room, stock level bar (`Rust` at 0, `Brass` ≤ reorder
     threshold, `Moss` above), quantity stepper (`−` / `+` buttons ≥48dp
     with haptic feedback), unit label, and estimated restock cost.
   - **Restock flow**: One-tap *Log restock* bottom sheet updates quantity
     and optionally records cost to service/expense history; *Shopping list*
     toggle gathers all low/out items with copy-to-clipboard plain text.
   - **Empty / motion**: Single CTA *Track a consumable*; smooth stepper
     number crossfade, progress bar tween, and rust-to-moss badge transition
     when restocked.

8. **Room inspections** (*More → Safety & Upkeep*; linked from *Room detail*)
   - **Layout**: Room selector + inspection history cards showing date,
     inspector (self or contractor), condition score summary (`Pass` /
     `Watch` / `Issue` stacked micro-bar in `Moss`/`Brass`/`Rust`), and
     unresolved finding count.
   - **Inspection run screen**: Checklist rows grouped by zone/surface
     (user-editable template per room), each with a 3-state segmented pill
     (*Pass* / *Watch* / *Issue*), quick note field, and photo attach button.
     Findings marked *Issue* offer an inline *Create task* action (never
     auto-created silently).
   - **Comparison**: Toggle to view previous inspection status badges side-
     by-side beside current rows when ≥2 inspections exist for that room.
   - **Empty / motion**: Zero inspections → *Start an inspection*; smooth
     expand/collapse for finding notes and progress header fill tween.

9. **Safety checks** (*More → Safety & Upkeep*; segment in *Tasks*; alert strip on *Home*)
   - **Layout**: High-priority checklist visually distinct from routine
     chores via a left `Rust` (overdue/due) or `Moss` (up to date) 4dp
     accent rail on `Stone` cards and Shield/Flame/Warning Phosphor Fill
     glyphs (≥20dp). Covers user-added smoke/CO alarms, extinguishers,
     breakers, shut-off valves, gas/radon checks, and custom safety items.
   - **Check execution**: Dedicated confirmation sheet displaying test
     instructions/notes, *Pass* vs. *Needs attention* toggle, optional expiry/
     battery replacement date update, and *Log check* primary button.
     *Needs attention* keeps the item highlighted `Rust` and offers to
     create a repair task or warranty claim.
   - **Empty / motion**: Zero safety checks → *Add safety check* (with
     optional link to the user-confirmed seasonal generator, never auto-
     populated); restrained press-scale and calm checkmark morph.

10. **Document expiry** (*More → People & Records*; alert pill on *Home*; badges on *Item detail* & *Contractors*)
    - **Layout**: Mirrors the existing **Warranties** screen pattern so
      users learn it once — grouped *Expired* (`Rust`), *≤30 days*
      (`Brass Deep` label on `Paper` pill / `Brass` icon), *≤90 days*
      (`Deep Slate`), *Active* (`Moss Deep`), and *No expiry*, sorted soonest
      first. Covers manuals, insurance policies, permits, certificates,
      inspection reports, and contractor licences.
    - **Detail preview**: Metadata card (type, issuer, reference #, expiry,
      reminder lead days), local image preview with zoom/fallback glyph,
      linked entity chip, and *Renew / replace* action (archives old version
      rather than silently overwriting history).
    - **Empty / motion**: Zero dated documents → *Add a document*; staggered
      group entrance and animated count pills when filters change.

11. **Renovation projects** (*More → People & Records*; linked from *Room detail* & *Budgets*)
    - **Layout**: Project cards with title, status badge (*Planning*,
      *Active*, *Paused*, *Completed*), linked rooms, date window, progress
      bar (completed tasks / total), and compact *Spent vs. Budget* strip
      (`Rust` overrun indicator if spent > budget).
    - **Project detail** (tabbed header: *Overview* / *Tasks* / *Budget* /
      *Photos*): Overview shows scope notes, assigned contractors, and
      milestones; Tasks supports ordered checklist items with optional due
      dates and contractor assignment; Budget lists line items (estimate vs.
      actual) rolling up to the card total and Budgets module; Photos links
      directly into the filtered Photo Timeline (*Before* / *Progress* /
      *After* tags).
    - **Empty / motion**: Zero projects → *Start a project*; hero card
      header transition, animated milestone rail, and tab fade-through.

12. **Reminder digest & quiet hours** (*More → App & Data*; *Settings*)
    - **Layout**: Single scrollable preferences screen in `Stone` grouped
      sections:
      - *Master & channels*: On-device reminder toggle plus per-category
        switches (Maintenance tasks, Safety checks, Warranties, Document
        expiry, Low stock, Meter reminders).
      - *Daily / weekly digest*: Mode segmented button (*Immediate*, *Daily
        digest*, *Weekly digest*), delivery time picker, weekday selector
        for weekly mode, and a **live local preview card** showing what the
        digest would list *using only existing real overdue/due items* (or
        "No upcoming items to digest" when empty).
      - *Quiet hours*: Start/end time pickers with a 24h horizontal
        `CustomPainter` band preview (`Deep Slate` quiet span, `Brass` active
        markers) and weekend override switch.
    - **Honesty rule**: Clearly states if OS notification permission is
      denied/unavailable and offers one-tap system-settings link — never
      implies background notifications will fire when blocked.
    - **Motion**: Switch spring, animated 24h band transition, expand/
      collapse for conditional weekly controls.

13. **CSV export & backup versioning** (*More → App & Data*; *Settings*)
    - **Layout**: Two clear `Stone` sections:
      - *CSV export*: Entity selector chips (Items, Tasks, Service History,
        Meter Readings, Budget & Expenses, Warranty Claims, Contractors,
        Consumables, Safety Checks, Documents metadata — excluding binary
        images), optional date-range filter, and *Export CSV* button that
        invokes the OS share/save sheet with column-header preview sheet.
      - *Backup versioning*: Shows schema version badge, last backup date,
        and a **local backup history list** (snapshots manually created or
        taken before destructive imports/restores) with timestamp, schema
        version, record counts, file size, and actions (*Share*, *Restore*,
        *Delete*).
    - **Safety & validation**: Strict schema + foreign-key validation on
      import before mutating SQLite; version mismatch runs a read-only
      compatibility check and surfaces a `Rust`-bordered migration/error
      report with zero partial writes. Pre-restore auto-snapshot enables
      rollback.
    - **Empty / motion**: No saved snapshots → *Create first backup*;
      determinate `Brass` progress bar during export/validation, snackbar
      confirm on completion.

14. **Deep stats** (*More → Insights & Money*)
    - **Layout**: Sticky period selector (`3M`, `6M`, `1Y`, `All`, `Custom`)
      plus scope chips (All home / Room / Category). Stacked modular
      `CustomPainter` analytics cards:
      - *Spend trend* (monthly bar + moving-average line, `Deep Slate` /
        `Brass`).
      - *Maintenance vs. repair ratio* (segmented bar, `Moss` proactive vs.
        `Rust` reactive).
      - *Task completion & on-time rate* (radial gauge + streak count from
        real completions only; skipped logs shown distinctly in `Brass`).
      - *Top costliest items & rooms* (horizontal ranked bars).
      - *Contractor spend share* & *Category breakdown* bars.
      - *Forecast variance* (when budget caps exist).
    - **Drill-down**: Tapping any bar/segment navigates straight to the
      matching filtered *History* or *Items* view.
    - **Empty / insufficient data**: Cards lacking enough logs render a
      compact neutral placeholder inside the card naming what's missing (no
      zero-filled fake curves or sample numbers).
    - **Motion**: Coordinated staggered card entrances, tweened bar/line/
      gauge transitions on period change, interactive tap-highlight tooltip
      (`Deep Slate` pill with `Paper` text).

15. **Accessibility** (cross-cutting system standard + *More → App & Data*)
    - **In-app controls** (*Accessibility & Preferences*): Text-scale
      preview, *Reduce motion* override (System / On / Off, respected by
      every animation duration & chart tween), *High-contrast borders*
      toggle (strengthens card outlines and status pill borders), and
      *Color-independent badges* always on by default (every semantic color
      pairs with a distinct Phosphor icon + text label — never color alone).
    - **Standards across all screens**:
      - Minimum 48×48dp tap targets for buttons, steppers, chips, nav items,
        and dismiss controls.
      - Verified ≥4.5:1 contrast for body/small text and ≥3:1 for large
        text/UI components (including the `Brass Deep` on `Stone` rule in
        *Design invariants*).
      - Full `Semantics` labels, live-region announcements on undo snackbars,
        inline validation errors, and task completions; decorative
        `CustomPainter`s marked `excludeFromSemantics`, charts expose concise
        summary labels + accessible data-table toggle/sheet.
      - Respects system Dynamic Type / font scaling up to 200% without
        clipping (`Flexible`/`Wrap` over fixed heights).
      - Keyboard/switch-access logical focus traversal and visible focus
        rings (`Deep Slate` light / `Brass` dark, 2dp).

16. **Saved filters** (*Items*, *Tasks*, *History* filter bars; manager in *More → People & Records*)
    - **Layout**: Horizontal chip strip directly below the search bar
      showing user-saved filter presets (e.g., *Overdue HVAC*, *Kitchen
      warranties*) with `Deep Slate` fill / `Paper` text when active and a
      trailing *Save* pill when un-saved filters are active.
    - **Save & manage sheet**: Bottom sheet captures preset name, optional
      Phosphor icon, target scope (*Items* / *Tasks* / *History* /
      *Documents*), and displays active predicate chips before saving. The
      manager screen supports rename, reorder, default-on-open toggle, and
      delete (undo snackbar).
    - **Empty / edge**: Zero saved filters → the strip collapses cleanly to
      only appear once filters are active (*Save filter* pill) or managed
      from *More*, keeping search views uncluttered. If a saved filter
      references a deleted room/contractor, it gracefully ignores the stale
      ID and shows a subtle *Filter updated* chip hint.
    - **Motion**: Spring chip selection, horizontal scroll snap, animated
      strip expand/collapse.

17. **Photo timeline** (*History → Photos*; *More → People & Records*; *Item* / *Room* / *Project* detail)
    - **Layout**: Reverse-chronological month-grouped visual feed (`Sora`
      month eyebrows + 3-column or comfortable 2-column grid toggle) with
      filter chips for *All*, *Items*, *Service*, *Inspections*, *Claims*,
      *Meters*, and *Renovations* (`Before` / `Progress` / `After` tag).
      Includes a *Compare* mode when a user selects any 2 photos to view an
      interactive split-slider (`CustomPainter` divider handle with `Brass`
      grip) or side-by-side layout.
    - **Viewer**: Full-screen `Deep Slate` gallery scrim, pinch-to-zoom,
      bottom metadata card (caption, date, tag, linked entity chip jumping
      straight to detail), and safe delete/unassign. Missing local files
      render a graceful `Stone` tile with Phosphor image-broken glyph and
      *Relink / Remove*.
    - **Empty / motion**: Zero photos → single CTA *Add a photo*; hero
      shared-element transition from grid tile to full-screen viewer,
      staggered tile fade-in, smooth split-slider drag.

### Cross-module animation & reduced-motion summary

| Surface | Normal motion | Reduced motion |
|---|---|---|
| Hub → module navigation | Shared-axis slide + fade (260ms) | Short opacity fade (120ms) or cut |
| Budget / deep-stats charts & rings | Tweened bars, lines, arcs (450–650ms easeOutCubic) | Render final state immediately |
| Forecast / depreciation curves | Path draw-in sweep on load/toggle | Instant path swap |
| Seasonal checklist batch confirm | Checkbox morph + count pill pulse | Instant state change + snackbar |
| Consumable steppers & meter delta | Numeric crossfade + bar tween | Instant update |
| Photo timeline & compare | Hero zoom + split-slider drag follow | Instant open; direct drag without inertia |
| Skeleton loading cards | Soft `Stone` opacity pulse | Static `Stone` placeholder |
| Quiet-hours 24h band | Smooth arc/band slide on picker change | Instant band update |
