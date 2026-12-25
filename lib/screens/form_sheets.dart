import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../data/homekeep_repository.dart';
import '../domain/logic/date_utils.dart';
import '../domain/logic/item_query.dart';
import '../domain/logic/validators.dart';
import '../domain/models/document_type.dart';
import '../domain/models/home_records.dart';
import '../domain/models/room_icon.dart';
import '../domain/models/service_type.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/home_icons.dart';
import '../widgets/phosphor_shim.dart';

enum QuickAddAction { item, room, task, service }

/// Opens the quick-add bottom sheet launched from the shell FAB.
Future<QuickAddAction?> showQuickAddSheet(BuildContext context) {
  return showModalBottomSheet<QuickAddAction>(
    context: context,
    builder: (ctx) {
      final textTheme = Theme.of(ctx).textTheme;
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Quick add', style: textTheme.headlineSmall),
              const SizedBox(height: 12),
              _QuickActionTile(
                icon: PhosphorIconsDuotone.washingMachine,
                title: 'Add item',
                subtitle: 'Appliance, HVAC, plumbing, or home system',
                onTap: () => Navigator.of(ctx).pop(QuickAddAction.item),
              ),
              _QuickActionTile(
                icon: PhosphorIconsDuotone.house,
                title: 'Add room or area',
                subtitle: 'Group appliances and maintenance tasks',
                onTap: () => Navigator.of(ctx).pop(QuickAddAction.room),
              ),
              _QuickActionTile(
                icon: PhosphorIconsDuotone.calendarCheck,
                title: 'Add maintenance task',
                subtitle: 'Recurring reminder for an item, room, or home',
                onTap: () => Navigator.of(ctx).pop(QuickAddAction.task),
              ),
              _QuickActionTile(
                icon: PhosphorIconsDuotone.receipt,
                title: 'Log service or repair',
                subtitle: 'Record work done, cost, and provider',
                onTap: () => Navigator.of(ctx).pop(QuickAddAction.service),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final PhosphorIconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: scheme.surfaceContainer,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(
          child: PhosphorIcon(
            icon,
            size: 22,
            color: scheme.onSurface,
            duotoneSecondaryColor: HomeColors.brass,
          ),
        ),
      ),
      title: Text(title, style: textTheme.titleSmall),
      subtitle: Text(subtitle, style: textTheme.bodySmall),
      trailing: PhosphorIcon(
        PhosphorIconsRegular.caretRight,
        size: 16,
        color: HomeColors.brassText(context),
      ),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    );
  }
}

/// Opens the sort options sheet for the items list.
Future<ItemSort?> showSortSheet(BuildContext context, ItemSort current) {
  return showModalBottomSheet<ItemSort>(
    context: context,
    builder: (ctx) {
      final textTheme = Theme.of(ctx).textTheme;
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Sort items by', style: textTheme.headlineSmall),
              const SizedBox(height: 8),
              for (final option in ItemSort.values)
                ListTile(
                  title: Text(option.label, style: textTheme.titleSmall),
                  trailing: option == current
                      ? PhosphorIcon(
                          PhosphorIconsBold.check,
                          size: 18,
                          color: HomeColors.brassText(ctx),
                        )
                      : null,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  onTap: () => Navigator.of(ctx).pop(option),
                ),
            ],
          ),
        ),
      );
    },
  );
}

