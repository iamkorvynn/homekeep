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
