import 'package:material_ui/material_ui.dart';

import '../data/contractor_repository.dart';
import '../domain/logic/contractor_calculator.dart';
import '../domain/models/contractor.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/empty_state.dart';
import '../widgets/home_illustrations.dart';
import '../widgets/module_widgets.dart';
import '../widgets/phosphor_shim.dart';

/// Contractor directory with ratings, favourites, and visit history.
class ContractorsScreen extends StatefulWidget {
  const ContractorsScreen({super.key});

  @override
  State<ContractorsScreen> createState() => _ContractorsScreenState();
}

class _ContractorsScreenState extends State<ContractorsScreen> {
  String _query = '';
  ContractorTrade? _trade;

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    var summaries = ContractorCalculator.filterByTrade(
      controller.contractorSummaries,
      _trade,
    );
    summaries = ContractorCalculator.search(summaries, _query);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('Contractors'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showContractorForm(context),
        icon: const PhosphorIcon(PhosphorIconsBold.plus, size: 20),
        label: const Text('Contractor'),
      ),
      body: controller.contractors.isEmpty
          ? EmptyState(
              kind: HomeIllustrationKind.emptyRooms,
              title: 'No contractors yet',
              message: 'Keep plumbers, electricians, and other providers here with ratings and a visit history for every job.',
              ctaLabel: 'Add a contractor',
              onCta: () => _showContractorForm(context),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                HomeTheme.screenPadding,
                8,
                HomeTheme.screenPadding,
                104,
              ),
              children: [
                TextField(
                  decoration: const InputDecoration(
                    hintText: 'Search name, trade, phone, email',
                    prefixIcon: PhosphorIcon(
                      PhosphorIconsRegular.magnifyingGlass,
                      size: 20,
                    ),
                  ),
                  onChanged: (v) => setState(() => _query = v),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ChoiceChip(
                        label: const Text('All trades'),
                        selected: _trade == null,
                        onSelected: (_) => setState(() => _trade = null),
                      ),
                      for (final trade in ContractorTrade.values) ...[
                        const SizedBox(width: 8),
                        ChoiceChip(
                          label: Text(trade.label),
                          selected: _trade == trade,
                          onSelected: (_) => setState(() => _trade = trade),
                        ),
                      ],
                    ],
                  ),
                ),
                const ModuleSectionHeader(title: 'Directory'),
                if (summaries.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Text(
                      'No contractors match this search.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                for (var i = 0; i < summaries.length; i++)
                  _contractorCard(context, controller, summaries[i], i),
              ],
            ),
    );
  }

  Widget _contractorCard(
    BuildContext context,
    HomeKeepController controller,
    ContractorSummary summary,
    int index,
  ) {
    final c = summary.contractor;
    final last = summary.lastVisitAt;
    return ModuleListCard(
      index: index,
      icon: PhosphorIconsRegular.toolbox,
      title: c.isFavorite ? '${c.name}  ★' : c.name,
      subtitle:
          '${c.contactLabel}\n${ContractorCalculator.starLabel(summary.effectiveRating)} · ${summary.visitCount} visits · ${controller.formatMoney(summary.totalSpend)} total${last == null ? '' : ' · last ${last.year}-${last.month.toString().padLeft(2, '0')}-${last.day.toString().padLeft(2, '0')}'}',
      onTap: () => Navigator.of(context).push(
        HomePageRoute(
          builder: (_) => ContractorDetailScreen(contractorId: c.id),
        ),
      ),
      onEdit: () => _showContractorForm(context, existing: c),
      onDelete: () async {
        final ok = await confirmModuleDelete(
          context,
          title: 'Delete contractor?',
          message: '"${c.name}" and their visit history will be removed.',
        );
        if (ok) await controller.deleteContractor(c.id);
      },
    );
  }

  Future<void> _showContractorForm(
    BuildContext context, {
    ContractorRecord? existing,
  }) async {
    final controller = HomeKeepScope.of(context);
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final phoneCtrl = TextEditingController(text: existing?.phone ?? '');
    final emailCtrl = TextEditingController(text: existing?.email ?? '');
    final notesCtrl = TextEditingController(text: existing?.notes ?? '');
    var trade = existing?.trade ?? ContractorTrade.general;
    var rating = existing?.rating ?? 0;
    var favorite = existing?.isFavorite ?? false;

    await showModuleFormSheet(
      context,
      title: existing == null ? 'New contractor' : 'Edit contractor',
      builder: (context, setSheetState) => Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ModuleTextField(
              controller: nameCtrl,
              label: 'Name or company',
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Name is required' : null,
            ),
            ModuleChoiceChips<ContractorTrade>(
              options: ContractorTrade.values,
              selected: trade,
              labelOf: (t) => t.label,
              onChanged: (t) => setSheetState(() => trade = t),
            ),
            ModuleTextField(
              controller: phoneCtrl,
              label: 'Phone (optional)',
              keyboardType: TextInputType.phone,
              prefixIcon: PhosphorIconsRegular.bell,
            ),
            ModuleTextField(
              controller: emailCtrl,
              label: 'Email (optional)',
              keyboardType: TextInputType.emailAddress,
            ),
            Row(
              children: [
                const Text('Your rating'),
                const SizedBox(width: 12),
                for (var star = 1; star <= 5; star++)
                  IconButton(
                    tooltip: '$star stars',
                    icon: PhosphorIcon(
                      star <= rating
                          ? PhosphorIconsFill.star
                          : PhosphorIconsRegular.star,
                      size: 24,
                      color: HomeColors.brassText(context),
                    ),
                    onPressed: () =>
                        setSheetState(() => rating = rating == star ? 0 : star),
                  ),
              ],
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Favourite'),
              value: favorite,
              onChanged: (v) => setSheetState(() => favorite = v),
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
        final draft = ContractorDraft(
          name: nameCtrl.text,
          trade: trade,
          phone: phoneCtrl.text,
          email: emailCtrl.text,
          rating: rating,
          isFavorite: favorite,
          notes: notesCtrl.text,
        );
        if (existing == null) {
          await controller.createContractor(draft);
        } else {
          await controller.updateContractor(existing.id, draft);
        }
        return true;
      },
    );
  }
}

