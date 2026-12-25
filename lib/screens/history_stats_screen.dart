import 'package:material_ui/material_ui.dart';

import '../domain/logic/date_utils.dart';
import '../domain/models/service_type.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/charts.dart';
import '../widgets/empty_state.dart';
import '../widgets/home_icons.dart';
import '../widgets/home_illustrations.dart';
import '../widgets/phosphor_shim.dart';
import '../widgets/stat_tile.dart';
import 'deep_stats_screen.dart';
import 'form_sheets.dart';
import 'settings_screen.dart';

/// Global service timeline, completion stats, and spend charts by category and
/// provider.
class HistoryStatsScreen extends StatefulWidget {
  const HistoryStatsScreen({super.key});

  @override
  State<HistoryStatsScreen> createState() => _HistoryStatsScreenState();
}

class _HistoryStatsScreenState extends State<HistoryStatsScreen> {
  ServiceType? _filterType;

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final stats = controller.statsSummary(filterType: _filterType);
    final logs = controller.serviceLogs
        .where((l) => _filterType == null || l.serviceType == _filterType)
        .toList();
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('History & stats'),
        actions: [
          IconButton(
            tooltip: 'Log service',
            onPressed: () => showServiceLogFormSheet(context),
            icon: const PhosphorIcon(PhosphorIconsBold.plus, size: 22),
          ),
          IconButton(
            tooltip: 'Deep stats',
            onPressed: () => Navigator.of(context)
                .push(HomePageRoute(builder: (_) => const DeepStatsScreen())),
            icon: const PhosphorIcon(PhosphorIconsRegular.chartBar, size: 22),
          ),
          IconButton(
            tooltip: 'Settings',
            onPressed: () => Navigator.of(context)
                .push(HomePageRoute(builder: (_) => const SettingsScreen())),
            icon: const PhosphorIcon(PhosphorIconsRegular.gear, size: 22),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: controller.serviceLogs.isEmpty
          ? EmptyState(
              kind: HomeIllustrationKind.emptyHistory,
              title: 'No service history yet',
              message: 'Complete a task or log a repair, inspection, or installation to build your home timeline.',
              ctaLabel: 'Log service entry',
              onCta: () => showServiceLogFormSheet(context),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                HomeTheme.screenPadding,
                8,
                HomeTheme.screenPadding,
                104,
              ),
              children: [
                FadeSlideEntrance(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: StatTile(
                              label: 'Completed',
                              count: stats.totalCompleted,
                              icon: PhosphorIconsRegular.checkCircle,
                              accentColor: HomeColors.moss,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: StatTile(
                              label: 'This month',
                              count: stats.completedThisMonth,
                              icon: PhosphorIconsRegular.calendarCheck,
                              accentColor: HomeColors.brass,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: StatTile(
                              label: 'Total spend',
                              valueText: controller.formatMoneyCompact(
                                stats.totalServiceSpend,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: StatTile(
                              label: 'Skipped',
                              count: stats.totalSkipped,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: HomeTheme.sectionGap),
                Text('Spend by category', style: textTheme.titleLarge),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: HomeTheme.cardDecoration(context),
                  child: SpendByCategoryChart(
                    entries: stats.spendByCategory,
                    formatAmount: (amt) => controller.formatMoney(amt),
                  ),
                ),
                const SizedBox(height: HomeTheme.sectionGap),
                Text('Spend by provider', style: textTheme.titleLarge),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: HomeTheme.cardDecoration(context),
                  child: SpendByProviderChart(
                    entries: stats.spendByProvider,
                    formatAmount: (amt) => controller.formatMoney(amt),
                  ),
                ),
                const SizedBox(height: HomeTheme.sectionGap),
                Text('Timeline', style: textTheme.titleLarge),
                const SizedBox(height: 10),
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      FilterChip(
                        label: const Text('All'),
                        selected: _filterType == null,
                        onSelected: (_) => setState(() => _filterType = null),
                      ),
                      const SizedBox(width: 8),
                      for (final type in ServiceType.values) ...[
                        FilterChip(
                          label: Text(type.label),
                          selected: _filterType == type,
                          onSelected: (selected) => setState(
                            () => _filterType = selected ? type : null,
                          ),
                        ),
                        const SizedBox(width: 8),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                for (var i = 0; i < logs.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: FadeSlideEntrance(
                      delay: Duration(milliseconds: (i.clamp(0, 6)) * 30),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: HomeTheme.cardDecoration(context),
                        child: Row(
                          children: [
                            PhosphorIcon(
                              logs[i].wasSkipped
                                  ? PhosphorIconsRegular.skipForward
                                  : HomeIcons.forServiceType(
                                      logs[i].serviceType,
                                    ),
                              size: 20,
                              color: logs[i].wasSkipped
                                  ? HomeColors.brassText(context)
                                  : HomeIcons.colorForServiceType(
                                      logs[i].serviceType,
                                    ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    logs[i].wasSkipped
                                        ? '${logs[i].title} (Skipped)'
                                        : logs[i].title,
                                    style: textTheme.titleSmall,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    [
                                      HomeDateUtils.formatShort(
                                        logs[i].performedAt,
                                        includeYear: true,
                                      ),
                                      if (logs[i].itemId != null)
                                        controller
                                                .itemById(logs[i].itemId)
                                                ?.name ??
                                            'Item',
                                      if (logs[i].provider != null)
                                        logs[i].provider!,
                                      if (logs[i].cost != null)
                                        controller.formatMoney(logs[i].cost!),
                                    ].join(' · '),
                                    style: textTheme.bodySmall,
                                  ),
                                  if (logs[i].notes != null)
                                    Text(
                                      logs[i].notes!,
                                      style: textTheme.bodySmall,
                                    ),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: logs[i].canUndoTaskState
                                  ? 'Undo entry'
                                  : 'Delete entry',
                              onPressed: () async {
                                await controller.undoServiceLog(logs[i].id);
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        logs[i].canUndoTaskState
                                            ? 'Undid "${logs[i].title}".'
                                            : 'Removed "${logs[i].title}".',
                                      ),
                                    ),
                                  );
                                }
                              },
                              icon: PhosphorIcon(
                                logs[i].canUndoTaskState
                                    ? PhosphorIconsRegular.arrowCounterClockwise
                                    : PhosphorIconsRegular.trash,
                                size: 18,
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}
