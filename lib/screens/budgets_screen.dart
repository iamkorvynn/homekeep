import 'package:material_ui/material_ui.dart';

import '../data/budget_repository.dart';
import '../domain/logic/budget_calculator.dart';
import '../domain/models/budget.dart';
import '../domain/models/item_category.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/empty_state.dart';
import '../widgets/home_illustrations.dart';
import '../widgets/module_widgets.dart';
import '../widgets/phosphor_shim.dart';

/// Monthly maintenance budgets with pace forecasting and trend outlook.
class BudgetsScreen extends StatelessWidget {
  const BudgetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final statuses = controller.budgetStatuses;
    final history = BudgetCalculator.monthlyHistory(
      controller.serviceLogs,
      now: controller.now,
    );
    final forecast = controller.forecastNextMonthSpend;
    final restOfYear = BudgetCalculator.forecastRestOfYear(
      controller.serviceLogs,
      now: controller.now,
    );
    final maxHistory = history.fold(0.0, (m, e) => e.amount > m ? e.amount : m);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('Budgets & forecast'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showBudgetForm(context),
        icon: const PhosphorIcon(PhosphorIconsBold.plus, size: 20),
        label: const Text('Budget'),
      ),
      body: statuses.isEmpty
          ? EmptyState(
              kind: HomeIllustrationKind.emptyHistory,
              title: 'No budgets yet',
              message: 'Set a monthly limit for the whole home, a room, or a category and HomeKeep will track pace and forecast spend from your service history.',
              ctaLabel: 'Create a budget',
              onCta: () => _showBudgetForm(context),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                HomeTheme.screenPadding,
                8,
                HomeTheme.screenPadding,
                104,
              ),
              children: [
                ModuleSummaryCard(
                  eyebrow: 'Forecast next month',
                  value: controller.formatMoney(forecast),
                  subtitle:
                      'Trend-blended from the last three complete months. Rest of year outlook: ${controller.formatMoney(restOfYear)}.',
                  icon: PhosphorIconsRegular.chartLineUp,
                ),
                const ModuleSectionHeader(title: 'Spend history'),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        for (final month in history)
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  controller.formatMoneyCompact(month.amount),
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                                const SizedBox(height: 6),
                                TweenAnimationBuilder<double>(
                                  tween: Tween(
                                    begin: 0,
                                    end: maxHistory <= 0
                                        ? 0.04
                                        : (month.amount / maxHistory).clamp(
                                            0.04,
                                            1.0,
                                          ),
                                  ),
                                  duration: const Duration(milliseconds: 650),
                                  curve: Curves.easeOutCubic,
                                  builder: (context, v, _) => Container(
                                    height: 72 * v,
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: HomeColors.brass,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '${month.month.month}/${month.month.year % 100}',
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                const ModuleSectionHeader(title: 'Budgets'),
                for (var i = 0; i < statuses.length; i++)
                  _budgetCard(context, controller, statuses[i], i),
              ],
            ),
    );
  }

  Widget _budgetCard(
    BuildContext context,
    HomeKeepController controller,
    BudgetStatus status,
    int index,
  ) {
    final budget = status.budget;
    final roomName = controller.roomById(budget.roomId)?.name;
    final scopeText = budget.scope == BudgetScope.room
        ? (roomName ?? 'Room')
        : budget.scopeLabel;
    final color = switch (status.health) {
      BudgetHealth.over => HomeColors.rustText(context),
      BudgetHealth.nearLimit => HomeColors.brassText(context),
      BudgetHealth.under => HomeColors.mossText(context),
    };
    return ModuleListCard(
      index: index,
      icon: PhosphorIconsRegular.currencyDollar,
      title: budget.name,
      subtitle:
          '$scopeText · ${controller.formatMoney(status.spentThisMonth)} of ${controller.formatMoney(budget.monthlyLimit)} · pace forecast ${controller.formatMoney(status.forecastThisMonth)}',
      pill: StatusPill(
        label:
            '${status.health.label} · ${(status.utilization * 100).round()}%',
        color: color,
      ),
      onEdit: () => _showBudgetForm(context, existing: budget),
      onDelete: () async {
        final ok = await confirmModuleDelete(
          context,
          title: 'Delete budget?',
          message: '"${budget.name}" will be removed. Spend history is kept.',
        );
        if (ok) await controller.deleteBudget(budget.id);
      },
    );
  }

  Future<void> _showBudgetForm(
    BuildContext context, {
    BudgetRecord? existing,
  }) async {
    final controller = HomeKeepScope.of(context);
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final limitCtrl = TextEditingController(
      text: existing == null ? '' : existing.monthlyLimit.toStringAsFixed(0),
    );
    final notesCtrl = TextEditingController(text: existing?.notes ?? '');
    var scope = existing?.scope ?? BudgetScope.home;
    int? roomId =
        existing?.roomId ??
        (controller.rooms.isEmpty ? null : controller.rooms.first.id);
    var category = existing?.category ?? ItemCategory.appliance;

    await showModuleFormSheet(
      context,
      title: existing == null ? 'New budget' : 'Edit budget',
      builder: (context, setSheetState) => Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ModuleTextField(
              controller: nameCtrl,
              label: 'Budget name',
              prefixIcon: PhosphorIconsRegular.tag,
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Name is required' : null,
            ),
            ModuleChoiceChips<BudgetScope>(
              options: BudgetScope.values,
              selected: scope,
              labelOf: (s) => s.label,
              onChanged: (s) => setSheetState(() => scope = s),
            ),
            if (scope == BudgetScope.room)
              if (controller.rooms.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(bottom: 14),
                  child: Text('Add a room first to scope a budget to it.'),
                )
              else
                ModuleChoiceChips<int>(
                  options: [for (final r in controller.rooms) r.id],
                  selected: roomId ?? controller.rooms.first.id,
                  labelOf: (id) => controller.roomById(id)?.name ?? 'Room',
                  onChanged: (id) => setSheetState(() => roomId = id),
                ),
            if (scope == BudgetScope.category)
              ModuleChoiceChips<ItemCategory>(
                options: ItemCategory.values,
                selected: category,
                labelOf: (c) => c.label,
                onChanged: (c) => setSheetState(() => category = c),
              ),
            ModuleTextField(
              controller: limitCtrl,
              label: 'Monthly limit',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              prefixIcon: PhosphorIconsRegular.currencyDollar,
              validator: (v) {
                final parsed = double.tryParse(v ?? '');
                if (parsed == null || parsed <= 0) {
                  return 'Enter a positive amount';
                }
                return null;
              },
            ),
            ModuleTextField(
              controller: notesCtrl,
              label: 'Notes (optional)',
              maxLines: 2,
            ),
          ],
        ),
      ),
      onSave: () async {
        if (!(formKey.currentState?.validate() ?? false)) return false;
        if (scope == BudgetScope.room && roomId == null) return false;
        final draft = BudgetDraft(
          name: nameCtrl.text,
          scope: scope,
          roomId: roomId,
          category: category,
          monthlyLimit: double.parse(limitCtrl.text),
          notes: notesCtrl.text,
        );
        if (existing == null) {
          await controller.createBudget(draft);
        } else {
          await controller.updateBudget(existing.id, draft);
        }
        return true;
      },
    );
  }
}
