import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/logic/backup_serializer.dart';
import '../domain/models/app_preferences.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/phosphor_shim.dart';
import 'about_licences_screen.dart';
import 'accessibility_screen.dart';
import 'export_center_screen.dart';
import 'reminders_screen.dart';

/// App preferences, JSON backup export/import with strict validation, clear-all
/// confirmation, and bundled licences link.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const String appVersion = '1.0.0';

  Future<void> _showExportDialog(BuildContext context) async {
    final jsonText = await HomeKeepScope.of(context).exportBackupJson();
    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Export backup JSON'),
        content: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: SelectableText(
              jsonText,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 11,
                height: 1.35,
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Close'),
          ),
          FilledButton.icon(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: jsonText));
              if (ctx.mounted) Navigator.of(ctx).pop();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Backup JSON copied to clipboard.'),
                  ),
                );
              }
            },
            icon: const PhosphorIcon(PhosphorIconsRegular.copy, size: 17),
            label: const Text('Copy JSON'),
          ),
        ],
      ),
    );
  }

  Future<void> _showImportDialog(BuildContext context) async {
    final inputController = TextEditingController();
    String? errorText;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Import backup JSON'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Paste a HomeKeep v1 JSON backup. Importing validates everything strictly and replaces current data atomically.',
              ),
              const SizedBox(height: 12),
              TextField(
                controller: inputController,
                maxLines: 7,
                style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                decoration: InputDecoration(
                  hintText: '{ "app": "homekeep", ... }',
                  errorText: errorText,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                try {
                  final backup = await HomeKeepScope.of(context)
                      .importBackupJson(inputController.text);
                  if (ctx.mounted) Navigator.of(ctx).pop();
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Imported ${backup.rooms.length} rooms and ${backup.items.length} items.',
                        ),
                      ),
                    );
                  }
                } on BackupValidationException catch (e) {
                  setLocal(() => errorText = e.message);
                } catch (_) {
                  setLocal(() => errorText = 'Could not import backup JSON.');
                }
              },
              child: const Text('Validate & import'),
            ),
          ],
        ),
      ),
    );
    inputController.dispose();
  }

  Future<void> _confirmClearAll(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Clear all data?'),
        content: const Text(
          'This permanently deletes all rooms, items, tasks, service logs, and documents stored on this device. This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: HomeColors.rust),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Clear all'),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      await HomeKeepScope.of(context).clearAllData();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('All local data cleared.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final prefs = controller.preferences;
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          HomeTheme.screenPadding,
          8,
          HomeTheme.screenPadding,
          40,
        ),
        children: [
          Text('Appearance', style: textTheme.labelMedium),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: HomeTheme.cardDecoration(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Theme', style: textTheme.titleSmall),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<AppThemeChoice>(
                    segments: const [
                      ButtonSegment(
                        value: AppThemeChoice.system,
                        label: Text('System'),
                      ),
                      ButtonSegment(
                        value: AppThemeChoice.light,
                        label: Text('Light'),
                      ),
                      ButtonSegment(
                        value: AppThemeChoice.dark,
                        label: Text('Dark'),
                      ),
                    ],
                    selected: {prefs.themeMode},
                    onSelectionChanged: (sel) =>
                        controller.setThemeMode(sel.first),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text('Preferences', style: textTheme.labelMedium),
          const SizedBox(height: 8),
          Container(
            decoration: HomeTheme.cardDecoration(context),
            clipBehavior: Clip.antiAlias,
            child: Material(
              color: Colors.transparent,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
                    child: DropdownButtonFormField<CurrencyChoice>(
                      initialValue: prefs.currency,
                      decoration: const InputDecoration(labelText: 'Currency'),
                      items: [
                        for (final c in CurrencyChoice.values)
                          DropdownMenuItem(
                            value: c,
                            child: Text('${c.code} (${c.symbol}) — ${c.label}'),
                          ),
                      ],
                      onChanged: (val) {
                        if (val != null) controller.setCurrency(val);
                      },
                    ),
                  ),
                  const Divider(),
                  SwitchListTile(
                    secondary: PhosphorIcon(
                      prefs.notificationsEnabled
                          ? PhosphorIconsDuotone.bell
                          : PhosphorIconsDuotone.bellSlash,
                      size: 22,
                      color: scheme.onSurface,
                      duotoneSecondaryColor: HomeColors.brass,
                    ),
                    title: Text(
                      'Reminder preference',
                      style: textTheme.titleSmall,
                    ),
                    subtitle: Text(
                      'Saved locally for future notification scheduling',
                      style: textTheme.bodySmall,
                    ),
                    value: prefs.notificationsEnabled,
                    onChanged: controller.setNotificationsEnabled,
                  ),
                  const Divider(),
                  ListTile(
                    leading: PhosphorIcon(
                      PhosphorIconsDuotone.bell,
                      size: 22,
                      color: scheme.onSurface,
                      duotoneSecondaryColor: HomeColors.brass,
                    ),
                    title: Text(
                      'Digest & quiet hours',
                      style: textTheme.titleSmall,
                    ),
                    subtitle: Text(
                      prefs.digestEnabled
                          ? 'Daily digest on'
                          : 'Daily digest off',
                      style: textTheme.bodySmall,
                    ),
                    trailing: const PhosphorIcon(
                      PhosphorIconsRegular.caretRight,
                      size: 18,
                    ),
                    onTap: () => Navigator.of(context).push(
                      HomePageRoute(builder: (_) => const RemindersScreen()),
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    leading: PhosphorIcon(
                      PhosphorIconsDuotone.gear,
                      size: 22,
                      color: scheme.onSurface,
                      duotoneSecondaryColor: HomeColors.brass,
                    ),
                    title: Text('Accessibility', style: textTheme.titleSmall),
                    subtitle: Text(
                      'Reduce motion and large text',
                      style: textTheme.bodySmall,
                    ),
                    trailing: const PhosphorIcon(
                      PhosphorIconsRegular.caretRight,
                      size: 18,
                    ),
                    onTap: () => Navigator.of(context).push(
                      HomePageRoute(
                        builder: (_) => const AccessibilityScreen(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text('Backup & data', style: textTheme.labelMedium),
          const SizedBox(height: 8),
          Container(
            decoration: HomeTheme.cardDecoration(context),
            clipBehavior: Clip.antiAlias,
            child: Material(
              color: Colors.transparent,
              child: Column(
                children: [
                  ListTile(
                    leading: const PhosphorIcon(
                      PhosphorIconsRegular.export,
                      size: 20,
                    ),
                    title: Text(
                      'Export JSON backup',
                      style: textTheme.titleSmall,
                    ),
                    subtitle: Text(
                      'View or copy all local records as JSON',
                      style: textTheme.bodySmall,
                    ),
                    onTap: () => _showExportDialog(context),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const PhosphorIcon(
                      PhosphorIconsRegular.folder,
                      size: 20,
                    ),
                    title: Text(
                      'Export centre & snapshots',
                      style: textTheme.titleSmall,
                    ),
                    subtitle: Text(
                      'CSV data sets and versioned backup snapshots',
                      style: textTheme.bodySmall,
                    ),
                    trailing: const PhosphorIcon(
                      PhosphorIconsRegular.caretRight,
                      size: 18,
                    ),
                    onTap: () => Navigator.of(context).push(
                      HomePageRoute(builder: (_) => const ExportCenterScreen()),
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const PhosphorIcon(
                      PhosphorIconsRegular.downloadSimple,
                      size: 20,
                    ),
                    title: Text(
                      'Import JSON backup',
                      style: textTheme.titleSmall,
                    ),
                    subtitle: Text(
                      'Validate strictly and restore from backup text',
                      style: textTheme.bodySmall,
                    ),
                    onTap: () => _showImportDialog(context),
                  ),
                  const Divider(),
                  ListTile(
                    leading: PhosphorIcon(
                      PhosphorIconsRegular.trash,
                      size: 20,
                      color: HomeColors.rustText(context),
                    ),
                    title: Text(
                      'Clear all data',
                      style: textTheme.titleSmall?.copyWith(
                        color: HomeColors.rustText(context),
                      ),
                    ),
                    subtitle: Text(
                      'Delete every room, item, task, log, and document',
                      style: textTheme.bodySmall,
                    ),
                    onTap: () => _confirmClearAll(context),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text('About', style: textTheme.labelMedium),
          const SizedBox(height: 8),
          Container(
            decoration: HomeTheme.cardDecoration(context),
            clipBehavior: Clip.antiAlias,
            child: Material(
              color: Colors.transparent,
              child: Column(
                children: [
                  ListTile(
                    leading: const PhosphorIcon(
                      PhosphorIconsRegular.fileText,
                      size: 20,
                    ),
                    title: Text(
                      'Licences & about',
                      style: textTheme.titleSmall,
                    ),
                    subtitle: Text(
                      'Sora, Manrope, and Phosphor Icons',
                      style: textTheme.bodySmall,
                    ),
                    trailing: const PhosphorIcon(
                      PhosphorIconsRegular.caretRight,
                      size: 16,
                    ),
                    onTap: () => Navigator.of(context).push(
                      HomePageRoute(
                        builder: (_) => const AboutLicencesScreen(),
                      ),
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const PhosphorIcon(
                      PhosphorIconsRegular.info,
                      size: 20,
                    ),
                    title: Text('Version', style: textTheme.titleSmall),
                    trailing: Text(appVersion, style: textTheme.bodySmall),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
