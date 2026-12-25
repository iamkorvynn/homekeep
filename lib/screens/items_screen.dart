import 'package:material_ui/material_ui.dart';

import '../data/saved_filter_repository.dart';
import '../domain/logic/item_query.dart';
import '../domain/models/item_category.dart';
import '../state/homekeep_controller.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/empty_state.dart';
import '../widgets/home_illustrations.dart';
import '../widgets/item_card.dart';
import '../widgets/module_widgets.dart';
import '../widgets/phosphor_shim.dart';
import 'add_edit_item_screen.dart';
import 'form_sheets.dart';
import 'item_detail_screen.dart';
import 'rooms_screen.dart';

/// Searchable, filterable, sortable list of appliances and home systems.
class ItemsScreen extends StatefulWidget {
  const ItemsScreen({super.key, this.initialRoomId});

  final int? initialRoomId;

  @override
  State<ItemsScreen> createState() => _ItemsScreenState();
}

class _ItemsScreenState extends State<ItemsScreen> {
  final _searchController = TextEditingController();
  late ItemFilter _filter;

  @override
  void initState() {
    super.initState();
    _filter = ItemFilter(roomId: widget.initialRoomId);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openSort() async {
    final selected = await showSortSheet(context, _filter.sort);
    if (selected != null && mounted) {
      setState(() => _filter = _filter.copyWith(sort: selected));
    }
  }

  Future<void> _saveCurrentFilter() async {
    final controller = HomeKeepScope.of(context);
    final nameCtrl = TextEditingController();
    await showModuleFormSheet(
      context,
      title: 'Save filter',
      builder: (context, setSheetState) => ModuleTextField(
        controller: nameCtrl,
        label: 'Filter name',
        hint: 'e.g. Kitchen appliances',
      ),
      onSave: () async {
        if (nameCtrl.text.trim().isEmpty) return false;
        await controller.createSavedFilter(
          SavedFilterDraft.fromFilter(nameCtrl.text, _filter),
        );
        return true;
      },
    );
  }

  void _applySavedFilter(int savedFilterId) {
    final controller = HomeKeepScope.of(context);
    final matches = controller.savedFilters
        .where((f) => f.id == savedFilterId)
        .toList();
    if (matches.isEmpty) return;
    final saved = matches.first;
    _searchController.text = saved.query;
    setState(() => _filter = saved.toItemFilter());
  }

  void _clearFilters() {
    _searchController.clear();
    setState(() {
      _filter = ItemFilter(sort: _filter.sort);
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final rooms = controller.rooms;
    final allItems = controller.items;
    final results = controller.queryItems(_filter);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('Items'),
        actions: [
          TextButton.icon(
            onPressed: () => Navigator.of(context).push(
              HomePageRoute(
                builder: (_) => RoomsScreen(
                  onOpenRoomItems: (roomId) {
                    Navigator.of(context).pop();
                    setState(
                      () => _filter = _filter.copyWith(
                        roomId: roomId,
                        unassignedOnly: false,
                      ),
                    );
                  },
                ),
              ),
            ),
            icon: const PhosphorIcon(PhosphorIconsRegular.door, size: 18),
            label: const Text('Rooms'),
          ),
          IconButton(
            tooltip: 'Sort items',
            onPressed: _openSort,
            icon: const PhosphorIcon(
              PhosphorIconsRegular.sortAscending,
              size: 22,
            ),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: allItems.isEmpty
          ? EmptyState(
              kind: HomeIllustrationKind.emptyItems,
              title: 'No items yet',
              message: 'Track appliances, HVAC units, plumbing, electrical panels, and warranty details in one place.',
              ctaLabel: 'Add your first item',
              onCta: () => Navigator.of(context).push(
                HomePageRoute(
                  builder: (_) => const AddEditItemScreen(),
                  slideFromBottom: true,
                ),
              ),
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    HomeTheme.screenPadding,
                    4,
                    HomeTheme.screenPadding,
                    10,
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (val) =>
                        setState(() => _filter = _filter.copyWith(query: val)),
                    decoration: InputDecoration(
                      hintText: 'Search name, brand, model, serial, room',
                      prefixIcon: const Padding(
                        padding: EdgeInsets.all(12),
                        child: PhosphorIcon(
                          PhosphorIconsRegular.magnifyingGlass,
                          size: 18,
                        ),
                      ),
                      suffixIcon: _filter.query.isNotEmpty
                          ? IconButton(
                              tooltip: 'Clear search',
                              onPressed: () {
                                _searchController.clear();
                                setState(
                                  () => _filter = _filter.copyWith(query: ''),
                                );
                              },
                              icon: const PhosphorIcon(
                                PhosphorIconsRegular.x,
                                size: 16,
                              ),
                            )
                          : null,
                    ),
                  ),
                ),
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: HomeTheme.screenPadding,
                    ),
                    children: [
                      FilterChip(
                        label: const Text('All'),
                        selected:
                            _filter.roomId == null &&
                            !_filter.unassignedOnly &&
                            _filter.category == null,
                        onSelected: (_) => setState(
                          () => _filter = _filter.copyWith(
                            clearRoom: true,
                            clearCategory: true,
                            unassignedOnly: false,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      for (final room in rooms) ...[
                        FilterChip(
                          label: Text(room.name),
                          selected: _filter.roomId == room.id,
                          onSelected: (selected) => setState(
                            () => _filter = _filter.copyWith(
                              roomId: selected ? room.id : null,
                              clearRoom: !selected,
                              unassignedOnly: false,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                      ],
                      FilterChip(
                        label: const Text('Archived'),
                        selected: _filter.includeArchived,
                        onSelected: (selected) => setState(
                          () => _filter = _filter.copyWith(
                            includeArchived: selected,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: HomeTheme.screenPadding,
                    ),
                    children: [
                      for (final cat in ItemCategory.values) ...[
                        ChoiceChip(
                          showCheckmark: false,
                          label: Text(cat.shortLabel),
                          selected: _filter.category == cat,
                          onSelected: (selected) => setState(
                            () => _filter = _filter.copyWith(
                              category: selected ? cat : null,
                              clearCategory: !selected,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                      ],
                    ],
                  ),
                ),
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: HomeTheme.screenPadding,
                    ),
                    children: [
                      ActionChip(
                        avatar: const PhosphorIcon(
                          PhosphorIconsRegular.funnel,
                          size: 16,
                        ),
                        label: const Text('Save filter'),
                        onPressed: _saveCurrentFilter,
                      ),
                      const SizedBox(width: 8),
                      for (final saved in controller.savedFilters) ...[
                        InputChip(
                          label: Text(saved.name),
                          onPressed: () => _applySavedFilter(saved.id),
                          onDeleted: () async {
                            final ok = await confirmModuleDelete(
                              context,
                              title: 'Delete saved filter?',
                              message: '"${saved.name}" will be removed.',
                            );
                            if (ok) {
                              await controller.deleteSavedFilter(saved.id);
                            }
                          },
                        ),
                        const SizedBox(width: 8),
                      ],
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    HomeTheme.screenPadding,
                    10,
                    HomeTheme.screenPadding,
                    6,
                  ),
                  child: Row(
                    children: [
                      Text(
                        '${results.length} ${results.length == 1 ? "item" : "items"} · ${_filter.sort.label}',
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(color: scheme.onSurfaceVariant),
                      ),
                      const Spacer(),
                      if (_filter.hasActiveFilters)
                        TextButton(
                          onPressed: _clearFilters,
                          child: const Text('Reset'),
                        ),
                    ],
                  ),
                ),
                Expanded(
                  child: results.isEmpty
                      ? EmptyState(
                          kind: HomeIllustrationKind.emptyItems,
                          title: 'No matching items',
                          message: 'Try adjusting your search or clearing the active filters.',
                          ctaLabel: 'Clear filters',
                          onCta: _clearFilters,
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(
                            HomeTheme.screenPadding,
                            4,
                            HomeTheme.screenPadding,
                            104,
                          ),
                          itemCount: results.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final summary = results[index];
                            return FadeSlideEntrance(
                              delay: Duration(
                                milliseconds: (index.clamp(0, 8)) * 35,
                              ),
                              child: ItemCard(
                                summary: summary,
                                now: controller.now,
                                onTap: () => Navigator.of(context).push(
                                  HomePageRoute(
                                    builder: (_) => ItemDetailScreen(
                                      itemId: summary.item.id,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}
