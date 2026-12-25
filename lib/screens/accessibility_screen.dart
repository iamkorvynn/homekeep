import 'package:material_ui/material_ui.dart';

import '../state/homekeep_controller.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/module_widgets.dart';
import '../widgets/phosphor_shim.dart';

/// Accessibility settings: motion, text size, and a live preview.
class AccessibilityScreen extends StatelessWidget {
  const AccessibilityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final prefs = controller.preferences;
    final systemReduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('Accessibility'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          HomeTheme.screenPadding,
          8,
          HomeTheme.screenPadding,
          40,
        ),
        children: [
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const PhosphorIcon(
                    PhosphorIconsRegular.sparkle,
                    size: 22,
                  ),
                  title: const Text('Reduce motion'),
                  subtitle: Text(
                    systemReduceMotion
                        ? 'System reduce-motion is on; animations are already minimised'
                        : 'Minimise entrance animations and transitions',
                  ),
                  value: prefs.reduceMotion,
                  onChanged: controller.setReduceMotion,
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const PhosphorIcon(
                    PhosphorIconsRegular.note,
                    size: 22,
                  ),
                  title: const Text('Large text'),
                  subtitle: const Text(
                    'Scale all text up by 25% on top of the system size',
                  ),
                  value: prefs.largeText,
                  onChanged: controller.setLargeText,
                ),
              ],
            ),
          ),
          const ModuleSectionHeader(title: 'Preview'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Kitchen · Fridge',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Warranty expires in 42 days. Next maintenance task is due tomorrow. This preview reflects your current text size.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () {},
                    child: const Text('Sample button'),
                  ),
                ],
              ),
            ),
          ),
          const ModuleSectionHeader(title: 'Built in'),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'HomeKeep uses Phosphor icons with text labels, WCAG-checked colour contrast for small text, 48dp touch targets on primary actions, and screen-reader semantics on cards, charts, and status pills. Colour is never the only signal: every status also has a text label.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
