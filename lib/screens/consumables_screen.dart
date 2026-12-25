import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/consumable_repository.dart';
import '../domain/logic/consumable_calculator.dart';
import '../domain/models/consumable.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/empty_state.dart';
import '../widgets/home_illustrations.dart';
import '../widgets/module_widgets.dart';
import '../widgets/phosphor_shim.dart';

/// Consumables and spares inventory with low-stock alerts.
class ConsumablesScreen extends StatefulWidget {
  const ConsumablesScreen({super.key});

  @override
  State<ConsumablesScreen> createState() => _ConsumablesScreenState();
}

class _ConsumablesScreenState extends State<ConsumablesScreen> {
  String _query = '';
  ConsumableCategory? _category;
  bool _lowOnly = false;

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    var items = ConsumableCalculator.sorted(controller.consumables);
    items = ConsumableCalculator.filterByCategory(items, _category);
    items = ConsumableCalculator.search(items, _query);
    if (_lowOnly) items = items.where((i) => i.isLowStock).toList();
    final expiring = ConsumableCalculator.expiringWithin(
      controller.consumables,
      now: controller.now,
    );

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('Consumables & spares'),
        actions: [
          IconButton(
            tooltip: 'Copy restock list',
            icon: const PhosphorIcon(PhosphorIconsRegular.copy, size: 21),
            onPressed: controller.lowStockCount == 0
                ? null
                : () async {
                    await Clipboard.setData(
                      ClipboardData(
                        text: ConsumableCalculator.shoppingListText(
                          controller.consumables,
                        ),
                      ),
                    );
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Restock list copied.')),
                    );
                  },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showForm(context),
        icon: const PhosphorIcon(PhosphorIconsBold.plus, size: 20),
        label: const Text('Item'),
      ),
      body: controller.consumables.isEmpty
          ? EmptyState(
              kind: HomeIllustrationKind.emptyItems,
              title: 'No consumables tracked',
              message: 'Track filters, bulbs, batteries, and spares with quantities and reorder thresholds so you never run out mid-job.',
              ctaLabel: 'Add a consumable',
              onCta: () => _showForm(context),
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
                  eyebrow: 'Stock health',
                  value: '${controller.lowStockCount} low',
                  subtitle:
                      'Stock value ${controller.formatMoney(ConsumableCalculator.totalStockValue(controller.consumables))} · restock estimate ${controller.formatMoney(ConsumableCalculator.restockCost(controller.consumables))}${expiring.isEmpty ? '' : ' · ${expiring.length} expiring within 30 days'}',
                  icon: PhosphorIconsRegular.archive,
                ),
                const SizedBox(height: 14),
                TextField(
                  decoration: const InputDecoration(
                    hintText: 'Search consumables',
                    prefixIcon: PhosphorIcon(
                      PhosphorIconsRegular.magnifyingGlass,
                      size: 20,
                    ),
                  ),
                  onChanged: (v) => setState(() => _query = v),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ChoiceChip(
                      label: const Text('All'),
                      selected: _category == null && !_lowOnly,
                      onSelected: (_) => setState(() {
                        _category = null;
                        _lowOnly = false;
                      }),
                    ),
                    ChoiceChip(
                      label: Text('Low stock (${controller.lowStockCount})'),
                      selected: _lowOnly,
                      onSelected: (v) => setState(() => _lowOnly = v),
                    ),
                    for (final category in ConsumableCategory.values)
                      ChoiceChip(
                        label: Text(category.label),
                        selected: _category == category,
                        onSelected: (_) => setState(() => _category = category),
                      ),
                  ],
                ),
                const ModuleSectionHeader(title: 'Inventory'),
                if (items.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Text(
                      'Nothing matches this filter.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                for (var i = 0; i < items.length; i++)
                  _itemCard(context, controller, items[i], i),
              ],
            ),
    );
  }

  Widget _itemCard(
    BuildContext context,
    HomeKeepController controller,
    ConsumableRecord item,
    int index,
  ) {
    final health = ConsumableCalculator.healthOf(item);
    final color = switch (health) {
      StockHealth.out => HomeColors.rustText(context),
      StockHealth.low => HomeColors.brassText(context),
      StockHealth.ok => HomeColors.mossText(context),
    };
    final roomName = controller.roomById(item.roomId)?.name;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${item.category.label}${roomName == null ? '' : ' · $roomName'} · reorder at ${item.reorderThreshold} ${item.unit}${item.expiryDate == null ? '' : ' · expires ${item.expiryDate!.year}-${item.expiryDate!.month.toString().padLeft(2, '0')}-${item.expiryDate!.day.toString().padLeft(2, '0')}'}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 7),
                  StatusPill(label: health.label, color: color),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Use one',
              icon: const PhosphorIcon(PhosphorIconsRegular.minus, size: 19),
              onPressed: () => controller.adjustConsumableQuantity(item.id, -1),
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Text(
                '${item.quantity % 1 == 0 ? item.quantity.toInt() : item.quantity} ${item.unit}',
                key: ValueKey(item.quantity),
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            IconButton(
              tooltip: 'Add one',
              icon: const PhosphorIcon(PhosphorIconsRegular.plus, size: 19),
              onPressed: () => controller.adjustConsumableQuantity(item.id, 1),
            ),
            IconButton(
              tooltip: 'Edit',
              icon: const PhosphorIcon(
                PhosphorIconsRegular.pencilSimple,
                size: 18,
              ),
              onPressed: () => _showForm(context, existing: item),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showForm(
    BuildContext context, {
    ConsumableRecord? existing,
  }) async {
    final controller = HomeKeepScope.of(context);
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final qtyCtrl = TextEditingController(
      text: existing?.quantity.toString() ?? '1',
    );
    final unitCtrl = TextEditingController(text: existing?.unit ?? 'pcs');
    final thresholdCtrl = TextEditingController(
      text: existing?.reorderThreshold.toString() ?? '1',
    );
    final costCtrl = TextEditingController(
      text: existing?.unitCost?.toString() ?? '',
    );
    final notesCtrl = TextEditingController(text: existing?.notes ?? '');
    var category = existing?.category ?? ConsumableCategory.general;
    int? roomId = existing?.roomId;
    var expiry = existing?.expiryDate;

    await showModuleFormSheet(
      context,
      title: existing == null ? 'New consumable' : 'Edit consumable',
      builder: (context, setSheetState) => Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ModuleTextField(
              controller: nameCtrl,
              label: 'Name',
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Name is required' : null,
            ),
            ModuleChoiceChips<ConsumableCategory>(
              options: ConsumableCategory.values,
              selected: category,
              labelOf: (c) => c.label,
              onChanged: (c) => setSheetState(() => category = c),
            ),
            if (controller.rooms.isNotEmpty)
              DropdownButtonFormField<int?>(
                initialValue: roomId,
                decoration: const InputDecoration(
                  labelText: 'Stored in (optional)',
                ),
                items: [
                  const DropdownMenuItem(value: null, child: Text('Anywhere')),
                  for (final room in controller.rooms)
                    DropdownMenuItem(value: room.id, child: Text(room.name)),
                ],
                onChanged: (v) => setSheetState(() => roomId = v),
              ),
            const SizedBox(height: 14),
            ModuleTextField(
              controller: qtyCtrl,
              label: 'Quantity',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: _number,
            ),
            ModuleTextField(controller: unitCtrl, label: 'Unit'),
            ModuleTextField(
              controller: thresholdCtrl,
              label: 'Reorder at or below',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: _number,
            ),
            ModuleTextField(
              controller: costCtrl,
              label: 'Unit cost (optional)',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: _optionalNumber,
            ),
            ModuleDateField(
              label: 'Expiry date',
              value: expiry,
              onChanged: (d) => setSheetState(() => expiry = d),
            ),
            ModuleTextField(
              controller: notesCtrl,
              label: 'Notes (optional)',
              maxLines: 2,
            ),
            if (existing != null)
              TextButton.icon(
                onPressed: () async {
                  final ok = await confirmModuleDelete(
                    context,
                    title: 'Delete consumable?',
                    message: '"${existing.name}" will be removed.',
                  );
                  if (ok) {
                    await controller.deleteConsumable(existing.id);
                    if (context.mounted) Navigator.of(context).pop();
                  }
                },
                icon: const PhosphorIcon(PhosphorIconsRegular.trash, size: 18),
                label: const Text('Delete consumable'),
              ),
          ],
        ),
      ),
      onSave: () async {
        if (!(formKey.currentState?.validate() ?? false)) return false;
        final draft = ConsumableDraft(
          name: nameCtrl.text,
          category: category,
          roomId: roomId,
          quantity: double.parse(qtyCtrl.text),
          unit: unitCtrl.text,
          reorderThreshold: double.parse(thresholdCtrl.text),
          unitCost: double.tryParse(costCtrl.text),
          expiryDate: expiry,
          notes: notesCtrl.text,
        );
        if (existing == null) {
          await controller.createConsumable(draft);
        } else {
          await controller.updateConsumable(existing.id, draft);
        }
        return true;
      },
    );
  }

  static String? _number(String? v) =>
      double.tryParse(v ?? '') == null ? 'Enter a number' : null;

  static String? _optionalNumber(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    return double.tryParse(v) == null ? 'Enter a number' : null;
  }
}
