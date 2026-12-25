import 'package:material_ui/material_ui.dart';

import '../theme/homekeep_colors.dart';
import 'animated_primitives.dart';
import 'phosphor_shim.dart';

/// Shared building blocks for the expansion modules (budgets, contractors,
/// meters, projects, ...). All icons are Phosphor; entrances are staggered
/// and respect reduced-motion via [FadeSlideEntrance].

/// Eyebrow + title section header used inside module screens and the hub.
class ModuleSectionHeader extends StatelessWidget {
  const ModuleSectionHeader({super.key, required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title.toUpperCase(),
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: HomeColors.brassText(context),
                letterSpacing: 1.1,
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

/// Small coloured status pill (e.g. Overdue, Low stock, Approved).
class StatusPill extends StatelessWidget {
  const StatusPill({super.key, required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Status: $label',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: color.withValues(alpha: 0.35)),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall
              ?.copyWith(color: color, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

/// Animated summary tile with optional progress bar.
class ModuleSummaryCard extends StatelessWidget {
  const ModuleSummaryCard({
    super.key,
    required this.eyebrow,
    required this.value,
    required this.subtitle,
    required this.icon,
    this.progress,
    this.progressColor,
  });

  final String eyebrow;
  final String value;
  final String subtitle;
  final PhosphorIconData icon;
  final double? progress;
  final Color? progressColor;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                PhosphorIcon(
                  icon,
                  size: 20,
                  color: HomeColors.brassText(context),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    eyebrow.toUpperCase(),
                    style: textTheme.labelMedium?.copyWith(letterSpacing: 1.0),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 260),
              child: Text(
                value,
                key: ValueKey(value),
                style: textTheme.headlineSmall,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            if (progress != null) ...[
              const SizedBox(height: 12),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: progress!.clamp(0.0, 1.0)),
                duration: const Duration(milliseconds: 650),
                curve: Curves.easeOutCubic,
                builder: (context, v, _) => LinearProgressIndicator(
                  value: v,
                  minHeight: 7,
                  borderRadius: BorderRadius.circular(999),
                  color: progressColor ?? HomeColors.brass,
                  backgroundColor: scheme.surfaceContainerHighest,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Standard module list row: Phosphor disc, title, subtitle, pill, actions.
class ModuleListCard extends StatelessWidget {
  const ModuleListCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.pill,
    this.onTap,
    this.onEdit,
    this.onDelete,
    this.index = 0,
  });

  final PhosphorIconData icon;
  final String title;
  final String subtitle;
  final Widget? pill;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final int index;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return FadeSlideEntrance(
      delay: Duration(milliseconds: 35 * (index > 10 ? 10 : index)),
      child: Card(
        margin: const EdgeInsets.only(bottom: 10),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 6, 12),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: HomeColors.brassSoft,
                    shape: BoxShape.circle,
                  ),
                  child: PhosphorIcon(
                    icon,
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
                        title,
                        style: Theme.of(context).textTheme.titleSmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(color: scheme.onSurfaceVariant),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (pill != null) ...[const SizedBox(height: 7), pill!],
                    ],
                  ),
                ),
                if (onEdit != null)
                  IconButton(
                    tooltip: 'Edit',
                    icon: const PhosphorIcon(
                      PhosphorIconsRegular.pencilSimple,
                      size: 19,
                    ),
                    onPressed: onEdit,
                  ),
                if (onDelete != null)
                  IconButton(
                    tooltip: 'Delete',
                    icon: const PhosphorIcon(
                      PhosphorIconsRegular.trash,
                      size: 19,
                    ),
                    onPressed: onDelete,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Loading state for module screens (skeleton-style, no demo content).
class ModuleLoading extends StatelessWidget {
  const ModuleLoading({super.key, this.label = 'Loading…'});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(color: HomeColors.brass),
          const SizedBox(height: 14),
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

/// Error state with a retry affordance.
class ModuleError extends StatelessWidget {
  const ModuleError({super.key, required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PhosphorIcon(
              PhosphorIconsDuotone.warningCircle,
              size: 52,
              color: HomeColors.rustText(context),
            ),
            const SizedBox(height: 14),
            Text(
              'Something went wrong',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(message, textAlign: TextAlign.center),
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              FilledButton(onPressed: onRetry, child: const Text('Retry')),
            ],
          ],
        ),
      ),
    );
  }
}

/// Confirmation dialog for destructive module actions.
Future<bool> confirmModuleDelete(
  BuildContext context, {
  required String title,
  required String message,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: HomeColors.rust),
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('Delete'),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// Validated text field used by module form sheets.
class ModuleTextField extends StatelessWidget {
  const ModuleTextField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.keyboardType,
    this.maxLines = 1,
    this.validator,
    this.prefixIcon,
  });

  final TextEditingController controller;
  final String label;
  final String? hint;
  final TextInputType? keyboardType;
  final int maxLines;
  final String? Function(String?)? validator;
  final PhosphorIconData? prefixIcon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: prefixIcon == null
              ? null
              : PhosphorIcon(prefixIcon!, size: 20),
        ),
      ),
    );
  }
}

/// Single-select chip row for module forms and filters.
class ModuleChoiceChips<T> extends StatelessWidget {
  const ModuleChoiceChips({
    super.key,
    required this.options,
    required this.selected,
    required this.labelOf,
    required this.onChanged,
  });

