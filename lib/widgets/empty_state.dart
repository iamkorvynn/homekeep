import 'package:material_ui/material_ui.dart';

import 'animated_primitives.dart';
import 'home_illustrations.dart';

/// Honest empty state with hand-painted palette illustration and exactly one
/// clear call to action.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.kind,
    required this.title,
    required this.message,
    this.ctaLabel,
    this.onCta,
  });

  final HomeIllustrationKind kind;
  final String title;
  final String message;
  final String? ctaLabel;
  final VoidCallback? onCta;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GentleFloat(
              child: HomeIllustration(kind: kind, size: 170),
            ),
            const SizedBox(height: 18),
            Text(
              title,
              style: textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (ctaLabel != null && onCta != null) ...[
              const SizedBox(height: 22),
              FilledButton(
                onPressed: onCta,
                child: Text(ctaLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