/// Visit history for one contractor with log-visit action.
class ContractorDetailScreen extends StatelessWidget {
  const ContractorDetailScreen({super.key, required this.contractorId});

  final int contractorId;

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final matches = controller.contractors
        .where((c) => c.id == contractorId)
        .toList();
    if (matches.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Contractor')),
        body: const ModuleError(message: 'This contractor no longer exists.'),
      );
    }
    final contractor = matches.first;
    final summary = ContractorCalculator.summarize(
      contractor,
      controller.contractorVisits,
    );
    final visits = ContractorCalculator.visitsFor(
      contractorId,
      controller.contractorVisits,
    );

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: Text(contractor.name),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showVisitForm(context, controller),
        icon: const PhosphorIcon(PhosphorIconsBold.plus, size: 20),
        label: const Text('Log visit'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          HomeTheme.screenPadding,
          8,
          HomeTheme.screenPadding,
          104,
        ),
        children: [
          ModuleSummaryCard(
            eyebrow: contractor.trade.label,
            value: ContractorCalculator.starLabel(summary.effectiveRating),
            subtitle:
                '${summary.visitCount} visits · ${controller.formatMoney(summary.totalSpend)} total spend${contractor.phone == null ? '' : ' · ${contractor.phone}'}',
            icon: PhosphorIconsRegular.toolbox,
          ),
          const ModuleSectionHeader(title: 'Visit history'),
          if (visits.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Text(
                'No visits logged yet. Log the first job to start the history.',
                textAlign: TextAlign.center,
              ),
            ),
          for (var i = 0; i < visits.length; i++)
            ModuleListCard(
              index: i,
              icon: PhosphorIconsRegular.calendarCheck,
              title: visits[i].title,
              subtitle:
                  '${visits[i].visitedAt.year}-${visits[i].visitedAt.month.toString().padLeft(2, '0')}-${visits[i].visitedAt.day.toString().padLeft(2, '0')}${visits[i].cost == null ? '' : ' · ${controller.formatMoney(visits[i].cost!)}'}${visits[i].rating == null ? '' : ' · ${ContractorCalculator.starLabel(visits[i].rating!.toDouble())}'}${visits[i].notes == null ? '' : '\n${visits[i].notes}'}',
              onDelete: () async {
                final ok = await confirmModuleDelete(
                  context,
                  title: 'Delete visit?',
                  message: '"${visits[i].title}" will be removed.',
                );
                if (ok) await controller.deleteContractorVisit(visits[i].id);
              },
            ),
        ],
      ),
    );
  }

  Future<void> _showVisitForm(
    BuildContext context,
    HomeKeepController controller,
  ) async {
    final formKey = GlobalKey<FormState>();
    final titleCtrl = TextEditingController();
    final costCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
    var visitedAt = controller.now;
    int? rating;
    int? itemId;

    await showModuleFormSheet(
      context,
      title: 'Log visit',
      builder: (context, setSheetState) => Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ModuleTextField(
              controller: titleCtrl,
              label: 'What was done?',
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Title is required' : null,
            ),
            ModuleDateField(
              label: 'Visit date',
              value: visitedAt,
              allowClear: false,
              onChanged: (d) => setSheetState(() => visitedAt = d ?? visitedAt),
            ),
            if (controller.activeItems.isNotEmpty)
              DropdownButtonFormField<int?>(
                initialValue: itemId,
                decoration: const InputDecoration(labelText: 'Item (optional)'),
                items: [
                  const DropdownMenuItem(value: null, child: Text('None')),
                  for (final item in controller.activeItems)
                    DropdownMenuItem(value: item.id, child: Text(item.name)),
                ],
                onChanged: (v) => setSheetState(() => itemId = v),
              ),
            const SizedBox(height: 14),
            ModuleTextField(
              controller: costCtrl,
              label: 'Cost (optional)',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? null
                  : (double.tryParse(v) == null ? 'Enter a number' : null),
            ),
            Row(
              children: [
                const Text('Visit rating'),
                const SizedBox(width: 12),
                for (var star = 1; star <= 5; star++)
                  IconButton(
                    tooltip: '$star stars',
                    icon: PhosphorIcon(
                      (rating ?? 0) >= star
                          ? PhosphorIconsFill.star
                          : PhosphorIconsRegular.star,
                      size: 24,
                      color: HomeColors.brassText(context),
                    ),
                    onPressed: () => setSheetState(
                      () => rating = rating == star ? null : star,
                    ),
                  ),
              ],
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
        await controller.createContractorVisit(
          ContractorVisitDraft(
            contractorId: contractorId,
            itemId: itemId,
            title: titleCtrl.text,
            visitedAt: visitedAt,
            cost: double.tryParse(costCtrl.text),
            rating: rating,
            notes: notesCtrl.text,
          ),
        );
        return true;
      },
    );
  }
}
