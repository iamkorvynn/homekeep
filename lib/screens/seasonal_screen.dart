import 'package:material_ui/material_ui.dart';

import '../domain/logic/seasonal_checklist.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/module_widgets.dart';
import '../widgets/phosphor_shim.dart';

/// Seasonal checklist generator: suggestions are shown for review and only
/// become tasks when the user selects and confirms them. Nothing is seeded.
class SeasonalScreen extends StatefulWidget {
  const SeasonalScreen({super.key});

  @override
  State<SeasonalScreen> createState() => _SeasonalScreenState();
}

class _SeasonalScreenState extends State<SeasonalScreen> {
  Season? _season;
  final Set<String> _selected = {};
  bool _saving = false;

  PhosphorIconData _iconFor(Season season) {
    switch (season) {
      case Season.spring:
        return PhosphorIconsRegular.tree;
      case Season.summer:
        return PhosphorIconsRegular.sun;
      case Season.autumn:
        return PhosphorIconsRegular.broom;
      case Season.winter:
        return PhosphorIconsRegular.snowflake;
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final current = Season.forDate(controller.now);
    final season = _season ?? current;
    final suggestions = SeasonalChecklist.suggestionsFor(season);
    final existingTitles = controller.tasks
        .map((t) => t.title.toLowerCase())
        .toSet();

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('Seasonal checklist'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          HomeTheme.screenPadding,
          8,
          HomeTheme.screenPadding,
          120,
        ),
        children: [
          ModuleSummaryCard(
            eyebrow: 'Current season',
            value: current.label,
            subtitle:
                '${SeasonalChecklist.nextSeason(current).label} starts in ${SeasonalChecklist.daysUntilNextSeason(controller.now)} days. Review suggestions below — tasks are created only for the ones you confirm.',
            icon: _iconFor(current),
          ),
          const ModuleSectionHeader(title: 'Season'),
          ModuleChoiceChips<Season>(
            options: Season.values,
            selected: season,
            labelOf: (s) => s.label,
            onChanged: (s) => setState(() {
              _season = s;
              _selected.clear();
            }),
          ),
          ModuleSectionHeader(
            title: '${season.label} suggestions',
            trailing: TextButton(
              onPressed: () => setState(() {
                if (_selected.length == suggestions.length) {
                  _selected.clear();
                } else {
                  _selected
                    ..clear()
                    ..addAll(suggestions.map((s) => s.id));
                }
              }),
              child: Text(
                _selected.length == suggestions.length
                    ? 'Clear all'
                    : 'Select all',
              ),
            ),
          ),
          for (var i = 0; i < suggestions.length; i++)
            FadeSlideEntrance(
              delay: Duration(milliseconds: 35 * i),
              child: Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: CheckboxListTile(
                  value: _selected.contains(suggestions[i].id),
                  onChanged: (v) => setState(() {
                    if (v ?? false) {
                      _selected.add(suggestions[i].id);
                    } else {
                      _selected.remove(suggestions[i].id);
                    }
                  }),
                  secondary: PhosphorIcon(
                    _iconFor(season),
                    size: 22,
                    color: HomeColors.brassText(context),
                  ),
                  title: Text(suggestions[i].title),
                  subtitle: Text(
                    '${suggestions[i].area} · every ${suggestions[i].intervalDays} days · ${suggestions[i].detail}${existingTitles.contains(suggestions[i].title.toLowerCase()) ? '\nAlready in your tasks' : ''}',
                  ),
                ),
              ),
            ),
          if (controller.seasonalPlans.isNotEmpty) ...[
            const ModuleSectionHeader(title: 'Past checklists'),
            for (final plan in controller.seasonalPlans)
              ModuleListCard(
                icon: _iconFor(plan.season),
                title: '${plan.season.label} ${plan.year}',
                subtitle: '${plan.confirmedCount} tasks confirmed',
                onDelete: () async {
                  final ok = await confirmModuleDelete(
                    context,
                    title: 'Delete plan record?',
                    message:
                        'The record is removed; tasks already created stay.',
                  );
                  if (ok) await controller.deleteSeasonalPlan(plan.id);
                },
              ),
          ],
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: FilledButton.icon(
            onPressed: _selected.isEmpty || _saving
                ? null
                : () async {
                    setState(() => _saving = true);
                    final chosen = suggestions
                        .where((s) => _selected.contains(s.id))
                        .toList();
                    final created = await controller.confirmSeasonalSuggestions(
                      season: season,
                      selected: chosen,
                    );
                    if (!context.mounted) return;
                    setState(() {
                      _saving = false;
                      _selected.clear();
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '$created seasonal task${created == 1 ? '' : 's'} added to your checklist.',
                        ),
                      ),
                    );
                  },
            icon: const PhosphorIcon(PhosphorIconsRegular.check, size: 18),
            label: Text(
              _saving
                  ? 'Adding…'
                  : 'Confirm ${_selected.length} task${_selected.length == 1 ? '' : 's'}',
            ),
          ),
        ),
      ),
    );
  }
}
