import 'package:material_ui/material_ui.dart';

import '../data/safety_repository.dart';
import '../domain/logic/safety_calculator.dart';
import '../domain/models/safety_check.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/empty_state.dart';
import '../widgets/home_illustrations.dart';
import '../widgets/module_widgets.dart';
import '../widgets/phosphor_shim.dart';

/// Safety device test schedules: smoke/CO alarms, extinguishers, first aid.
class SafetyScreen extends StatelessWidget {
  const SafetyScreen({super.key});

  PhosphorIconData _iconFor(SafetyType type) {
    switch (type) {
      case SafetyType.smoke:
        return PhosphorIconsRegular.fire;
      case SafetyType.carbonMonoxide:
        return PhosphorIconsRegular.warningCircle;
      case SafetyType.extinguisher:
        return PhosphorIconsRegular.flame;
      case SafetyType.firstAid:
        return PhosphorIconsRegular.firstAidKit;
      case SafetyType.emergencyLight:
        return PhosphorIconsRegular.lightbulb;
      case SafetyType.other:
        return PhosphorIconsRegular.shieldCheck;
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final checks = SafetyCalculator.sortedByUrgency(
      controller.safetyChecks,
      now: controller.now,
    );
    final compliance = SafetyCalculator.complianceRate(
      controller.safetyChecks,
      now: controller.now,
    );

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('Safety checks'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showForm(context),
        icon: const PhosphorIcon(PhosphorIconsBold.plus, size: 20),
        label: const Text('Device'),
      ),
      body: checks.isEmpty
          ? EmptyState(
              kind: HomeIllustrationKind.emptyWarranties,
              title: 'No safety devices tracked',
              message: 'Add smoke and CO alarms, extinguishers, and first-aid kits with test intervals and expiry dates to stay compliant.',
              ctaLabel: 'Add a device',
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
                  eyebrow: 'Safety compliance',
                  value: compliance == null
                      ? '—'
                      : '${(compliance * 100).round()}% OK',
                  subtitle:
                      '${controller.safetyAttentionCount} of ${checks.length} devices need attention',
                  icon: PhosphorIconsRegular.shieldCheck,
                  progress: compliance,
                ),
                const ModuleSectionHeader(title: 'Devices by urgency'),
                for (var i = 0; i < checks.length; i++)
                  _checkCard(context, controller, checks[i], i),
              ],
            ),
    );
  }

  Widget _checkCard(
    BuildContext context,
    HomeKeepController controller,
    SafetyCheckRecord check,
    int index,
  ) {
    final status = SafetyCalculator.statusOf(check, now: controller.now);
    final color = switch (status) {
      SafetyStatus.ok => HomeColors.mossText(context),
      SafetyStatus.dueSoon => HomeColors.brassText(context),
      _ => HomeColors.rustText(context),
    };
    final dueIn = SafetyCalculator.daysUntilDue(check, controller.now);
    final expiryIn = SafetyCalculator.daysUntilExpiry(check, controller.now);
    final roomName = controller.roomById(check.roomId)?.name;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: HomeColors.brassSoft,
                shape: BoxShape.circle,
              ),
              child: PhosphorIcon(
                _iconFor(check.safetyType),
                size: 22,
                color: HomeColors.brassDeep,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    check.name,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${check.safetyType.label}${roomName == null ? '' : ' · $roomName'} · test every ${check.intervalDays} days${dueIn == null
                        ? ' · never tested'
                        : dueIn < 0
                        ? ' · ${-dueIn} days overdue'
                        : ' · due in $dueIn days'}${expiryIn == null
                        ? ''
                        : expiryIn < 0
                        ? ' · expired ${-expiryIn} days ago'
                        : ' · expires in $expiryIn days'}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 7),
                  StatusPill(label: status.label, color: color),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Mark tested today',
              icon: const PhosphorIcon(
                PhosphorIconsRegular.checkCircle,
                size: 22,
              ),
              onPressed: () async {
                await controller.markSafetyChecked(check.id);
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${check.name} marked tested.')),
                );
              },
            ),
            IconButton(
              tooltip: 'Edit',
              icon: const PhosphorIcon(
                PhosphorIconsRegular.pencilSimple,
                size: 18,
              ),
              onPressed: () => _showForm(context, existing: check),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showForm(
    BuildContext context, {
    SafetyCheckRecord? existing,
  }) async {
    final controller = HomeKeepScope.of(context);
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final intervalCtrl = TextEditingController(
      text: (existing?.intervalDays ?? SafetyType.smoke.defaultIntervalDays)
          .toString(),
    );
    final notesCtrl = TextEditingController(text: existing?.notes ?? '');
    var type = existing?.safetyType ?? SafetyType.smoke;
    int? roomId = existing?.roomId;
    var installedAt = existing?.installedAt;
    var expiresAt = existing?.expiresAt;
    var lastCheckedAt = existing?.lastCheckedAt;

    await showModuleFormSheet(
      context,
      title: existing == null ? 'New safety device' : 'Edit safety device',
      builder: (context, setSheetState) => Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ModuleTextField(
              controller: nameCtrl,
              label: 'Device name',
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Name is required' : null,
            ),
            ModuleChoiceChips<SafetyType>(
              options: SafetyType.values,
              selected: type,
              labelOf: (t) => t.label,
              onChanged: (t) => setSheetState(() {
                type = t;
                if (existing == null) {
                  intervalCtrl.text = t.defaultIntervalDays.toString();
                }
              }),
            ),
            if (controller.rooms.isNotEmpty)
              DropdownButtonFormField<int?>(
                initialValue: roomId,
                decoration: const InputDecoration(labelText: 'Room (optional)'),
                items: [
                  const DropdownMenuItem(value: null, child: Text('Anywhere')),
                  for (final room in controller.rooms)
                    DropdownMenuItem(value: room.id, child: Text(room.name)),
                ],
                onChanged: (v) => setSheetState(() => roomId = v),
              ),
            const SizedBox(height: 14),
            ModuleTextField(
              controller: intervalCtrl,
              label: 'Test interval (days)',
              keyboardType: TextInputType.number,
              validator: (v) {
                final parsed = int.tryParse(v ?? '');
                return (parsed == null || parsed < 1)
                    ? 'Enter days (1+)'
                    : null;
              },
            ),
            ModuleDateField(
              label: 'Installed date',
              value: installedAt,
              onChanged: (d) => setSheetState(() => installedAt = d),
            ),
            ModuleDateField(
              label: 'Expiry / replace-by date',
              value: expiresAt,
              onChanged: (d) => setSheetState(() => expiresAt = d),
            ),
            ModuleDateField(
              label: 'Last tested',
              value: lastCheckedAt,
              onChanged: (d) => setSheetState(() => lastCheckedAt = d),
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
                    title: 'Delete device?',
                    message: '"${existing.name}" will be removed.',
                  );
                  if (ok) {
                    await controller.deleteSafetyCheck(existing.id);
                    if (context.mounted) Navigator.of(context).pop();
                  }
                },
                icon: const PhosphorIcon(PhosphorIconsRegular.trash, size: 18),
                label: const Text('Delete device'),
              ),
          ],
        ),
      ),
      onSave: () async {
        if (!(formKey.currentState?.validate() ?? false)) return false;
        final draft = SafetyCheckDraft(
          name: nameCtrl.text,
          safetyType: type,
          roomId: roomId,
          installedAt: installedAt,
          expiresAt: expiresAt,
          lastCheckedAt: lastCheckedAt,
          intervalDays: int.parse(intervalCtrl.text),
          notes: notesCtrl.text,
        );
        if (existing == null) {
          await controller.createSafetyCheck(draft);
        } else {
          await controller.updateSafetyCheck(existing.id, draft);
        }
        return true;
      },
    );
  }
}
