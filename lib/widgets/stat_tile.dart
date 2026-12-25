import 'package:material_ui/material_ui.dart';

import '../theme/homekeep_theme.dart';
import 'animated_primitives.dart';
import 'phosphor_shim.dart';

/// Untitled UI-style stat tile with eyebrow label and animated integer counter
/// or static string value.
class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.label,
    this.count,
    this.valueText,
    this.icon,
    this.accentColor,
    this.valueColor,
    this.onTap,
  });

  final String label;
  final int? count;
  final String? valueText;
  final PhosphorIconData? icon;
  final Color? accentColor;
  final Color? valueColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final resolvedValueColor = valueColor ?? scheme.onSurface;

    final tile = Container(
      padding: const EdgeInsets.all(14),
      decoration: HomeTheme.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label.toUpperCase(),
                  style: textTheme.labelSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (icon != null)
                PhosphorIcon(
                  icon!,
                  size: 18,
                  color: accentColor ?? scheme.onSurfaceVariant,
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (count != null)
            AnimatedCounter(
              value: count!,
              style: textTheme.headlineMedium?.copyWith(
                color: resolvedValueColor,
              ),
            )
          else
            Text(
              valueText ?? '—',
              style: textTheme.headlineSmall?.copyWith(
                color: resolvedValueColor,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
        ],
      ),
    );

    if (onTap == null) return tile;
    return BouncyPress(onTap: onTap, child: tile);
  }
}
