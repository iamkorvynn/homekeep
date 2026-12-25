/// Meteorological seasons used to group optional home-maintenance suggestions.
///
/// Dates map to Northern Hemisphere meteorological boundaries:
/// spring (1 Mar), summer (1 Jun), autumn (1 Sep), and winter (1 Dec).
enum Season {
  spring('spring', 'Spring'),
  summer('summer', 'Summer'),
  autumn('autumn', 'Autumn'),
  winter('winter', 'Winter');

  const Season(this.storageKey, this.label);

  /// Stable string key for persistence or serialization.
  final String storageKey;

  /// Human-readable display label.
  final String label;

  /// Returns the meteorological [Season] containing [date].
  static Season forDate(DateTime date) {
    return switch (date.month) {
      3 || 4 || 5 => Season.spring,
      6 || 7 || 8 => Season.summer,
      9 || 10 || 11 => Season.autumn,
      _ => Season.winter,
    };
  }

  /// Resolves a stored [storageKey] back to a [Season].
  ///
  /// Falls back to [Season.spring] when [value] is null or unrecognized.
  static Season fromStorage(String? value) {
    for (final season in Season.values) {
      if (season.storageKey == value) return season;
    }
    return Season.spring;
  }
}

/// An optional, read-only home-maintenance suggestion for a given [Season].
///
/// Suggestions are presented purely for explicit user confirmation and are
/// never automatically seeded into the database or created as active tasks.
class SeasonalSuggestion {
  const SeasonalSuggestion({
    required this.id,
    required this.title,
    required this.detail,
    required this.season,
    required this.intervalDays,
    required this.area,
  });

  /// Stable unique identifier for this suggestion.
  final String id;

  /// Short action-oriented title shown in the suggestion list.
  final String title;

  /// Brief explanation of what to inspect, clean, or test.
  final String detail;

  /// Meteorological season this suggestion belongs to.
  final Season season;

  /// Suggested repeat interval in days (between 30 and 365).
  final int intervalDays;

  /// High-level home area (for example, `HVAC`, `Plumbing`, or `Safety`).
  final String area;
}

/// Pure, stateless catalog of seasonal home-maintenance suggestions.
///
/// Every entry returned by this class is a prompt-only recommendation intended
/// to be reviewed and explicitly confirmed by the user before any task is
/// saved. Nothing in this class is seeded data.
abstract final class SeasonalChecklist {
  static const List<SeasonalSuggestion> _springSuggestions = [
    SeasonalSuggestion(
      id: 'spring_hvac_filter',
      title: 'Replace HVAC air filters',
      detail: 'Swap disposable filters or wash reusable ones before cooling season.',
      season: Season.spring,
      intervalDays: 90,
      area: 'HVAC',
    ),
    SeasonalSuggestion(
      id: 'spring_roof_shingles',
      title: 'Inspect roof and flashing',
      detail: 'Scan from ground level for lifted shingles, cracked seals, or loose flashing.',
      season: Season.spring,
      intervalDays: 365,
      area: 'Roof',
    ),
    SeasonalSuggestion(
      id: 'spring_exterior_gutters',
      title: 'Clear gutters and downspouts',
      detail: 'Remove winter debris and confirm downspouts drain away from the foundation.',
      season: Season.spring,
      intervalDays: 180,
      area: 'Exterior',
    ),
    SeasonalSuggestion(
      id: 'spring_plumbing_spigots',
      title: 'Test outdoor spigots and hoses',
      detail:
          'Restore water supply and check hose bibs for freeze leaks or drips.',
      season: Season.spring,
      intervalDays: 365,
      area: 'Plumbing',
    ),
    SeasonalSuggestion(
      id: 'spring_safety_detectors',
      title: 'Test smoke and CO detectors',
      detail: 'Press each test button, dust sensor vents, and check unit expiry dates.',
      season: Season.spring,
      intervalDays: 180,
      area: 'Safety',
    ),
    SeasonalSuggestion(
      id: 'spring_garden_irrigation',
      title: 'Inspect irrigation and beds',
      detail: 'Check drip lines, sprinkler heads, and edging before regular watering starts.',
      season: Season.spring,
      intervalDays: 365,
      area: 'Garden',
    ),
    SeasonalSuggestion(
      id: 'spring_electrical_gfci',
      title: 'Test GFCI and AFCI outlets',
      detail: 'Press test and reset on kitchen, bath, garage, and exterior outlets.',
      season: Season.spring,
      intervalDays: 180,
      area: 'Electrical',
    ),
    SeasonalSuggestion(
      id: 'spring_exterior_seals',
      title: 'Check window and door seals',
      detail: 'Inspect caulk, screens, and thresholds for gaps before warm weather.',
      season: Season.spring,
      intervalDays: 365,
      area: 'Exterior',
    ),
  ];

