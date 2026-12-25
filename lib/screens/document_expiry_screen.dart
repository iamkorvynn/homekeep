import 'package:material_ui/material_ui.dart';

import '../data/document_expiry_repository.dart';
import '../domain/logic/document_expiry_calculator.dart';
import '../domain/models/expiring_document.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/empty_state.dart';
import '../widgets/home_illustrations.dart';
import '../widgets/module_widgets.dart';
import '../widgets/phosphor_shim.dart';

/// Document expiry tracker: insurance, permits, certificates, contracts.
class DocumentExpiryScreen extends StatelessWidget {
  const DocumentExpiryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final grouped = DocumentExpiryCalculator.groupByStatus(
      controller.expiringDocuments,
      controller.now,
    );
    final next = DocumentExpiryCalculator.nextToExpire(
      controller.expiringDocuments,
      controller.now,
    );

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('Document expiry'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showForm(context),
        icon: const PhosphorIcon(PhosphorIconsBold.plus, size: 20),
        label: const Text('Document'),
      ),
      body: controller.expiringDocuments.isEmpty
          ? EmptyState(
              kind: HomeIllustrationKind.emptyHistory,
              title: 'No documents tracked',
              message: 'Track insurance, permits, certificates, and contracts with expiry dates and reminder windows so renewals never surprise you.',
              ctaLabel: 'Add a document',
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
                  eyebrow: 'Next expiry',
                  value: next == null
                      ? 'None upcoming'
                      : '${next.title} · ${DocumentExpiryCalculator.daysUntilExpiry(next, controller.now)} days',
                  subtitle:
                      '${controller.documentAttentionCount} documents need attention of ${controller.expiringDocuments.length} tracked',
                  icon: PhosphorIconsRegular.fileText,
                ),
                for (final status in ExpiryStatus.values)
                  if (grouped[status]!.isNotEmpty) ...[
                    ModuleSectionHeader(title: status.label),
                    for (var i = 0; i < grouped[status]!.length; i++)
                      _docCard(context, controller, grouped[status]![i], i),
                  ],
              ],
            ),
    );
  }

  Widget _docCard(
    BuildContext context,
    HomeKeepController controller,
    ExpiringDocumentRecord doc,
    int index,
  ) {
    final status = DocumentExpiryCalculator.statusOf(doc, controller.now);
    final days = DocumentExpiryCalculator.daysUntilExpiry(doc, controller.now);
    final color = switch (status) {
      ExpiryStatus.expired => HomeColors.rustText(context),
      ExpiryStatus.expiringSoon => HomeColors.brassText(context),
      ExpiryStatus.active => HomeColors.mossText(context),
    };
    final itemName = controller.itemById(doc.itemId)?.name;
    final fraction = DocumentExpiryCalculator.validityRemainingFraction(
      doc,
      controller.now,
    );
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doc.title,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${doc.docType.label}${itemName == null ? '' : ' · $itemName'} · expires ${doc.expiresAt.year}-${doc.expiresAt.month.toString().padLeft(2, '0')}-${doc.expiresAt.day.toString().padLeft(2, '0')} · remind ${doc.reminderDays} days before',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                StatusPill(
                  label: days < 0
                      ? 'Expired ${-days}d ago'
                      : days == 0
                      ? 'Expires today'
                      : '$days days left',
                  color: color,
                ),
              ],
            ),
            if (fraction != null) ...[
              const SizedBox(height: 10),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: fraction),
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
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: controller.now.add(
                        const Duration(days: 365),
                      ),
                      firstDate: controller.now,
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      await controller.renewExpiringDocument(doc.id, picked);
                    }
                  },
                  icon: const PhosphorIcon(
                    PhosphorIconsRegular.arrowCounterClockwise,
                    size: 16,
                  ),
                  label: const Text('Renew'),
                ),
                IconButton(
                  tooltip: 'Edit',
                  icon: const PhosphorIcon(
                    PhosphorIconsRegular.pencilSimple,
                    size: 18,
                  ),
                  onPressed: () => _showForm(context, existing: doc),
                ),
                IconButton(
                  tooltip: 'Delete',
                  icon: const PhosphorIcon(
                    PhosphorIconsRegular.trash,
                    size: 18,
                  ),
                  onPressed: () async {
                    final ok = await confirmModuleDelete(
                      context,
                      title: 'Delete document?',
                      message: '"${doc.title}" will be removed.',
                    );
                    if (ok) await controller.deleteExpiringDocument(doc.id);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showForm(
    BuildContext context, {
    ExpiringDocumentRecord? existing,
  }) async {
    final controller = HomeKeepScope.of(context);
    final formKey = GlobalKey<FormState>();
    final titleCtrl = TextEditingController(text: existing?.title ?? '');
    final reminderCtrl = TextEditingController(
      text: (existing?.reminderDays ?? 30).toString(),
    );
    final notesCtrl = TextEditingController(text: existing?.notes ?? '');
    var type = existing?.docType ?? ExpiringDocType.insurance;
    int? itemId = existing?.itemId;
    var issuedAt = existing?.issuedAt;
    var expiresAt =
        existing?.expiresAt ?? controller.now.add(const Duration(days: 365));

    await showModuleFormSheet(
      context,
      title: existing == null ? 'New document' : 'Edit document',
      builder: (context, setSheetState) => Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ModuleTextField(
              controller: titleCtrl,
              label: 'Document title',
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Title is required' : null,
            ),
            ModuleChoiceChips<ExpiringDocType>(
              options: ExpiringDocType.values,
              selected: type,
              labelOf: (t) => t.label,
              onChanged: (t) => setSheetState(() => type = t),
            ),
            if (controller.items.isNotEmpty)
              DropdownButtonFormField<int?>(
                initialValue: itemId,
                decoration: const InputDecoration(
                  labelText: 'Linked item (optional)',
                ),
                items: [
                  const DropdownMenuItem(value: null, child: Text('None')),
                  for (final item in controller.items)
                    DropdownMenuItem(value: item.id, child: Text(item.name)),
                ],
                onChanged: (v) => setSheetState(() => itemId = v),
              ),
            const SizedBox(height: 14),
            ModuleDateField(
              label: 'Issued date',
              value: issuedAt,
              onChanged: (d) => setSheetState(() => issuedAt = d),
            ),
            ModuleDateField(
              label: 'Expiry date',
              value: expiresAt,
              allowClear: false,
              onChanged: (d) => setSheetState(() => expiresAt = d ?? expiresAt),
            ),
            ModuleTextField(
              controller: reminderCtrl,
              label: 'Remind days before expiry',
              keyboardType: TextInputType.number,
              validator: (v) =>
                  int.tryParse(v ?? '') == null ? 'Enter days' : null,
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
        final draft = ExpiringDocumentDraft(
          title: titleCtrl.text,
          docType: type,
          itemId: itemId,
          issuedAt: issuedAt,
          expiresAt: expiresAt,
          reminderDays: int.parse(reminderCtrl.text),
          notes: notesCtrl.text,
        );
        if (existing == null) {
          await controller.createExpiringDocument(draft);
        } else {
          await controller.updateExpiringDocument(existing.id, draft);
        }
        return true;
      },
    );
  }
}
