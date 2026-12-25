import 'package:material_ui/material_ui.dart';

import '../data/meter_repository.dart';
import '../domain/logic/meter_calculator.dart';
import '../domain/models/meter_reading.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/empty_state.dart';
import '../widgets/home_illustrations.dart';
import '../widgets/module_widgets.dart';
import '../widgets/phosphor_shim.dart';

/// Energy / water / gas meter readings with consumption trends.
class MetersScreen extends StatefulWidget {
  const MetersScreen({super.key});

  @override
  State<MetersScreen> createState() => _MetersScreenState();
}

class _MetersScreenState extends State<MetersScreen> {
  MeterType _type = MeterType.energy;

  PhosphorIconData _iconFor(MeterType type) {
    switch (type) {
      case MeterType.energy:
        return PhosphorIconsRegular.lightning;
      case MeterType.water:
        return PhosphorIconsRegular.drop;
      case MeterType.gas:
        return PhosphorIconsRegular.flame;
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final readings = MeterCalculator.sortedFor(
      _type,
      controller.meterReadings,
    ).reversed.toList();
    final periods = MeterCalculator.periods(_type, controller.meterReadings);
    final average = MeterCalculator.averagePerDay(
      _type,
      controller.meterReadings,
    );
    final projection = MeterCalculator.projectedNext30Days(
      _type,
      controller.meterReadings,
    );
    final trend = MeterCalculator.latestTrend(_type, controller.meterReadings);
    final cost = MeterCalculator.totalEstimatedCost(
      _type,
      controller.meterReadings,
    );
    final maxUnits = periods.fold(0.0, (m, p) => p.units > m ? p.units : m);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('Meter readings'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showReadingForm(context),
        icon: const PhosphorIcon(PhosphorIconsBold.plus, size: 20),
        label: const Text('Reading'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          HomeTheme.screenPadding,
          8,
          HomeTheme.screenPadding,
          104,
        ),
        children: [
          ModuleChoiceChips<MeterType>(
            options: MeterType.values,
            selected: _type,
            labelOf: (t) => t.label,
            onChanged: (t) => setState(() => _type = t),
          ),
          if (readings.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 24),
              child: EmptyState(
                kind: HomeIllustrationKind.emptyHistory,
                title: 'No ${_type.label.toLowerCase()} readings',
                message: 'Log a meter reading each month to see consumption, daily averages, cost estimates, and trend direction.',
                ctaLabel: 'Add a reading',
                onCta: () => _showReadingForm(context),
              ),
            )
          else ...[
            ModuleSummaryCard(
              eyebrow: '${_type.label} consumption',
              value:
                  '${MeterCalculator.totalUnits(_type, controller.meterReadings).toStringAsFixed(1)} ${_type.defaultUnit}',
              subtitle:
                  '${average == null ? 'Add a second reading for daily averages' : '${average.toStringAsFixed(2)} ${_type.defaultUnit}/day average'}${projection == null ? '' : ' · next 30 days ~${projection.toStringAsFixed(1)}'}${cost == null ? '' : ' · estimated cost ${controller.formatMoney(cost)}'}${trend == null ? '' : ' · latest trend ${trend >= 0 ? '+' : ''}${(trend * 100).round()}%'}',
              icon: _iconFor(_type),
            ),
            if (periods.isNotEmpty) ...[
              const ModuleSectionHeader(title: 'Consumption per period'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      for (final period
                          in periods.length > 8
                              ? periods.sublist(periods.length - 8)
                              : periods)
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                period.units.toStringAsFixed(0),
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                              const SizedBox(height: 6),
                              TweenAnimationBuilder<double>(
                                tween: Tween(
                                  begin: 0,
                                  end: maxUnits <= 0
                                      ? 0.04
                                      : (period.units / maxUnits).clamp(
                                          0.04,
                                          1.0,
                                        ),
                                ),
                                duration: const Duration(milliseconds: 650),
                                curve: Curves.easeOutCubic,
                                builder: (context, v, _) => Container(
                                  height: 72 * v,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: HomeColors.brass,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '${period.to.readAt.month}/${period.to.readAt.year % 100}',
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
            const ModuleSectionHeader(title: 'Readings'),
            for (var i = 0; i < readings.length; i++)
              ModuleListCard(
                index: i,
                icon: _iconFor(_type),
                title:
                    '${readings[i].reading.toStringAsFixed(1)} ${readings[i].unit}',
                subtitle:
                    '${readings[i].readAt.year}-${readings[i].readAt.month.toString().padLeft(2, '0')}-${readings[i].readAt.day.toString().padLeft(2, '0')}${readings[i].costPerUnit == null ? '' : ' · ${controller.formatMoney(readings[i].costPerUnit!)}/${readings[i].unit}'}${readings[i].notes == null ? '' : '\n${readings[i].notes}'}',
                onDelete: () async {
                  final ok = await confirmModuleDelete(
                    context,
                    title: 'Delete reading?',
                    message: 'This meter reading will be removed.',
                  );
                  if (ok) await controller.deleteMeterReading(readings[i].id);
                },
              ),
          ],
        ],
      ),
    );
  }

  Future<void> _showReadingForm(BuildContext context) async {
    final controller = HomeKeepScope.of(context);
    final formKey = GlobalKey<FormState>();
    final readingCtrl = TextEditingController();
    final unitCtrl = TextEditingController(text: _type.defaultUnit);
    final rateCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
    var type = _type;
    var readAt = controller.now;

    await showModuleFormSheet(
      context,
      title: 'New meter reading',
      builder: (context, setSheetState) => Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ModuleChoiceChips<MeterType>(
              options: MeterType.values,
              selected: type,
              labelOf: (t) => t.label,
              onChanged: (t) => setSheetState(() {
                type = t;
                unitCtrl.text = t.defaultUnit;
              }),
            ),
            ModuleTextField(
              controller: readingCtrl,
              label: 'Meter reading',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: (v) =>
                  double.tryParse(v ?? '') == null ? 'Enter a number' : null,
            ),
            ModuleTextField(controller: unitCtrl, label: 'Unit'),
            ModuleDateField(
              label: 'Read date',
              value: readAt,
              allowClear: false,
              onChanged: (d) => setSheetState(() => readAt = d ?? readAt),
            ),
            ModuleTextField(
              controller: rateCtrl,
              label: 'Cost per unit (optional)',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? null
                  : (double.tryParse(v) == null ? 'Enter a number' : null),
            ),
            ModuleTextField(
              controller: notesCtrl,
              label: 'Notes (optional)',
              maxLines: 2,
            ),
          ],
        ),
      ),
      onSave: () async {
        if (!(formKey.currentState?.validate() ?? false)) return false;
        await controller.createMeterReading(
          MeterReadingDraft(
            meterType: type,
            reading: double.parse(readingCtrl.text),
            unit: unitCtrl.text,
            readAt: readAt,
            costPerUnit: double.tryParse(rateCtrl.text),
            notes: notesCtrl.text,
          ),
        );
        if (mounted) setState(() => _type = type);
        return true;
      },
    );
  }
}
