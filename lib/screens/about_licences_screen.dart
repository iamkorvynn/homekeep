import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/homekeep_theme.dart';
import '../widgets/phosphor_shim.dart';
import 'settings_screen.dart';

/// Displays bundled OFL/MIT font and icon licences loaded from `assets/licenses/`.
class AboutLicencesScreen extends StatefulWidget {
  const AboutLicencesScreen({super.key});

  @override
  State<AboutLicencesScreen> createState() => _AboutLicencesScreenState();
}

class _AboutLicencesScreenState extends State<AboutLicencesScreen> {
  static const _items = [
    (
      title: 'Sora',
      subtitle: 'SIL Open Font License 1.1 · Display typography',
      assetPath: 'assets/licenses/OFL_Sora.txt',
    ),
    (
      title: 'Manrope',
      subtitle: 'SIL Open Font License 1.1 · Body & UI typography',
      assetPath: 'assets/licenses/OFL_Manrope.txt',
    ),
    (
      title: 'Phosphor Icons',
      subtitle: 'MIT License · Iconography (Regular/Bold/Fill/Duotone)',
      assetPath: 'assets/licenses/LICENSE_Phosphor.txt',
    ),
  ];

  final Map<String, String> _texts = {};

  @override
  void initState() {
    super.initState();
    _loadLicences();
  }

  Future<void> _loadLicences() async {
    for (final item in _items) {
      try {
        final content = await rootBundle.loadString(item.assetPath);
        if (mounted) {
          setState(() => _texts[item.assetPath] = content);
        }
      } catch (_) {
        if (mounted) {
          setState(() => _texts[item.assetPath] = 'Licence asset unavailable.');
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Licences & about')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          HomeTheme.screenPadding,
          4,
          HomeTheme.screenPadding,
          32,
        ),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: HomeTheme.cardDecoration(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'HomeKeep v${SettingsScreen.appVersion}',
                  style: textTheme.headlineSmall,
                ),
                const SizedBox(height: 6),
                Text(
                  'Offline-first home maintenance tracker. All data stays on your device. Illustrations are hand-painted in-app without third-party artwork.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          for (final item in _items)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Container(
                decoration: HomeTheme.cardDecoration(context),
                clipBehavior: Clip.antiAlias,
                child: Material(
                  color: Colors.transparent,
                  child: ExpansionTile(
                    leading: const PhosphorIcon(
                      PhosphorIconsRegular.fileText,
                      size: 20,
                    ),
                    title: Text(item.title, style: textTheme.titleSmall),
                    subtitle: Text(item.subtitle, style: textTheme.bodySmall),
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    children: [
                      SelectableText(
                        _texts[item.assetPath] ?? 'Loading licence text…',
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 11,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
