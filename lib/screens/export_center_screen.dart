import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/module_widgets.dart';
import '../widgets/phosphor_shim.dart';

/// Export centre: CSV data sets, JSON backup, and versioned snapshots.
class ExportCenterScreen extends StatelessWidget {
  const ExportCenterScreen({super.key});

  static const _datasets = <(String, String, PhosphorIconData)>[
    ('items', 'Items', PhosphorIconsRegular.squaresFour),
    ('tasks', 'Maintenance tasks', PhosphorIconsRegular.calendarCheck),
    (
      'serviceLogs',
      'Service history',
      PhosphorIconsRegular.clockCounterClockwise,
    ),
    ('budgets', 'Budgets', PhosphorIconsRegular.currencyDollar),
    ('contractors', 'Contractors', PhosphorIconsRegular.toolbox),
    ('consumables', 'Consumables', PhosphorIconsRegular.archive),
    ('meters', 'Meter readings', PhosphorIconsRegular.lightning),
    ('projects', 'Projects', PhosphorIconsRegular.hammer),
    ('safety', 'Safety checks', PhosphorIconsRegular.shieldCheck),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('Export & backups'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          HomeTheme.screenPadding,
          8,
          HomeTheme.screenPadding,
          40,
        ),
        children: [
          ModuleSummaryCard(
            eyebrow: 'Backup format',
            value: 'Version 2',
            subtitle: 'JSON backups carry a record-count manifest and all preferences. Version 1 backups still import.',
            icon: PhosphorIconsRegular.export,
          ),
          const ModuleSectionHeader(title: 'CSV export (tap to copy)'),
          for (var i = 0; i < _datasets.length; i++)
            ModuleListCard(
              index: i,
              icon: _datasets[i].$3,
              title: _datasets[i].$2,
              subtitle: 'CSV with header row, RFC 4180 quoting',
              onTap: () async {
                final csv = controller.exportCsv(_datasets[i].$1);
                await Clipboard.setData(ClipboardData(text: csv));
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${_datasets[i].$2} CSV copied.')),
                );
              },
            ),
          const ModuleSectionHeader(title: 'Versioned snapshots'),
          FilledButton.icon(
            onPressed: () => _saveSnapshot(context, controller),
            icon: const PhosphorIcon(
              PhosphorIconsRegular.downloadSimple,
              size: 18,
            ),
            label: const Text('Save snapshot of current data'),
          ),
          const SizedBox(height: 12),
          if (controller.backupSnapshots.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text(
                'No snapshots yet. Save one before big changes so you can roll back.',
                textAlign: TextAlign.center,
              ),
            ),
          for (var i = 0; i < controller.backupSnapshots.length; i++)
            _snapshotCard(context, controller, i),
        ],
      ),
    );
  }

  Widget _snapshotCard(
    BuildContext context,
    HomeKeepController controller,
    int index,
  ) {
    final snapshot = controller.backupSnapshots[index];
    return ModuleListCard(
      index: index,
      icon: PhosphorIconsRegular.folder,
      title: snapshot.label,
      subtitle:
          'v${snapshot.schemaVersion} · ${snapshot.recordCount} records · ${(snapshot.payloadBytes / 1024).toStringAsFixed(1)} KB · ${snapshot.createdAt.year}-${snapshot.createdAt.month.toString().padLeft(2, '0')}-${snapshot.createdAt.day.toString().padLeft(2, '0')}',
      pill: StatusPill(label: 'Snapshot', color: HomeColors.brassText(context)),
      onTap: () async {
        final ok = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Restore snapshot?'),
            content: Text(
              '"${snapshot.label}" will replace current rooms, items, tasks, history, documents, and preferences after validation.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Restore'),
              ),
            ],
          ),
        );
        if (ok ?? false) {
          await controller.restoreBackupSnapshot(snapshot.id);
          if (!context.mounted) return;
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Snapshot restored.')));
        }
      },
      onDelete: () async {
        final ok = await confirmModuleDelete(
          context,
          title: 'Delete snapshot?',
          message: '"${snapshot.label}" will be removed.',
        );
        if (ok) await controller.deleteBackupSnapshot(snapshot.id);
      },
    );
  }

  Future<void> _saveSnapshot(
    BuildContext context,
    HomeKeepController controller,
  ) async {
    final labelCtrl = TextEditingController(
      text:
          'Backup ${controller.now.year}-${controller.now.month.toString().padLeft(2, '0')}-${controller.now.day.toString().padLeft(2, '0')}',
    );
    await showModuleFormSheet(
      context,
      title: 'Save snapshot',
      builder: (context, setSheetState) =>
          ModuleTextField(controller: labelCtrl, label: 'Snapshot label'),
      onSave: () async {
        await controller.saveBackupSnapshot(labelCtrl.text);
        return true;
      },
    );
  }
}
