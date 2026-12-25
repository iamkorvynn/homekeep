import 'package:material_ui/material_ui.dart';

import '../domain/logic/deep_stats_calculator.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/module_widgets.dart';
import '../widgets/phosphor_shim.dart';

/// Deep statistics: spend trends, overdue risk, warranty horizon.
class DeepStatsScreen extends StatelessWidget {
  const DeepStatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final stats = controller.deepStats;
    final maxMonth = stats.monthlySpend.fold(
      0.0,
      (m, e) => e.amount > m ? e.amount : m,
    );
    final riskColor = stats.overdueRiskScore >= 70
        ? HomeColors.rustText(context)
        : stats.overdueRiskScore >= 40
        ? HomeColors.brassText(context)
        : HomeColors.mossText(context);
    final horizon = stats.warrantyHorizon;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('Deep stats'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          HomeTheme.screenPadding,
          8,
          HomeTheme.screenPadding,
          40,
        ),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ModuleSummaryCard(
                  eyebrow: 'Overdue risk',
                  value:
                      '${stats.overdueRiskScore}/100 · ${DeepStatsCalculator.riskLabel(stats.overdueRiskScore)}',
                  subtitle:
                      '${controller.overdueCount} overdue · ${controller.dueTodayCount} due today',
                  icon: PhosphorIconsRegular.warningCircle,
                  progress: stats.overdueRiskScore / 100,
                  progressColor: riskColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ModuleSummaryCard(
                  eyebrow: 'Spend this year',
                  value: controller.formatMoney(stats.spendThisYear),
                  subtitle: stats.yearOverYearChange == null
                      ? 'No last-year comparison yet'
                      : '${stats.yearOverYearChange! >= 0 ? '+' : ''}${(stats.yearOverYearChange! * 100).round()}% vs last year same period',
                  icon: PhosphorIconsRegular.chartBar,
                ),
              ),
            ],
          ),
          const ModuleSectionHeader(title: 'Spend trend (12 months)'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      for (final month in stats.monthlySpend)
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TweenAnimationBuilder<double>(
                                tween: Tween(
                                  begin: 0,
                                  end: maxMonth <= 0
                                      ? 0.04
                                      : (month.amount / maxMonth).clamp(
                                          0.04,
                                          1.0,
                                        ),
                                ),
                                duration: const Duration(milliseconds: 650),
                                curve: Curves.easeOutCubic,
                                builder: (context, v, _) => Container(
                                  height: 84 * v,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: HomeColors.brass,
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '${month.month.month}',
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Forecast next month ${controller.formatMoney(stats.forecastNextMonth)}${stats.busiestMonth == null ? '' : ' · busiest ${stats.busiestMonth!.month.month}/${stats.busiestMonth!.month.year} at ${controller.formatMoney(stats.busiestMonth!.amount)}'}${stats.averageCostPerCompletion == null ? '' : ' · avg job ${controller.formatMoney(stats.averageCostPerCompletion!)}'}${stats.completionRate == null ? '' : ' · ${(stats.completionRate! * 100).round()}% completion rate'}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
          const ModuleSectionHeader(title: 'Warranty horizon'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _horizonRow(
                    context,
                    'Expired',
                    horizon.expired,
                    horizon.total,
                    HomeColors.rust,
                  ),
                  _horizonRow(
                    context,
                    'Within 30 days',
                    horizon.within30,
                    horizon.total,
                    HomeColors.brass,
                  ),
                  _horizonRow(
                    context,
                    'Within 90 days',
                    horizon.within90,
                    horizon.total,
                    HomeColors.brass,
                  ),
                  _horizonRow(
                    context,
                    'Within a year',
                    horizon.within365,
                    horizon.total,
                    HomeColors.moss,
                  ),
                  _horizonRow(
                    context,
                    'Beyond a year',
                    horizon.beyond365,
                    horizon.total,
                    HomeColors.moss,
                  ),
                  _horizonRow(
                    context,
                    'No warranty date',
                    horizon.none,
                    horizon.total,
                    HomeColors.stoneDeep,
                  ),
                ],
              ),
            ),
          ),
          if (stats.categorySpendShare.isNotEmpty) ...[
            const ModuleSectionHeader(title: 'Spend share by category'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    for (final entry
                        in (stats.categorySpendShare.entries.toList()
                          ..sort((a, b) => b.value.compareTo(a.value))))
                      _horizonRow(
                        context,
                        entry.key.label,
                        (entry.value * 100).round(),
                        100,
                        HomeColors.brass,
                        suffix: '%',
                      ),
                  ],
                ),
              ),
            ),
          ],
          if (stats.topProviders.isNotEmpty) ...[
            const ModuleSectionHeader(title: 'Top providers by spend'),
            for (var i = 0; i < stats.topProviders.length; i++)
              ModuleListCard(
                index: i,
                icon: PhosphorIconsRegular.toolbox,
                title: stats.topProviders[i].provider,
                subtitle:
                    '${stats.topProviders[i].jobs} jobs · ${controller.formatMoney(stats.topProviders[i].amount)}',
              ),
          ],
        ],
      ),
    );
  }

  Widget _horizonRow(
    BuildContext context,
    String label,
    int value,
    int total,
    Color color, {
    String suffix = '',
  }) {
    final fraction = total <= 0 ? 0.0 : value / total;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(width: 128, child: Text(label)),
          Expanded(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: fraction),
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOutCubic,
              builder: (context, v, _) => LinearProgressIndicator(
                value: v,
                minHeight: 8,
                borderRadius: BorderRadius.circular(999),
                color: color,
                backgroundColor: Theme.of(context)
                    .colorScheme
                    .surfaceContainerHighest,
              ),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 44,
            child: Text('$value$suffix', textAlign: TextAlign.right),
          ),
        ],
      ),
    );
  }
}
