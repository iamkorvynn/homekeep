import 'package:material_ui/material_ui.dart';

import '../data/inspection_repository.dart';
import '../domain/logic/inspection_calculator.dart';
import '../domain/models/inspection.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/empty_state.dart';
import '../widgets/home_illustrations.dart';
import '../widgets/module_widgets.dart';
import '../widgets/phosphor_shim.dart';

/// Room condition inspections with scored dimensions and trends.
class InspectionsScreen extends StatelessWidget {
  const InspectionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final inspections = InspectionCalculator.sortedNewest(
      controller.inspections,
    );
    final index = controller.homeConditionIndex;
    final dueRooms = InspectionCalculator.roomsDueForInspection(
      controller.rooms.map((r) => r.id).toList(),
      controller.inspections,
      now: controller.now,
    );

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('Room inspections'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showForm(context),
        icon: const PhosphorIcon(PhosphorIconsBold.plus, size: 20),
        label: const Text('Inspect'),
      ),
      body: inspections.isEmpty
          ? EmptyState(
              kind: HomeIllustrationKind.emptyRooms,
              title: 'No inspections yet',
              message: 'Score each room on structure, cleanliness, safety, and systems to build a home condition index and spot decline early.',
              ctaLabel: 'Start an inspection',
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
                  eyebrow: 'Home condition index',
                  value: index == null
                      ? '—'
                      : '${index.toStringAsFixed(1)} / 5 · ${InspectionCalculator.bandFor(index).label}',
                  subtitle:
                      'Latest inspection per room${dueRooms.isEmpty ? '' : ' · ${dueRooms.length} room${dueRooms.length == 1 ? '' : 's'} due for inspection'}',
                  icon: PhosphorIconsRegular.clipboardText,
                  progress: index == null ? null : index / 5,
                ),
                const ModuleSectionHeader(title: 'Inspections'),
                for (var i = 0; i < inspections.length; i++)
                  _inspectionCard(context, controller, inspections[i], i),
              ],
            ),
    );
  }

  Widget _inspectionCard(
    BuildContext context,
    HomeKeepController controller,
    InspectionRecord inspection,
    int index,
  ) {
    final band = InspectionCalculator.bandFor(inspection.overallScore);
    final color = switch (band) {
      ConditionBand.excellent ||
      ConditionBand.good => HomeColors.mossText(context),
      ConditionBand.fair => HomeColors.brassText(context),
      _ => HomeColors.rustText(context),
    };
    final trend = InspectionCalculator.trendForRoom(
      inspection.roomId,
      controller.inspections,
    );
    final isLatest =
        InspectionCalculator.latestForRoom(
          inspection.roomId,
          controller.inspections,
        )?.id ==
        inspection.id;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    controller.roomById(inspection.roomId)?.name ??
                        'Whole home',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                StatusPill(
                  label:
                      '${inspection.overallScore.toStringAsFixed(1)} · ${band.label}',
                  color: color,
                ),
                IconButton(
                  tooltip: 'Delete',
                  icon: const PhosphorIcon(
                    PhosphorIconsRegular.trash,
                    size: 18,
                  ),
                  onPressed: () async {
                    final ok = await confirmModuleDelete(
                      context,
                      title: 'Delete inspection?',
                      message: 'This inspection record will be removed.',
                    );
                    if (ok) await controller.deleteInspection(inspection.id);
                  },
                ),
              ],
            ),
            Text(
              '${inspection.inspectedAt.year}-${inspection.inspectedAt.month.toString().padLeft(2, '0')}-${inspection.inspectedAt.day.toString().padLeft(2, '0')}${inspection.inspector == null ? '' : ' · ${inspection.inspector}'} · weakest: ${inspection.weakestDimension} (${inspection.weakestScore}/5)${isLatest && trend != null ? ' · trend ${trend >= 0 ? '+' : ''}${trend.toStringAsFixed(1)}' : ''}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 10),
            _scoreBar(context, 'Structure', inspection.structureScore),
            _scoreBar(context, 'Cleanliness', inspection.cleanlinessScore),
            _scoreBar(context, 'Safety', inspection.safetyScore),
            _scoreBar(context, 'Systems', inspection.systemsScore),
            if (inspection.notes != null) ...[
              const SizedBox(height: 8),
              Text(inspection.notes!),
            ],
          ],
        ),
      ),
    );
  }

  Widget _scoreBar(BuildContext context, String label, int score) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          SizedBox(width: 96, child: Text(label)),
          Expanded(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: score / 5),
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOutCubic,
              builder: (context, v, _) => LinearProgressIndicator(
                value: v,
                minHeight: 7,
                borderRadius: BorderRadius.circular(999),
                color: score <= 2
                    ? HomeColors.rust
                    : score == 3
                    ? HomeColors.brass
                    : HomeColors.moss,
                backgroundColor: Theme.of(context)
                    .colorScheme
                    .surfaceContainerHighest,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text('$score/5'),
        ],
      ),
    );
  }

  Future<void> _showForm(BuildContext context) async {
    final controller = HomeKeepScope.of(context);
    final inspectorCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
    int? roomId = controller.rooms.isEmpty ? null : controller.rooms.first.id;
    var inspectedAt = controller.now;
    var structure = 3;
    var cleanliness = 3;
    var safety = 3;
    var systems = 3;

    Widget scoreRow(
      String label,
      int value,
      ValueChanged<int> onChanged,
      StateSetter setSheetState,
    ) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(
          children: [
            SizedBox(width: 96, child: Text(label)),
            for (var star = 1; star <= 5; star++)
              IconButton(
                tooltip: '$label $star of 5',
                icon: PhosphorIcon(
                  star <= value
                      ? PhosphorIconsFill.star
                      : PhosphorIconsRegular.star,
                  size: 24,
                  color: HomeColors.brassText(context),
                ),
                onPressed: () => setSheetState(() => onChanged(star)),
              ),
          ],
        ),
      );
    }

    await showModuleFormSheet(
      context,
      title: 'New inspection',
      builder: (context, setSheetState) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (controller.rooms.isNotEmpty)
            DropdownButtonFormField<int?>(
              initialValue: roomId,
              decoration: const InputDecoration(labelText: 'Room'),
              items: [
                const DropdownMenuItem(value: null, child: Text('Whole home')),
                for (final room in controller.rooms)
                  DropdownMenuItem(value: room.id, child: Text(room.name)),
              ],
              onChanged: (v) => setSheetState(() => roomId = v),
            ),
          const SizedBox(height: 14),
          ModuleDateField(
            label: 'Inspection date',
            value: inspectedAt,
            allowClear: false,
            onChanged: (d) =>
                setSheetState(() => inspectedAt = d ?? inspectedAt),
          ),
          scoreRow('Structure', structure, (v) => structure = v, setSheetState),
          scoreRow(
            'Cleanliness',
            cleanliness,
            (v) => cleanliness = v,
            setSheetState,
          ),
          scoreRow('Safety', safety, (v) => safety = v, setSheetState),
          scoreRow('Systems', systems, (v) => systems = v, setSheetState),
          ModuleTextField(
            controller: inspectorCtrl,
            label: 'Inspector (optional)',
          ),
          ModuleTextField(
            controller: notesCtrl,
            label: 'Notes (optional)',
            maxLines: 3,
          ),
        ],
      ),
      onSave: () async {
        await controller.createInspection(
          InspectionDraft(
            roomId: roomId,
            inspectedAt: inspectedAt,
            structureScore: structure,
            cleanlinessScore: cleanliness,
            safetyScore: safety,
            systemsScore: systems,
            inspector: inspectorCtrl.text,
            notes: notesCtrl.text,
          ),
        );
        return true;
      },
    );
  }
}