/// Shows actions (complete, snooze, skip, edit, delete) for a task.
Future<void> showTaskActionsSheet(
  BuildContext context,
  ScheduledTaskView taskView, {
  required VoidCallback onCompleteWithUndo,
  required VoidCallback onSkipWithUndo,
}) async {
  final controller = HomeKeepScope.of(context);
  await showModalBottomSheet<void>(
    context: context,
    builder: (ctx) {
      final textTheme = Theme.of(ctx).textTheme;
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(taskView.task.title, style: textTheme.headlineSmall),
              const SizedBox(height: 2),
              Text(
                '${taskView.contextLabel} · Due ${HomeDateUtils.formatShort(taskView.effectiveDueDate, includeYear: true)}',
                style: textTheme.bodySmall,
              ),
              const SizedBox(height: 14),
              ListTile(
                leading: PhosphorIcon(
                  PhosphorIconsRegular.checkCircle,
                  color: HomeColors.mossText(ctx),
                ),
                title: const Text('Mark complete'),
                subtitle: const Text('Advances schedule & logs service entry'),
                onTap: () {
                  Navigator.of(ctx).pop();
                  onCompleteWithUndo();
                },
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Snooze task', style: textTheme.labelMedium),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final days in const [1, 3, 7, 14])
                          ActionChip(
                            label: Text('+$days ${days == 1 ? "day" : "days"}'),
                            onPressed: () async {
                              await controller.snoozeTask(
                                taskId: taskView.task.id,
                                days: days,
                              );
                              if (ctx.mounted) Navigator.of(ctx).pop();
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Snoozed "${taskView.task.title}" by $days ${days == 1 ? "day" : "days"}.',
                                    ),
                                  ),
                                );
                              }
                            },
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: PhosphorIcon(
                  PhosphorIconsRegular.skipForward,
                  color: HomeColors.brassText(ctx),
                ),
                title: const Text('Skip this occurrence'),
                subtitle: const Text('Advances schedule & logs as skipped'),
                onTap: () {
                  Navigator.of(ctx).pop();
                  onSkipWithUndo();
                },
              ),
              ListTile(
                leading: const PhosphorIcon(PhosphorIconsRegular.pencilSimple),
                title: const Text('Edit task'),
                onTap: () {
                  Navigator.of(ctx).pop();
                  showTaskFormSheet(context, existing: taskView.task);
                },
              ),
              ListTile(
                leading: PhosphorIcon(
                  PhosphorIconsRegular.trash,
                  color: HomeColors.rustText(ctx),
                ),
                title: Text(
                  'Delete task',
                  style: TextStyle(color: HomeColors.rustText(ctx)),
                ),
                onTap: () async {
                  Navigator.of(ctx).pop();
                  await controller.deleteTask(taskView.task.id);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Deleted "${taskView.task.title}".'),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}

/// Modal bottom sheet to add or edit a room/area.
Future<int?> showRoomFormSheet(
  BuildContext context, {
  RoomRecord? existing,
}) {
  return showModalBottomSheet<int>(
    context: context,
    isScrollControlled: true,
    builder: (ctx) => _RoomFormSheet(existing: existing),
  );
}

class _RoomFormSheet extends StatefulWidget {
  const _RoomFormSheet({this.existing});

  final RoomRecord? existing;

  @override
  State<_RoomFormSheet> createState() => _RoomFormSheetState();
}

class _RoomFormSheetState extends State<_RoomFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _notesController;
  late RoomIconKey _iconKey;
  int _shakeCount = 0;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.existing?.name ?? '');
    _notesController =
        TextEditingController(text: widget.existing?.notes ?? '');
    _iconKey = widget.existing?.iconKey ?? RoomIconKey.house;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      setState(() => _shakeCount++);
      return;
    }
    final controller = HomeKeepScope.of(context);
    final draft = RoomDraft(
      name: _nameController.text.trim(),
      iconKey: _iconKey,
      notes: _notesController.text.trim(),
    );
    int? savedId;
    if (widget.existing == null) {
      savedId = await controller.createRoom(draft);
    } else {
      await controller.updateRoom(widget.existing!.id, draft);
      savedId = widget.existing!.id;
    }
    if (mounted) Navigator.of(context).pop(savedId);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, bottomInset + 20),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.existing == null ? 'Add room or area' : 'Edit room',
                style: textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              ShakingField(
                triggerCount: _shakeCount,
                child: TextFormField(
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Room name *',
                    hintText: 'e.g. Kitchen, Basement, Garage',
                  ),
                  validator: HomeValidators.roomName,
                ),
              ),
              const SizedBox(height: 16),
              Text('Icon', style: textTheme.labelMedium),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final key in RoomIconKey.values)
                    ChoiceChip(
                      showCheckmark: false,
                      selected: _iconKey == key,
                      avatar: PhosphorIcon(
                        HomeIcons.forRoom(key),
                        size: 18,
                        color: _iconKey == key
                            ? scheme.onPrimary
                            : scheme.onSurface,
                        duotoneSecondaryColor: HomeColors.brass,
                      ),
                      label: Text(key.label),
                      onSelected: (_) => setState(() => _iconKey = key),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _notesController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                  hintText: 'Floor level, paint code, shutoff location',
                ),
                validator: HomeValidators.optionalNotes,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _save,
                  child: Text(
                    widget.existing == null ? 'Save room' : 'Update room',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Modal bottom sheet to add or edit a recurring maintenance task.
Future<void> showTaskFormSheet(
  BuildContext context, {
  MaintenanceTaskRecord? existing,
  int? initialItemId,
  int? initialRoomId,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (ctx) => _TaskFormSheet(
      existing: existing,
      initialItemId: initialItemId,
      initialRoomId: initialRoomId,
    ),
  );
}

class _TaskFormSheet extends StatefulWidget {
  const _TaskFormSheet({
    this.existing,
    this.initialItemId,
    this.initialRoomId,
  });

  final MaintenanceTaskRecord? existing;
  final int? initialItemId;
  final int? initialRoomId;

  @override
  State<_TaskFormSheet> createState() => _TaskFormSheetState();
}

class _TaskFormSheetState extends State<_TaskFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _intervalController;
  late final TextEditingController _notesController;
  int? _itemId;
  int? _roomId;
  late DateTime _nextDueDate;
  int _shakeCount = 0;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _titleController = TextEditingController(text: e?.title ?? '');
    _intervalController =
        TextEditingController(text: '${e?.intervalDays ?? 90}');
    _notesController = TextEditingController(text: e?.notes ?? '');
    _itemId = e?.itemId ?? widget.initialItemId;
    _roomId = e?.roomId ?? widget.initialRoomId;
    _nextDueDate = e?.nextDueAt ?? HomeDateUtils.dateOnly(DateTime.now());
  }

  @override
  void dispose() {
    _titleController.dispose();
    _intervalController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDueDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _nextDueDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && mounted) {
      setState(() => _nextDueDate = HomeDateUtils.dateOnly(picked));
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      setState(() => _shakeCount++);
      return;
    }
    final controller = HomeKeepScope.of(context);
    final interval = int.parse(_intervalController.text.trim());
    final draft = MaintenanceTaskDraft(
      itemId: _itemId,
      roomId: _itemId != null ? null : _roomId,
      title: _titleController.text.trim(),
      intervalDays: interval,
      startDate: widget.existing?.startDate ?? _nextDueDate,
      nextDueAt: _nextDueDate,
      notes: _notesController.text.trim(),
      isEnabled: widget.existing?.isEnabled ?? true,
    );
    if (widget.existing == null) {
      await controller.createTask(draft);
    } else {
      await controller.updateTask(widget.existing!.id, draft);
    }
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final items = controller.activeItems;
    final rooms = controller.rooms;
    final textTheme = Theme.of(context).textTheme;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, bottomInset + 20),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.existing == null
                    ? 'Add maintenance task'
                    : 'Edit maintenance task',
                style: textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              ShakingField(
                triggerCount: _shakeCount,
                child: TextFormField(
                  controller: _titleController,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    labelText: 'Task title *',
                    hintText: 'e.g. Replace air filter, Test alarm battery',
                  ),
                  validator: HomeValidators.taskTitle,
                ),
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<int?>(
                initialValue: items.any((i) => i.id == _itemId) ? _itemId : null,
                decoration: const InputDecoration(
                  labelText: 'Appliance / item (optional)',
                ),
                items: [
                  const DropdownMenuItem<int?>(
                    value: null,
                    child: Text('None (room or whole home)'),
                  ),
                  for (final item in items)
                    DropdownMenuItem<int?>(
                      value: item.id,
                      child: Text(item.name),
                    ),
                ],
                onChanged: (val) => setState(() {
                  _itemId = val;
                  if (val != null) _roomId = null;
                }),
              ),
              if (_itemId == null && rooms.isNotEmpty) ...[
                const SizedBox(height: 14),
                DropdownButtonFormField<int?>(
                  initialValue:
                      rooms.any((r) => r.id == _roomId) ? _roomId : null,
                  decoration: const InputDecoration(
                    labelText: 'Room / area (optional)',
                  ),
                  items: [
                    const DropdownMenuItem<int?>(
                      value: null,
                      child: Text('Whole home'),
                    ),
                    for (final room in rooms)
                      DropdownMenuItem<int?>(
                        value: room.id,
                        child: Text(room.name),
                      ),
                  ],
                  onChanged: (val) => setState(() => _roomId = val),
                ),
              ],
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _intervalController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Repeat every (days) *',
                      ),
                      validator: HomeValidators.intervalDays,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _DatePickerField(
                      label: 'Next due',
                      value: _nextDueDate,
                      onTap: _pickDueDate,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                children: [
                  for (final preset in const [30, 90, 180, 365])
                    ActionChip(
                      label: Text(HomeDateUtils.intervalLabel(preset)),
                      onPressed: () => setState(
                        () => _intervalController.text = '$preset',
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _notesController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                  hintText: 'Part size, filter model, steps',
                ),
                validator: HomeValidators.optionalNotes,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _save,
                  child: Text(
                    widget.existing == null ? 'Save task' : 'Update task',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Modal bottom sheet to add a service/repair history entry.
Future<void> showServiceLogFormSheet(
  BuildContext context, {
  int? initialItemId,
  int? initialRoomId,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (ctx) => _ServiceLogFormSheet(
      initialItemId: initialItemId,
      initialRoomId: initialRoomId,
    ),
  );
}

class _ServiceLogFormSheet extends StatefulWidget {
  const _ServiceLogFormSheet({this.initialItemId, this.initialRoomId});

  final int? initialItemId;
  final int? initialRoomId;

  @override
  State<_ServiceLogFormSheet> createState() => _ServiceLogFormSheetState();
}

class _ServiceLogFormSheetState extends State<_ServiceLogFormSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _costController = TextEditingController();
  final _providerController = TextEditingController();
  final _notesController = TextEditingController();
  ServiceType _serviceType = ServiceType.maintenance;
  DateTime _performedAt = HomeDateUtils.dateOnly(DateTime.now());
  int? _itemId;
  int _shakeCount = 0;

  @override
  void initState() {
    super.initState();
    _itemId = widget.initialItemId;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _costController.dispose();
    _providerController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _performedAt,
      firstDate: DateTime(1990),
      lastDate: DateTime.now(),
    );
    if (picked != null && mounted) {
      setState(() => _performedAt = HomeDateUtils.dateOnly(picked));
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      setState(() => _shakeCount++);
      return;
    }
    final controller = HomeKeepScope.of(context);
    final cost = HomeValidators.parseCost(_costController.text);
    await controller.createServiceLog(
      ServiceLogDraft(
        itemId: _itemId,
        roomId: widget.initialRoomId,
        title: _titleController.text.trim(),
        serviceType: _serviceType,
        performedAt: _performedAt,
        cost: cost,
        provider: _providerController.text.trim(),
        notes: _notesController.text.trim(),
      ),
    );
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final items = controller.items;
    final textTheme = Theme.of(context).textTheme;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, bottomInset + 20),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Log service or repair', style: textTheme.headlineSmall),
              const SizedBox(height: 16),
              ShakingField(
                triggerCount: _shakeCount,
                child: TextFormField(
                  controller: _titleController,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    labelText: 'Title *',
                    hintText: 'e.g. Annual tune-up, Valve replacement',
                  ),
                  validator: HomeValidators.serviceTitle,
                ),
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<int?>(
                initialValue: items.any((i) => i.id == _itemId) ? _itemId : null,
                decoration: const InputDecoration(
                  labelText: 'Item (optional)',
                ),
                items: [
                  const DropdownMenuItem<int?>(
                    value: null,
                    child: Text('General home service'),
                  ),
                  for (final item in items)
                    DropdownMenuItem<int?>(
                      value: item.id,
                      child: Text(item.name),
                    ),
                ],
                onChanged: (val) => setState(() => _itemId = val),
              ),
              const SizedBox(height: 14),
              Text('Type', style: textTheme.labelMedium),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final type in ServiceType.values)
                    ChoiceChip(
                      label: Text(type.label),
                      selected: _serviceType == type,
                      onSelected: (_) => setState(() => _serviceType = type),
                    ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _DatePickerField(
                      label: 'Date',
                      value: _performedAt,
                      onTap: _pickDate,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _costController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: 'Cost (${controller.currency.symbol})',
                        hintText: '0.00',
                      ),
                      validator: (v) =>
                          HomeValidators.optionalCost(v, label: 'cost'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _providerController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Provider / technician (optional)',
                ),
                validator: (v) =>
                    HomeValidators.optionalShortField(v, 'provider'),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _notesController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                ),
                validator: HomeValidators.optionalNotes,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _save,
                  child: const Text('Save entry'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Modal bottom sheet to attach a document or note record to an item.
Future<void> showDocumentFormSheet(
  BuildContext context, {
  required int itemId,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (ctx) => _DocumentFormSheet(itemId: itemId),
  );
}

class _DocumentFormSheet extends StatefulWidget {
  const _DocumentFormSheet({required this.itemId});

  final int itemId;

  @override
  State<_DocumentFormSheet> createState() => _DocumentFormSheetState();
}

class _DocumentFormSheetState extends State<_DocumentFormSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _notesController = TextEditingController();
  DocumentType _docType = DocumentType.receipt;
  DateTime _date = HomeDateUtils.dateOnly(DateTime.now());
  String? _filePath;
  int _shakeCount = 0;

  @override
  void dispose() {
    _titleController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickFileImage() async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(source: ImageSource.gallery);
      if (picked != null && mounted) {
        setState(() => _filePath = picked.path);
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open image picker.')),
        );
      }
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(1990),
      lastDate: DateTime(2100),
    );
    if (picked != null && mounted) {
      setState(() => _date = HomeDateUtils.dateOnly(picked));
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      setState(() => _shakeCount++);
      return;
    }
    await HomeKeepScope.of(context).createDocument(
      ItemDocumentDraft(
        itemId: widget.itemId,
        title: _titleController.text.trim(),
        docType: _docType,
        date: _date,
        filePath: _filePath,
        notes: _notesController.text.trim(),
      ),
    );
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, bottomInset + 20),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Add document or note', style: textTheme.headlineSmall),
              const SizedBox(height: 16),
              ShakingField(
                triggerCount: _shakeCount,
                child: TextFormField(
                  controller: _titleController,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    labelText: 'Title *',
                    hintText: 'e.g. Owner manual, Warranty receipt',
                  ),
                  validator: HomeValidators.documentTitle,
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final type in DocumentType.values)
                    ChoiceChip(
                      label: Text(type.label),
                      selected: _docType == type,
                      onSelected: (_) => setState(() => _docType = type),
                    ),
                ],
              ),
              const SizedBox(height: 14),
              _DatePickerField(
                label: 'Document date',
                value: _date,
                onTap: _pickDate,
              ),
              const SizedBox(height: 14),
              OutlinedButton.icon(
                onPressed: _pickFileImage,
                icon: const PhosphorIcon(PhosphorIconsRegular.paperclip, size: 18),
                label: Text(
                  _filePath == null ? 'Attach photo / scan' : 'Attachment selected',
                ),
              ),
              if (_filePath != null) ...[
                const SizedBox(height: 4),
                Text(
                  _filePath!.split('/').last,
                  style: textTheme.bodySmall,
                ),
              ],
              const SizedBox(height: 14),
              TextFormField(
                controller: _notesController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                ),
                validator: HomeValidators.optionalNotes,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _save,
                  child: const Text('Save document'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DatePickerField extends StatelessWidget {
  const _DatePickerField({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final DateTime value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: Padding(
            padding: const EdgeInsets.all(12),
            child: PhosphorIcon(
              PhosphorIconsRegular.calendarBlank,
              size: 18,
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
        child: Text(
          HomeDateUtils.formatShort(value, includeYear: true),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
