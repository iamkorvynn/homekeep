# HomeKeep User Guide

HomeKeep is an offline-first home maintenance tracker. Everything is stored
locally in SQLite on your device; there is no account and no demo data — the
app starts empty and only ever shows what you add.

## Getting started

1. Add rooms (Kitchen, Bathroom, Garage…) from the Rooms screen.
2. Add appliances and home systems with brand, model, serial number,
   purchase date/price, warranty expiry, and a photo.
3. Attach recurring maintenance tasks (for example "Clean HVAC filter"
   every 90 days) to an item, a room, or the whole home.
4. Log service and repairs as they happen; costs feed budgets, forecasts,
   and stats automatically.

## Daily use

- **Home** shows counters, a daily-digest strip, urgent tasks first, and an
  upcoming-tasks chart.
- **Tasks** groups overdue, due-today, and upcoming work. Complete, snooze
  (+1/+3/+7/+14 days), or skip — every action is undoable.
- **Warranty** groups expiries (expired, ≤30 days, ≤90 days, active).
- **History** is the full service timeline with spend charts; the chart icon
  opens Deep stats.
- **Insights & more** (chart icon on Home) opens every expansion module.

## Insights modules

- **Budgets & forecast** — monthly limits for the home, a room, or a
  category, with pace forecasts and a trend-based next-month outlook.
- **Lifespan & value** — expected life, depreciated value, and replacement
  horizon per item (planning estimates, labelled as such).
- **Contractors** — provider directory with ratings, favourites, and visit
  history. **Warranty claims** tracks claims to resolution.
- **Seasonal checklist** — review eight suggestions per season; tasks are
  created only for the ones you confirm.
- **Meter readings** — energy/water/gas consumption, trends, projections.
- **Consumables & spares** — quantities, reorder thresholds, low-stock
  alerts, and a copyable restock list.
- **Room inspections** — score structure, cleanliness, safety, and systems;
  watch the home condition index.
- **Safety checks** — smoke/CO alarms, extinguishers, first-aid kits with
  test intervals and expiry dates.
- **Document expiry** — insurance, permits, and certificates with reminder
  windows and one-tap renewal.
- **Projects** — renovation tasks with estimated vs actual costs and budget
  tracking.
- **Reminders & digest** — one urgency-sorted list of everything needing
  attention, with digest time and quiet hours.
- **Saved filters** — save Items search/filter/sort combinations.
- **Photo timeline** — per-item and whole-home photos grouped by month.
- **Accessibility** — reduce motion and large text.
- **Export & backups** — CSV for every data set, JSON backup (format v2,
  v1 imports still work), and labelled on-device snapshots you can restore.

## Backup advice

Save a snapshot before big changes (moving house, bulk edits). Export the
JSON backup somewhere safe occasionally — it contains rooms, items, tasks,
history, documents, and preferences. CSV exports are for spreadsheets and
are not re-importable.

## Privacy

No accounts, no analytics, no network features. Photos are referenced by
local file path and never leave the device.
