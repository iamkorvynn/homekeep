import 'package:material_ui/material_ui.dart';

import '../data/claim_repository.dart';
import '../domain/logic/claim_calculator.dart';
import '../domain/models/warranty_claim.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/empty_state.dart';
import '../widgets/home_illustrations.dart';
import '../widgets/module_widgets.dart';
import '../widgets/phosphor_shim.dart';

/// Warranty claim tracker grouped by lifecycle status.
class ClaimsScreen extends StatelessWidget {
  const ClaimsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final views = controller.claimViews;
    final grouped = ClaimCalculator.groupByStatus(views);
    final stale = ClaimCalculator.staleOpenClaims(
      controller.claims,
      now: controller.now,
    );
    final approval = ClaimCalculator.approvalRate(controller.claims);
    final recovery = ClaimCalculator.recoveryRatio(controller.claims);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('Warranty claims'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: controller.items.isEmpty
            ? null
            : () => _showClaimForm(context),
        icon: const PhosphorIcon(PhosphorIconsBold.plus, size: 20),
        label: const Text('Claim'),
      ),
      body: views.isEmpty
          ? EmptyState(
              kind: HomeIllustrationKind.emptyWarranties,
              title: 'No claims filed',
              message: controller.items.isEmpty
                  ? 'Add an item first, then track warranty claims against it from draft to resolution.'
                  : 'Track a warranty claim from draft through review to approval, with amounts claimed and recovered.',
              ctaLabel: controller.items.isEmpty ? null : 'File a claim',
              onCta: controller.items.isEmpty
                  ? null
                  : () => _showClaimForm(context),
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
                  eyebrow: 'Recovered so far',
                  value: controller.formatMoney(
                    ClaimCalculator.totalApproved(controller.claims),
                  ),
                  subtitle:
                      '${controller.openClaimCount} open · claimed ${controller.formatMoney(ClaimCalculator.totalClaimed(controller.claims))}${approval == null ? '' : ' · ${(approval * 100).round()}% approval'}${recovery == null ? '' : ' · ${(recovery * 100).round()}% recovered'}',
                  icon: PhosphorIconsRegular.shieldCheck,
                ),
                if (stale.isNotEmpty) ...[
                  const ModuleSectionHeader(title: 'Needs follow-up'),
                  for (final claim in stale)
                    ModuleListCard(
                      icon: PhosphorIconsRegular.warningCircle,
                      title: claim.title,
                      subtitle:
                          'Open ${ClaimCalculator.ageDays(claim, controller.now)} days · ${claim.status.label}',
                      pill: StatusPill(
                        label: 'Follow up',
                        color: HomeColors.rustText(context),
                      ),
                    ),
                ],
                for (final status in ClaimStatus.values)
                  if (grouped[status]!.isNotEmpty) ...[
                    ModuleSectionHeader(title: status.label),
                    for (var i = 0; i < grouped[status]!.length; i++)
                      _claimCard(context, controller, grouped[status]![i], i),
                  ],
              ],
            ),
    );
  }

  Widget _claimCard(
    BuildContext context,
    HomeKeepController controller,
    ClaimView view,
    int index,
  ) {
    final claim = view.claim;
    final color = switch (claim.status) {
      ClaimStatus.approved ||
      ClaimStatus.resolved => HomeColors.mossText(context),
      ClaimStatus.denied => HomeColors.rustText(context),
      _ => HomeColors.brassText(context),
    };
    return ModuleListCard(
      index: index,
      icon: PhosphorIconsRegular.shieldWarning,
      title: claim.title,
      subtitle:
          '${view.item?.name ?? 'Item'}${claim.claimNumber == null ? '' : ' · #${claim.claimNumber}'} · ${ClaimCalculator.ageDays(claim, controller.now)} days${claim.amountClaimed == null ? '' : ' · claimed ${controller.formatMoney(claim.amountClaimed!)}'}${claim.amountApproved == null ? '' : ' · approved ${controller.formatMoney(claim.amountApproved!)}'}',
      pill: StatusPill(label: claim.status.label, color: color),
      onTap: () => _showStatusSheet(context, controller, claim),
      onEdit: () => _showClaimForm(context, existing: claim),
      onDelete: () async {
        final ok = await confirmModuleDelete(
          context,
          title: 'Delete claim?',
          message: '"${claim.title}" will be removed.',
        );
        if (ok) await controller.deleteWarrantyClaim(claim.id);
      },
    );
  }

  Future<void> _showStatusSheet(
    BuildContext context,
    HomeKeepController controller,
    WarrantyClaimRecord claim,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Move claim to…',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            for (final status in ClaimStatus.values)
              ListTile(
                leading: PhosphorIcon(
                  status == claim.status
                      ? PhosphorIconsFill.checkCircle
                      : PhosphorIconsRegular.circleDashed,
                  size: 22,
                ),
                title: Text(status.label),
                onTap: () async {
                  await controller.advanceClaimStatus(claim.id, status);
                  if (sheetContext.mounted) Navigator.of(sheetContext).pop();
                },
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _showClaimForm(
    BuildContext context, {
    WarrantyClaimRecord? existing,
  }) async {
    final controller = HomeKeepScope.of(context);
    final formKey = GlobalKey<FormState>();
    final titleCtrl = TextEditingController(text: existing?.title ?? '');
    final numberCtrl = TextEditingController(text: existing?.claimNumber ?? '');
    final claimedCtrl = TextEditingController(
      text: existing?.amountClaimed?.toStringAsFixed(0) ?? '',
    );
    final approvedCtrl = TextEditingController(
      text: existing?.amountApproved?.toStringAsFixed(0) ?? '',
    );
    final notesCtrl = TextEditingController(text: existing?.notes ?? '');
    var itemId = existing?.itemId ?? controller.items.first.id;
    var status = existing?.status ?? ClaimStatus.draft;
    var filedAt = existing?.filedAt;

    await showModuleFormSheet(
      context,
      title: existing == null ? 'New claim' : 'Edit claim',
      builder: (context, setSheetState) => Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<int>(
              initialValue: itemId,
              decoration: const InputDecoration(labelText: 'Item'),
              items: [
                for (final item in controller.items)
                  DropdownMenuItem(value: item.id, child: Text(item.name)),
              ],
              onChanged: (v) => setSheetState(() => itemId = v ?? itemId),
            ),
            const SizedBox(height: 14),
            ModuleTextField(
              controller: titleCtrl,
              label: 'Claim title',
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Title is required' : null,
            ),
            ModuleChoiceChips<ClaimStatus>(
              options: ClaimStatus.values,
              selected: status,
              labelOf: (s) => s.label,
              onChanged: (s) => setSheetState(() => status = s),
            ),
            ModuleTextField(
              controller: numberCtrl,
              label: 'Claim number (optional)',
            ),
            ModuleDateField(
              label: 'Filed date',
              value: filedAt,
              onChanged: (d) => setSheetState(() => filedAt = d),
            ),
            ModuleTextField(
              controller: claimedCtrl,
              label: 'Amount claimed (optional)',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: _optionalNumber,
            ),
            ModuleTextField(
              controller: approvedCtrl,
              label: 'Amount approved (optional)',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: _optionalNumber,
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
        final draft = WarrantyClaimDraft(
          itemId: itemId,
          title: titleCtrl.text,
          status: status,
          claimNumber: numberCtrl.text,
          filedAt: filedAt,
          resolvedAt: status.isClosed ? controller.now : null,
          amountClaimed: double.tryParse(claimedCtrl.text),
          amountApproved: double.tryParse(approvedCtrl.text),
          notes: notesCtrl.text,
        );
        if (existing == null) {
          await controller.createWarrantyClaim(draft);
        } else {
          await controller.updateWarrantyClaim(existing.id, draft);
        }
        return true;
      },
    );
  }

  static String? _optionalNumber(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    return double.tryParse(v) == null ? 'Enter a number' : null;
  }
}