  final List<T> options;
  final T selected;
  final String Function(T) labelOf;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final option in options)
            ChoiceChip(
              label: Text(labelOf(option)),
              selected: option == selected,
              onSelected: (_) => onChanged(option),
            ),
        ],
      ),
    );
  }
}

/// Date row that opens the Material date picker; shows "Not set" when null.
class ModuleDateField extends StatelessWidget {
  const ModuleDateField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.allowClear = true,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime?> onChanged;
  final bool allowClear;

  @override
  Widget build(BuildContext context) {
    final text = value == null
        ? 'Not set'
        : '${value!.year}-${value!.month.toString().padLeft(2, '0')}-${value!.day.toString().padLeft(2, '0')}';
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () async {
          final picked = await showDatePicker(
            context: context,
            initialDate: value ?? DateTime.now(),
            firstDate: DateTime(1990),
            lastDate: DateTime(2100),
          );
          if (picked != null) onChanged(picked);
        },
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            prefixIcon: const PhosphorIcon(
              PhosphorIconsRegular.calendarBlank,
              size: 20,
            ),
            suffixIcon: (allowClear && value != null)
                ? IconButton(
                    tooltip: 'Clear date',
                    icon: const PhosphorIcon(
                      PhosphorIconsRegular.trash,
                      size: 18,
                    ),
                    onPressed: () => onChanged(null),
                  )
                : null,
          ),
          child: Text(text),
        ),
      ),
    );
  }
}

/// Bottom-sheet shell for module add/edit forms with a save action.
Future<void> showModuleFormSheet(
  BuildContext context, {
  required String title,
  required Widget Function(BuildContext, StateSetter) builder,
  required Future<bool> Function() onSave,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheetContext) {
      var saving = false;
      return StatefulBuilder(
        builder: (context, setSheetState) {
          return Padding(
            padding: EdgeInsets.fromLTRB(
              20,
              4,
              20,
              MediaQuery.of(context).viewInsets.bottom + 24,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(title, style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 16),
                  builder(context, setSheetState),
                  const SizedBox(height: 6),
                  FilledButton(
                    onPressed: saving
                        ? null
                        : () async {
                            setSheetState(() => saving = true);
                            final ok = await onSave();
                            if (ok && sheetContext.mounted) {
                              Navigator.of(sheetContext).pop();
                            } else if (sheetContext.mounted) {
                              setSheetState(() => saving = false);
                            }
                          },
                    child: Text(saving ? 'Saving…' : 'Save'),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
