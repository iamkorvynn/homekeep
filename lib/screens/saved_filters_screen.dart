import 'package:material_ui/material_ui.dart';

import '../state/homekeep_controller.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/empty_state.dart';
import '../widgets/home_illustrations.dart';
import '../widgets/module_widgets.dart';
import '../widgets/phosphor_shim.dart';

/// Saved item filters overview (apply them from the Items tab).
class SavedFiltersScreen extends StatelessWidget {
  const SavedFiltersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('Saved filters'),
      ),
      body: controller.savedFilters.isEmpty
          ? const EmptyState(
              kind: HomeIllustrationKind.emptyItems,
              title: 'No saved filters',
              message: 'Set up a search, room, category, and sort on the Items tab, then tap Save filter to reuse it in one tap.',
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                HomeTheme.screenPadding,
                8,
                HomeTheme.screenPadding,
                40,
              ),
              children: [
                for (var i = 0; i < controller.savedFilters.length; i++)
                  ModuleListCard(
                    index: i,
                    icon: PhosphorIconsRegular.funnel,
                    title: controller.savedFilters[i].name,
                    subtitle: controller.savedFilters[i].describe(
                      controller
                          .roomById(controller.savedFilters[i].roomId)
                          ?.name,
                    ),
                    onDelete: () async {
                      final saved = controller.savedFilters[i];
                      final ok = await confirmModuleDelete(
                        context,
                        title: 'Delete saved filter?',
                        message: '"${saved.name}" will be removed.',
                      );
                      if (ok) await controller.deleteSavedFilter(saved.id);
                    },
                  ),
              ],
            ),
    );
  }
}