  static const List<SeasonalSuggestion> _summerSuggestions = [
    SeasonalSuggestion(
      id: 'summer_hvac_condenser',
      title: 'Clean outdoor AC condenser',
      detail: 'Clear grass clippings, leaves, and dirt around condenser fins for airflow.',
      season: Season.summer,
      intervalDays: 365,
      area: 'HVAC',
    ),
    SeasonalSuggestion(
      id: 'summer_roof_attic',
      title: 'Check attic ventilation',
      detail: 'Verify soffit and ridge vents are unobstructed and look for heat buildup.',
      season: Season.summer,
      intervalDays: 365,
      area: 'Roof',
    ),
    SeasonalSuggestion(
      id: 'summer_exterior_deck',
      title: 'Inspect and seal wood deck',
      detail: 'Check fasteners, railings, and boards for splinters or worn water sealant.',
      season: Season.summer,
      intervalDays: 365,
      area: 'Exterior',
    ),
    SeasonalSuggestion(
      id: 'summer_plumbing_sump',
      title: 'Test sump pump and backup',
      detail: 'Pour water into the pit to verify float switch activation and drainage.',
      season: Season.summer,
      intervalDays: 180,
      area: 'Plumbing',
    ),
    SeasonalSuggestion(
      id: 'summer_safety_extinguisher',
      title: 'Check fire extinguisher gauge',
      detail: 'Confirm pressure needle is in the green zone and access is unobstructed.',
      season: Season.summer,
      intervalDays: 180,
      area: 'Safety',
    ),
    SeasonalSuggestion(
      id: 'summer_garden_trees',
      title: 'Prune shrubs near siding',
      detail: 'Trim branches and foliage back from exterior walls, roof edges, and vents.',
      season: Season.summer,
      intervalDays: 180,
      area: 'Garden',
    ),
    SeasonalSuggestion(
      id: 'summer_electrical_fans',
      title: 'Check ceiling fans and cords',
      detail: 'Confirm counter-clockwise rotation and inspect extension cords for wear.',
      season: Season.summer,
      intervalDays: 180,
      area: 'Electrical',
    ),
    SeasonalSuggestion(
      id: 'summer_plumbing_washer',
      title: 'Inspect washing machine hoses',
      detail: 'Look for bulges, cracks, or damp fittings behind the washing machine.',
      season: Season.summer,
      intervalDays: 180,
      area: 'Plumbing',
    ),
  ];

  static const List<SeasonalSuggestion> _autumnSuggestions = [
    SeasonalSuggestion(
      id: 'autumn_hvac_heating',
      title: 'Service furnace or heat pump',
      detail: 'Run a test heating cycle and schedule professional servicing if due.',
      season: Season.autumn,
      intervalDays: 365,
      area: 'HVAC',
    ),
    SeasonalSuggestion(
      id: 'autumn_exterior_gutters',
      title: 'Clear fallen leaves from gutters',
      detail: 'Flush gutters and downspouts after leaf drop to prevent winter overflow.',
      season: Season.autumn,
      intervalDays: 180,
      area: 'Exterior',
    ),
    SeasonalSuggestion(
      id: 'autumn_roof_chimney',
      title: 'Inspect chimney and cap',
      detail: 'Check flue damper, masonry cap, and spark arrestor before fireplace use.',
      season: Season.autumn,
      intervalDays: 365,
      area: 'Roof',
    ),
    SeasonalSuggestion(
      id: 'autumn_plumbing_winterize',
      title: 'Drain and shut outdoor faucets',
      detail: 'Disconnect hoses, close interior shutoffs, and drain exposed sillcocks.',
      season: Season.autumn,
      intervalDays: 365,
      area: 'Plumbing',
    ),
    SeasonalSuggestion(
      id: 'autumn_safety_batteries',
      title: 'Replace detector backup batteries',
      detail:
          'Install fresh backup batteries in smoke and carbon monoxide alarms.',
      season: Season.autumn,
      intervalDays: 365,
      area: 'Safety',
    ),
    SeasonalSuggestion(
      id: 'autumn_garden_drainage',
      title: 'Clear yard drains and mulch beds',
      detail: 'Remove leaves from surface drains and insulate tender roots with mulch.',
      season: Season.autumn,
      intervalDays: 365,
      area: 'Garden',
    ),
    SeasonalSuggestion(
      id: 'autumn_electrical_lighting',
      title: 'Test exterior security lighting',
      detail:
          'Check motion sensors, dusk-to-dawn timers, and outdoor bulb seals.',
      season: Season.autumn,
      intervalDays: 180,
      area: 'Electrical',
    ),
    SeasonalSuggestion(
      id: 'autumn_exterior_weatherstrip',
      title: 'Replace worn weatherstripping',
      detail: 'Check exterior doors and attic hatches for drafts and compress or replace seals.',
      season: Season.autumn,
      intervalDays: 365,
      area: 'Exterior',
    ),
  ];

