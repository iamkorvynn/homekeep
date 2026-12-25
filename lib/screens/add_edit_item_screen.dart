import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../data/homekeep_repository.dart';
import '../domain/logic/date_utils.dart';
import '../domain/logic/validators.dart';
import '../domain/models/home_records.dart';
import '../domain/models/item_category.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/home_icons.dart';
import '../widgets/item_photo.dart';
import '../widgets/phosphor_shim.dart';
import 'form_sheets.dart';

/// Full validated form for adding or editing an appliance or home system.
class AddEditItemScreen extends StatefulWidget {
  const AddEditItemScreen({
    super.key,
    this.existing,
    this.initialRoomId,
  });

  final HomeItemRecord? existing;
  final int? initialRoomId;

  @override
  State<AddEditItemScreen> createState() => _AddEditItemScreenState();
}

class _AddEditItemScreenState extends State<AddEditItemScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _brandController;
  late final TextEditingController _modelController;
  late final TextEditingController _serialController;
  late final TextEditingController _priceController;
  late final TextEditingController _notesController;

  late ItemCategory _category;
  int? _roomId;
  DateTime? _purchaseDate;
  DateTime? _warrantyExpiryDate;
  String? _photoPath;
  String? _dateRangeError;
  int _shakeCount = 0;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nameController = TextEditingController(text: e?.name ?? '');
    _brandController = TextEditingController(text: e?.brand ?? '');
    _modelController = TextEditingController(text: e?.model ?? '');
    _serialController = TextEditingController(text: e?.serialNumber ?? '');
    _priceController = TextEditingController(
      text: e?.purchasePrice == null ? '' : e!.purchasePrice!.toStringAsFixed(2),
    );
    _notesController = TextEditingController(text: e?.notes ?? '');
    _category = e?.category ?? ItemCategory.appliance;
    _roomId = e?.roomId ?? widget.initialRoomId;
    _purchaseDate = e?.purchaseDate;
    _warrantyExpiryDate = e?.warrantyExpiryDate;
    _photoPath = e?.photoPath;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _brandController.dispose();
    _modelController.dispose();
    _serialController.dispose();
    _priceController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(source: ImageSource.gallery);
      if (picked != null && mounted) {
        setState(() => _photoPath = picked.path);
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open image picker.')),
        );
      }
    }
  }

  Future<void> _pickPurchaseDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _purchaseDate ?? DateTime.now(),
      firstDate: DateTime(1970),
      lastDate: DateTime.now(),
    );
    if (picked != null && mounted) {
      setState(() {
        _purchaseDate = HomeDateUtils.dateOnly(picked);
        _dateRangeError =
            HomeValidators.warrantyRange(_purchaseDate, _warrantyExpiryDate);
      });
    }
  }

  Future<void> _pickWarrantyDate() async {
    final initial = _warrantyExpiryDate ??
        (_purchaseDate != null
            ? HomeDateUtils.addDays(_purchaseDate!, 365)
            : HomeDateUtils.addDays(DateTime.now(), 365));
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1970),
      lastDate: DateTime(2100),
    );
    if (picked != null && mounted) {
      setState(() {
        _warrantyExpiryDate = HomeDateUtils.dateOnly(picked);
        _dateRangeError =
            HomeValidators.warrantyRange(_purchaseDate, _warrantyExpiryDate);
      });
    }
  }

  Future<void> _save() async {
    final formOk = _formKey.currentState!.validate();
    final rangeErr =
        HomeValidators.warrantyRange(_purchaseDate, _warrantyExpiryDate);
    setState(() => _dateRangeError = rangeErr);
    if (!formOk || rangeErr != null) {
      setState(() => _shakeCount++);
      return;
    }

    setState(() => _saving = true);
    final controller = HomeKeepScope.of(context);
    final draft = HomeItemDraft(
      name: _nameController.text.trim(),
      roomId: _roomId,
      category: _category,
      brand: _brandController.text.trim(),
      model: _modelController.text.trim(),
      serialNumber: _serialController.text.trim(),
      purchaseDate: _purchaseDate,
      purchasePrice: HomeValidators.parseCost(_priceController.text),
      warrantyExpiryDate: _warrantyExpiryDate,
      photoPath: _photoPath,
      notes: _notesController.text.trim(),
      isArchived: widget.existing?.isArchived ?? false,
    );

    if (widget.existing == null) {
      final newId = await controller.createItem(draft);
      if (mounted) Navigator.of(context).pop(newId);
    } else {
      await controller.updateItem(widget.existing!.id, draft);
      if (mounted) Navigator.of(context).pop(widget.existing!.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final rooms = controller.rooms;
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final isEdit = widget.existing != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit item' : 'Add item'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            HomeTheme.screenPadding,
            8,
            HomeTheme.screenPadding,
            110,
          ),
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: _pickPhoto,
                  child: ItemPhoto(
                    category: _category,
                    photoPath: _photoPath,
                    size: 74,
                    borderRadius: 20,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      OutlinedButton.icon(
                        onPressed: _pickPhoto,
                        icon: const PhosphorIcon(
                          PhosphorIconsRegular.camera,
                          size: 18,
                        ),
                        label: Text(
                          _photoPath == null ? 'Add photo' : 'Change photo',
                        ),
                      ),
                      if (_photoPath != null)
                        TextButton(
                          onPressed: () => setState(() => _photoPath = null),
                          child: const Text('Remove photo'),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            ShakingField(
              triggerCount: _shakeCount,
              child: TextFormField(
                controller: _nameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Item name *',
                  hintText: 'e.g. Furnace, Dishwasher, Water heater',
                ),
                validator: HomeValidators.itemName,
              ),
            ),
            const SizedBox(height: 16),
            Text('Category', style: textTheme.labelMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final cat in ItemCategory.values)
                  ChoiceChip(
                    showCheckmark: false,
                    selected: _category == cat,
                    avatar: PhosphorIcon(
                      HomeIcons.forCategoryRegular(cat),
                      size: 17,
                      color: _category == cat
                          ? scheme.onPrimary
                          : scheme.onSurface,
                    ),
                    label: Text(cat.label),
                    onSelected: (_) => setState(() => _category = cat),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<int?>(
                    initialValue:
                        rooms.any((r) => r.id == _roomId) ? _roomId : null,
                    decoration: const InputDecoration(
                      labelText: 'Room / area',
                    ),
                    items: [
                      const DropdownMenuItem<int?>(
                        value: null,
                        child: Text('Unassigned'),
                      ),
                      for (final r in rooms)
                        DropdownMenuItem<int?>(
                          value: r.id,
                          child: Text(r.name),
                        ),
                    ],
                    onChanged: (val) => setState(() => _roomId = val),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton.outlined(
                  tooltip: 'Create new room',
                  onPressed: () async {
                    final createdId = await showRoomFormSheet(context);
                    if (createdId != null && mounted) {
                      setState(() => _roomId = createdId);
                    }
                  },
                  icon: const PhosphorIcon(PhosphorIconsRegular.plus, size: 18),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _brandController,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(labelText: 'Brand'),
                    validator: (v) =>
                        HomeValidators.optionalShortField(v, 'brand'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _modelController,
                    decoration: const InputDecoration(labelText: 'Model'),
                    validator: (v) =>
                        HomeValidators.optionalShortField(v, 'model'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _serialController,
                    decoration: const InputDecoration(
                      labelText: 'Serial number',
                    ),
                    validator: (v) =>
                        HomeValidators.optionalShortField(v, 'serial number'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _priceController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: 'Price (${controller.currency.symbol})',
                    ),
                    validator: (v) =>
                        HomeValidators.optionalCost(v, label: 'price'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _OptionalDateButton(
                    label: 'Purchase date',
                    value: _purchaseDate,
                    onTap: _pickPurchaseDate,
                    onClear: () => setState(() {
                      _purchaseDate = null;
                      _dateRangeError = null;
                    }),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _OptionalDateButton(
                    label: 'Warranty expiry',
                    value: _warrantyExpiryDate,
                    onTap: _pickWarrantyDate,
                    onClear: () => setState(() {
                      _warrantyExpiryDate = null;
                      _dateRangeError = null;
                    }),
                  ),
                ),
              ],
            ),
            if (_dateRangeError != null) ...[
              const SizedBox(height: 8),
              Text(
                _dateRangeError!,
                style: textTheme.bodySmall?.copyWith(
                  color: HomeColors.rustText(context),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
            const SizedBox(height: 16),
            TextFormField(
              controller: _notesController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Notes (optional)',
                hintText: 'Filter dimensions, purchase store, warranty terms',
              ),
              validator: HomeValidators.optionalNotes,
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
          child: FilledButton(
            onPressed: _saving ? null : _save,
            child: Text(isEdit ? 'Save changes' : 'Save item'),
          ),
        ),
      ),
    );
  }
}

class _OptionalDateButton extends StatelessWidget {
  const _OptionalDateButton({
    required this.label,
    required this.value,
    required this.onTap,
    required this.onClear,
  });

  final String label;
  final DateTime? value;
  final VoidCallback onTap;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: value == null
              ? Padding(
                  padding: const EdgeInsets.all(12),
                  child: PhosphorIcon(
                    PhosphorIconsRegular.calendarBlank,
                    size: 18,
                    color: scheme.onSurfaceVariant,
                  ),
                )
              : IconButton(
                  tooltip: 'Clear date',
                  onPressed: onClear,
                  icon: PhosphorIcon(
                    PhosphorIconsRegular.x,
                    size: 16,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
        ),
        child: Text(
          value == null
              ? 'Not set'
              : HomeDateUtils.formatShort(value!, includeYear: true),
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: value == null ? scheme.onSurfaceVariant : scheme.onSurface,
              ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
