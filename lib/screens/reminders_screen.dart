import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/logic/reminder_digest.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/module_widgets.dart';
import '../widgets/phosphor_shim.dart';

/// Reminder digest preview with quiet-hours and delivery settings.
class RemindersScreen extends StatelessWidget {
  const RemindersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final prefs = controller.preferences;
    final digest = controller.reminderDigest;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('Reminders & digest'),
        actions: [
          IconButton(
            tooltip: 'Copy digest',
            icon: const PhosphorIcon(PhosphorIconsRegular.copy, size: 21),
            onPressed: () async {
              await Clipboard.setData(
                ClipboardData(text: digest.toPlainText()),
              );
              if (!context.mounted) return;
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Digest copied.')));
            },
          ),
        ],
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
            eyebrow: 'Daily digest',
            value: digest.isEmpty
                ? 'All clear'
                : '${digest.totalCount} to review',
            subtitle:
                '${prefs.digestEnabled ? 'Digest on' : 'Digest off'} · delivers ${ReminderScheduler.formatHour(prefs.digestHour)} · next ${digest.nextDeliveryAt.month}/${digest.nextDeliveryAt.day} ${ReminderScheduler.formatHour(digest.nextDeliveryAt.hour)}${digest.suppressedByQuietHours ? ' · quiet hours active now' : ''}',
            icon: PhosphorIconsRegular.bell,
          ),
          const ModuleSectionHeader(title: 'Settings'),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Daily digest'),
                  subtitle: const Text(
                    'Summarise everything needing attention each morning',
                  ),
                  value: prefs.digestEnabled,
                  onChanged: controller.setDigestEnabled,
                ),
                const Divider(height: 1),
                _hourRow(
                  context,
                  label: 'Digest time',
                  hour: prefs.digestHour,
                  onChanged: controller.setDigestHour,
                ),
                const Divider(height: 1),
                _hourRow(
                  context,
                  label: 'Quiet hours start',
                  hour: prefs.quietStartHour,
                  onChanged: (h) => controller.setQuietHours(
                    startHour: h,
                    endHour: prefs.quietEndHour,
                  ),
                ),
                const Divider(height: 1),
                _hourRow(
                  context,
                  label: 'Quiet hours end',
                  hour: prefs.quietEndHour,
                  onChanged: (h) => controller.setQuietHours(
                    startHour: prefs.quietStartHour,
                    endHour: h,
                  ),
                ),
              ],
            ),
          ),
          const ModuleSectionHeader(title: "Today's digest"),
          if (digest.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Text(
                'Nothing needs attention today. Tasks, safety checks, documents, warranties, claims, budgets, and stock are all in good shape.',
                textAlign: TextAlign.center,
              ),
            ),
          for (final group in digest.grouped.entries) ...[
            ModuleSectionHeader(title: group.key),
            for (var i = 0; i < group.value.length; i++)
              ModuleListCard(
                index: i,
                icon: PhosphorIconsRegular.bell,
                title: group.value[i].title,
                subtitle: group.value[i].detail,
                pill: group.value[i].urgency <= 1
                    ? StatusPill(
                        label: 'Urgent',
                        color: HomeColors.rustText(context),
                      )
                    : null,
              ),
          ],
        ],
      ),
    );
  }

  Widget _hourRow(
    BuildContext context, {
    required String label,
    required int hour,
    required ValueChanged<int> onChanged,
  }) {
    return ListTile(
      title: Text(label),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: 'Earlier',
            icon: const PhosphorIcon(PhosphorIconsRegular.caretDown, size: 18),
            onPressed: () => onChanged((hour + 23) % 24),
          ),
          SizedBox(
            width: 56,
            child: Text(
              ReminderScheduler.formatHour(hour),
              textAlign: TextAlign.center,
            ),
          ),
          IconButton(
            tooltip: 'Later',
            icon: const PhosphorIcon(PhosphorIconsRegular.caretUp, size: 18),
            onPressed: () => onChanged((hour + 1) % 24),
          ),
        ],
      ),
    );
  }
}
