import 'package:material_ui/material_ui.dart';

import '../domain/logic/lifespan_calculator.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/empty_state.dart';
import '../widgets/home_illustrations.dart';
import '../widgets/module_widgets.dart';
import '../widgets/phosphor_shim.dart';
import 'item_detail_screen.dart';
import '../widgets/animated_primitives.dart';

/// Appliance lifespan, depreciation, and replacement horizon estimates.
class LifespanScreen extends StatelessWidget {
  const LifespanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final estimates = controller.lifespanEstimates;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('Lifespan & value'),
      ),
      body: estimates.isEmpty
          ? const EmptyState(
              kind: HomeIllustrationKind.emptyItems,
              title: 'No items to estimate',
              message: 'Add appliances with purchase dates and prices to see expected lifespan, depreciated value, and replacement horizon.',
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                HomeTheme.screenPadding,
                8,
                HomeTheme.screenPadding,
                40,
              ),
              children: [
                ModuleSummaryCard(
                  eyebrow: 'Current estimated value',
                  value: controller.formatMoney(
                    LifespanCalculator.totalCurrentValue(estimates),
                  ),
                  subtitle:
                      'Replacement horizon (3 years): ${controller.formatMoney(LifespanCalculator.replacementHorizon(estimates))} · ${LifespanCalculator.endOfLifeCount(estimates)} at end of life. Estimates use category lifespans and straight-line depreciation.',
                  icon: PhosphorIconsRegular.trendDown,
                ),
                const ModuleSectionHeader(title: 'Soonest replacement first'),
                for (var i = 0; i < estimates.length; i++)
                  _estimateCard(context, controller, estimates[i], i),
              ],
            ),
    );
  }

  Widget _estimateCard(
    BuildContext context,
    HomeKeepController controller,
    LifespanEstimate estimate,
    int index,
  ) {
    final color = switch (estimate.band) {
      LifespanBand.endOfLife => HomeColors.rustText(context),
      LifespanBand.aging => HomeColors.brassText(context),
      LifespanBand.healthy => HomeColors.mossText(context),
      _ => HomeColors.brassText(context),
    };
    final age = estimate.ageYears;
    final remaining = estimate.remainingYears;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => Navigator.of(context).push(
          HomePageRoute(
            builder: (_) => ItemDetailScreen(itemId: estimate.item.id),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      estimate.item.name,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                  StatusPill(label: estimate.band.label, color: color),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                age == null
                    ? 'Add a purchase date for a lifespan estimate · expected ${estimate.expectedYears.round()} years for ${estimate.item.category.label}'
                    : 'Age ${age.toStringAsFixed(1)} of ${estimate.expectedYears.round()} years · ${remaining! <= 0 ? 'past expected life' : '${remaining.toStringAsFixed(1)} years left'}${estimate.currentValue == null ? '' : ' · value ${controller.formatMoney(estimate.currentValue!)}'}${estimate.replacementCost == null ? '' : ' · replace ~${controller.formatMoney(estimate.replacementCost!)}'}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 10),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: estimate.lifeUsedFraction),
                duration: const Duration(milliseconds: 650),
                curve: Curves.easeOutCubic,
                builder: (context, v, _) => LinearProgressIndicator(
                  value: v,
                  minHeight: 7,
                  borderRadius: BorderRadius.circular(999),
                  color: color,
                  backgroundColor: Theme.of(context)
                      .colorScheme
                      .surfaceContainerHighest,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
