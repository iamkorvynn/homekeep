import 'package:material_ui/material_ui.dart';

import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/phosphor_shim.dart';
import 'add_edit_item_screen.dart';
import 'form_sheets.dart';
import 'history_stats_screen.dart';
import 'home_screen.dart';
import 'items_screen.dart';
import 'tasks_screen.dart';
import 'warranties_screen.dart';

/// Root Material 3 navigation shell with 5 tabs and quick-action FAB.
class AppShell extends StatefulWidget {
  const AppShell({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  late int _tabIndex;
  int? _itemsRoomFilterId;
  bool _fabOpen = false;

  @override
  void initState() {
    super.initState();
    _tabIndex = widget.initialIndex;
  }

  void _navigateToTab(int index, {int? roomFilterId}) {
    setState(() {
      _tabIndex = index;
      if (roomFilterId != null) {
        _itemsRoomFilterId = roomFilterId;
      } else if (index != 1) {
        _itemsRoomFilterId = null;
      }
    });
  }

  Future<void> _openQuickActions() async {
    setState(() => _fabOpen = true);
    final action = await showQuickAddSheet(context);
    if (!mounted) return;
    setState(() => _fabOpen = false);
    if (action == null) return;

    switch (action) {
      case QuickAddAction.item:
        await Navigator.of(context).push(
          HomePageRoute(
            builder: (_) => const AddEditItemScreen(),
            slideFromBottom: true,
          ),
        );
      case QuickAddAction.room:
        await showRoomFormSheet(context);
      case QuickAddAction.task:
        await showTaskFormSheet(context);
      case QuickAddAction.service:
        await showServiceLogFormSheet(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    final overdue = controller.overdueCount;
    final soonWarranty = controller.warrantiesExpiringSoonCount;

    final pages = [
      HomeScreen(
        onOpenTab: _navigateToTab,
        onOpenRoomItems: (roomId) => _navigateToTab(1, roomFilterId: roomId),
      ),
      ItemsScreen(
        key: ValueKey('items-room-${_itemsRoomFilterId ?? "all"}'),
        initialRoomId: _itemsRoomFilterId,
      ),
      const TasksScreen(),
      const WarrantiesScreen(),
      const HistoryStatsScreen(),
    ];

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        child: KeyedSubtree(
          key: ValueKey('shell-tab-$_tabIndex'),
          child: pages[_tabIndex],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openQuickActions,
        tooltip: 'Quick add',
        child: AnimatedRotation(
          turns: _fabOpen ? 0.125 : 0.0,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutBack,
          child: const PhosphorIcon(
            PhosphorIconsBold.plus,
            size: 24,
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (i) => _navigateToTab(i),
        destinations: [
          const NavigationDestination(
            icon: PhosphorIcon(PhosphorIconsRegular.house),
            selectedIcon: PhosphorIcon(PhosphorIconsFill.house),
            label: 'Home',
          ),
          const NavigationDestination(
            icon: PhosphorIcon(PhosphorIconsRegular.squaresFour),
            selectedIcon: PhosphorIcon(PhosphorIconsFill.squaresFour),
            label: 'Items',
          ),
          NavigationDestination(
            icon: _BadgeDot(
              count: overdue,
              color: HomeColors.rust,
              child: const PhosphorIcon(PhosphorIconsRegular.calendarCheck),
            ),
            selectedIcon: _BadgeDot(
              count: overdue,
              color: HomeColors.rust,
              child: const PhosphorIcon(PhosphorIconsFill.calendarCheck),
            ),
            label: 'Tasks',
          ),
          NavigationDestination(
            icon: _BadgeDot(
              count: soonWarranty,
              color: HomeColors.brass,
              child: const PhosphorIcon(PhosphorIconsRegular.shieldCheck),
            ),
            selectedIcon: _BadgeDot(
              count: soonWarranty,
              color: HomeColors.brass,
              child: const PhosphorIcon(PhosphorIconsFill.shieldCheck),
            ),
            label: 'Warranty',
          ),
          const NavigationDestination(
            icon: PhosphorIcon(PhosphorIconsRegular.clockCounterClockwise),
            selectedIcon:
                PhosphorIcon(PhosphorIconsFill.clockCounterClockwise),
            label: 'History',
          ),
        ],
      ),
    );
  }
}

class _BadgeDot extends StatelessWidget {
  const _BadgeDot({
    required this.count,
    required this.color,
    required this.child,
  });

  final int count;
  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (count <= 0) return child;
    return Badge.count(
      count: count,
      backgroundColor: color,
      textColor: color == HomeColors.brass ? HomeColors.slate : Colors.white,
      child: child,
    );
  }
}
