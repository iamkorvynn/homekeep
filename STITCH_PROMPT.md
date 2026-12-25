# HomeKeep — Stitch Prompts

Stitch generation needs Numaan's personal Google sign-in, which is not
available on this VPS. These prompts are complete and ready to paste into
Stitch; no screens were generated and none are claimed. Palette/type/flow
are locked in DESIGN.md.

## Master prompt

Design a Material 3 Android app "HomeKeep", an offline-first home
maintenance tracker. Palette: Deep Slate #22333B primary, Brass #C98A2B
accent fills only (Brass Deep #8F5E14 for small text), Stone #E8E0D0 card
surfaces, Paper #FAF7F0 background, Ink #1E2A30 body text, Moss Deep
#3E5A38 success text, Rust #A63D2A overdue/danger. Typography: Sora for
display/headlines, Manrope for body/UI. Phosphor icons only. 20dp card
radius, soft shadows, eyebrow stat labels, animated counters and charts,
staggered list entrances, bottom NavigationBar + FAB, modal bottom sheets
for quick actions. The app starts empty — show honest empty states with one
clear CTA, never demo data.

## Per-screen prompts

1. Splash: Paper background, Deep Slate house/roof mark drawing in, Brass
   accent dot, "HomeKeep" wordmark in Sora 700 with staggered letters.
2. Onboarding (3 cards): (a) "Know your home" rooms/appliances illustration,
   (b) "Never miss maintenance" due-task checklist, (c) "Warranties &
   history" shield/receipt; page indicator morph, Skip + Get started.
3. Home dashboard: greeting, four animated counter tiles (Items, Due today,
   Overdue in Rust, Warranties expiring), urgent tasks list first, upcoming
   preview, spend-by-category animated bar chart in Brass/Slate/Moss.
4. Items list: search field, room + category filter chips (selected Deep
   Slate/Paper), sort button, staggered item cards with Phosphor glyph disc,
   warranty badge, archived toggle; per-filter empty states.
5. Rooms: room cards with item counts and next-due summary, add-room FAB,
   swipe/edit affordances, empty state CTA "Add your first room".
6. Item detail: header with category glyph, warranty ring (animated sweep,
   Brass→Rust as expiry nears), stat tiles (age, warranty days left, last
   service, total spend), maintenance tasks, service history timeline,
   documents/notes section, edit/archive actions.
7. Add/edit item form: name, room picker, category picker, brand, model,
   serial, purchase date, warranty expiry date, notes; inline validation
   errors in Rust; sticky save button.
8. Tasks checklist: Overdue / Due today / Upcoming groups, complete
   checkbox morph, snooze/skip bottom sheet, undo snackbar.
9. Warranties: grouped Expired / ≤30 days / ≤90 days / Active lists with
   days-left badges, sorted by expiry.
10. History/stats: service timeline, spend by category and provider bars,
    completion counts.
11. Settings: theme segmented control, currency picker, notifications
    switch, export/import JSON, clear-all (Rust), licences, about/version.
12. Licences: bundled OFL/MIT licence texts, app version footer.