  static const List<SeasonalSuggestion> _winterSuggestions = [
    SeasonalSuggestion(
      id: 'winter_hvac_filter',
      title: 'Replace indoor air filters',
      detail: 'Keep heating airflow efficient by replacing clogged furnace or return filters.',
      season: Season.winter,
      intervalDays: 90,
      area: 'HVAC',
    ),
    SeasonalSuggestion(
      id: 'winter_plumbing_pipes',
      title: 'Check exposed pipe insulation',
      detail: 'Inspect foam sleeves on pipes in basements, crawl spaces, and garages.',
      season: Season.winter,
      intervalDays: 365,
      area: 'Plumbing',
    ),
    SeasonalSuggestion(
      id: 'winter_roof_ice_dams',
      title: 'Monitor roof for ice dams',
      detail: 'Check eaves for heavy icicles or trapped water after snow and freeze cycles.',
      season: Season.winter,
      intervalDays: 30,
      area: 'Roof',
    ),
    SeasonalSuggestion(
      id: 'winter_safety_dryer_vent',
      title: 'Clean dryer exhaust vent',
      detail:
          'Clear lint from the duct run and exterior flap to reduce fire risk.',
      season: Season.winter,
      intervalDays: 180,
      area: 'Safety',
    ),
    SeasonalSuggestion(
      id: 'winter_electrical_panel',
      title: 'Label and check breaker panel',
      detail: 'Verify circuit labels are legible and panel clearances remain unobstructed.',
      season: Season.winter,
      intervalDays: 365,
      area: 'Electrical',
    ),
    SeasonalSuggestion(
      id: 'winter_plumbing_heater',
      title: 'Flush water heater sediment',
      detail: 'Drain a few litres from the tank valve to reduce buildup and maintain efficiency.',
      season: Season.winter,
      intervalDays: 365,
      area: 'Plumbing',
    ),
    SeasonalSuggestion(
      id: 'winter_exterior_caulk',
      title: 'Inspect basement and sill gaps',
      detail: 'Look for cold air leaks or pest entry points around utility penetrations.',
      season: Season.winter,
      intervalDays: 365,
      area: 'Exterior',
    ),
    SeasonalSuggestion(
      id: 'winter_garden_tools',
      title: 'Sharpen and store garden tools',
      detail: 'Clean soil from blades, oil metal surfaces, and drain small engine fuel.',
      season: Season.winter,
      intervalDays: 365,
      area: 'Garden',
    ),
  ];

  /// Returns the 8 optional maintenance suggestions for [season].
  ///
  /// The returned list is unmodifiable and represents suggestions for user
  /// confirmation only, never seeded records.
  static List<SeasonalSuggestion> suggestionsFor(Season season) {
    return switch (season) {
      Season.spring => _springSuggestions,
      Season.summer => _summerSuggestions,
      Season.autumn => _autumnSuggestions,
      Season.winter => _winterSuggestions,
    };
  }

  /// Returns the optional maintenance suggestions for the season containing [now].
  static List<SeasonalSuggestion> upcoming({required DateTime now}) =>
      suggestionsFor(Season.forDate(now));

  /// Returns the meteorological season immediately following [s].
  static Season nextSeason(Season s) {
    return switch (s) {
      Season.spring => Season.summer,
      Season.summer => Season.autumn,
      Season.autumn => Season.winter,
      Season.winter => Season.spring,
    };
  }

  /// Returns the meteorological start date of [s] in [year] at local midnight.
  ///
  /// Spring begins 1 Mar, summer 1 Jun, autumn 1 Sep, and winter 1 Dec.
  static DateTime seasonStart(Season s, int year) {
    return switch (s) {
      Season.spring => DateTime(year, 3, 1),
      Season.summer => DateTime(year, 6, 1),
      Season.autumn => DateTime(year, 9, 1),
      Season.winter => DateTime(year, 12, 1),
    };
  }

  /// Returns the whole calendar days from [now] until the next season begins.
  ///
  /// Computed in UTC calendar dates to avoid DST off-by-one drift.
  static int daysUntilNextSeason(DateTime now) {
    final current = Season.forDate(now);
    final next = nextSeason(current);
    final nextYear = current == Season.winter && now.month == 12
        ? now.year + 1
        : now.year;
    final start = seasonStart(next, nextYear);
    final fromUtc = DateTime.utc(now.year, now.month, now.day);
    final toUtc = DateTime.utc(start.year, start.month, start.day);
    return toUtc.difference(fromUtc).inDays;
  }
}
