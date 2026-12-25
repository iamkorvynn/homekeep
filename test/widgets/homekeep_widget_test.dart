import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/data/homekeep_database.dart';
import 'package:homekeep/data/homekeep_repository.dart';
import 'package:homekeep/domain/models/app_preferences.dart';
import 'package:homekeep/domain/models/document_type.dart';
import 'package:homekeep/domain/models/item_category.dart';
import 'package:homekeep/domain/models/room_icon.dart';
import 'package:homekeep/domain/models/service_type.dart';
import 'package:homekeep/main.dart';
import 'package:homekeep/screens/about_licences_screen.dart';
import 'package:homekeep/screens/add_edit_item_screen.dart';
import 'package:homekeep/screens/app_shell.dart';
import 'package:homekeep/screens/item_detail_screen.dart';
import 'package:homekeep/screens/onboarding_screen.dart';
import 'package:homekeep/screens/rooms_screen.dart';
import 'package:homekeep/screens/settings_screen.dart';
import 'package:homekeep/state/homekeep_controller.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final fixedNow = DateTime(2026, 12, 26, 10, 0);

  late HomeKeepDatabase db;
  late HomeKeepRepository repo;
  late HomeKeepController controller;

  setUp(() async {
    db = HomeKeepDatabase.inMemory();
    repo = HomeKeepRepository(db, clock: () => fixedNow);
    controller = HomeKeepController(repo, clock: () => fixedNow);
    await controller.initialized;
  });

  tearDown(() async {
    controller.dispose();
    await db.close();
  });

  Widget wrap(Widget child) => MediaQuery(
    data: const MediaQueryData(size: Size(412, 915), disableAnimations: true),
    child: HomeKeepApp(controller: controller, home: child),
  );

  Future<void> pumpFrames(WidgetTester tester, {int count = 4}) async {
    for (var i = 0; i < count; i++) {
      await tester.pump(const Duration(milliseconds: 120));
    }
  }

  Future<T> runDb<T>(WidgetTester tester, Future<T> Function() action) async {
    final result = await tester.runAsync(action);
    await tester.runAsync(pumpEventQueue);
    await tester.pump();
    return result as T;
  }

  testWidgets('splash advances to onboarding on first run', (tester) async {
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(412, 915),
          disableAnimations: true,
        ),
        child: HomeKeepApp(controller: controller),
      ),
    );
    expect(find.text('H'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 300));
    await pumpFrames(tester, count: 6);
    expect(find.byType(OnboardingScreen), findsOneWidget);
    expect(find.text('Know your home'), findsOneWidget);
  });

  testWidgets('splash skips onboarding when already completed', (tester) async {
    await runDb(tester, () => controller.completeOnboarding());
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(412, 915),
          disableAnimations: true,
        ),
        child: HomeKeepApp(controller: controller),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    await pumpFrames(tester, count: 6);
    expect(find.byType(AppShell), findsOneWidget);
  });

  testWidgets('onboarding advances across 3 steps and persists completion', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(const OnboardingScreen()));
    await pumpFrames(tester);
    expect(find.text('Know your home'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await pumpFrames(tester, count: 6);
    expect(find.text('Never miss maintenance'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await pumpFrames(tester, count: 6);
    expect(find.text('Warranties & history'), findsOneWidget);

    await tester.tap(find.text('Get started'));
    await tester.runAsync(pumpEventQueue);
    await pumpFrames(tester, count: 6);
    expect(controller.preferences.onboardingCompleted, isTrue);
    expect(find.byType(AppShell), findsOneWidget);
  });

  testWidgets('onboarding Skip immediately opens AppShell', (tester) async {
    await tester.pumpWidget(wrap(const OnboardingScreen()));
    await pumpFrames(tester);

    await tester.tap(find.text('Skip'));
    await tester.runAsync(pumpEventQueue);
    await pumpFrames(tester, count: 6);
    expect(controller.preferences.onboardingCompleted, isTrue);
    expect(find.byType(AppShell), findsOneWidget);
  });

  testWidgets('empty dashboard shows honest empty state with one clear CTA', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(const AppShell()));
    await pumpFrames(tester);
    expect(find.text('Your home log is empty'), findsOneWidget);
    expect(find.text('Add your first item'), findsOneWidget);
  });

  testWidgets('populated dashboard shows counters, urgent tasks, and charts', (
    tester,
  ) async {
    await runDb(tester, () async {
      final roomId = await repo.createRoom(
        const RoomDraft(name: 'Basement', iconKey: RoomIconKey.warehouse),
      );
      final itemId = await repo.createItem(
        HomeItemDraft(
          name: 'Furnace',
          roomId: roomId,
          category: ItemCategory.hvac,
          warrantyExpiryDate: DateTime(2027, 1, 10),
        ),
      );
      await repo.createTask(
        MaintenanceTaskDraft(
          itemId: itemId,
          title: 'Replace air filter',
          intervalDays: 90,
          startDate: DateTime(2026, 12, 20),
          nextDueAt: DateTime(2026, 12, 20),
        ),
      );
      await repo.createServiceLog(
        ServiceLogDraft(
          itemId: itemId,
          title: 'Annual tune-up',
          serviceType: ServiceType.maintenance,
          performedAt: fixedNow,
          cost: 185,
          provider: 'Air Pros',
        ),
      );
    });

    await tester.pumpWidget(wrap(const AppShell()));
    await pumpFrames(tester);

    expect(find.textContaining('Daily digest'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Replace air filter'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await pumpFrames(tester);
    expect(find.text('Needs attention'), findsOneWidget);
    expect(find.text('Replace air filter'), findsOneWidget);
    expect(find.text('Basement'), findsWidgets);
    await tester.scrollUntilVisible(
      find.text('Upcoming tasks'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await pumpFrames(tester);
    expect(find.text('Upcoming tasks'), findsOneWidget);
  });

  testWidgets('tasks tab completes task with undo snackbar', (tester) async {
    final taskId = await runDb(
      tester,
      () => repo.createTask(
        MaintenanceTaskDraft(
          title: 'Test smoke detectors',
          intervalDays: 180,
          startDate: fixedNow,
          nextDueAt: fixedNow,
        ),
      ),
    );
    await tester.pumpWidget(wrap(const AppShell(initialIndex: 2)));
    await pumpFrames(tester);

    expect(find.text('DUE TODAY'), findsOneWidget);
    expect(find.text('Test smoke detectors'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Complete Test smoke detectors'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.runAsync(pumpEventQueue);
    await pumpFrames(tester);

    expect(find.text('Completed "Test smoke detectors".'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.runAsync(pumpEventQueue);
    await pumpFrames(tester);

    final task = controller.tasks.firstWhere((t) => t.id == taskId);
    expect(
      task.nextDueAt,
      DateTime(fixedNow.year, fixedNow.month, fixedNow.day),
    );
  });

  testWidgets('items tab searches, filters, and toggles archived items', (
    tester,
  ) async {
    await runDb(tester, () async {
      final r1 = await repo.createRoom(const RoomDraft(name: 'Kitchen'));
      await repo.createItem(
        HomeItemDraft(
          name: 'Dishwasher',
          roomId: r1,
          category: ItemCategory.appliance,
          brand: 'Bosch',
        ),
      );
      await repo.createItem(
        const HomeItemDraft(
          name: 'Router',
          category: ItemCategory.electrical,
          brand: 'Ubiquiti',
          isArchived: true,
        ),
      );
    });

    await tester.pumpWidget(wrap(const AppShell(initialIndex: 1)));
    await pumpFrames(tester);

    expect(find.text('Dishwasher'), findsOneWidget);
    expect(find.text('Router'), findsNothing);

    await tester.tap(find.text('Archived'));
    await pumpFrames(tester);
    expect(find.text('Router'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'bosch');
    await pumpFrames(tester);
    expect(find.text('Dishwasher'), findsOneWidget);
    expect(find.text('Router'), findsNothing);
  });

  testWidgets('warranties tab groups expired and expiring soon items', (
    tester,
  ) async {
    await runDb(tester, () async {
      await repo.createItem(
        HomeItemDraft(
          name: 'Old Washer',
          category: ItemCategory.appliance,
          warrantyExpiryDate: DateTime(2026, 12, 1),
        ),
      );
      await repo.createItem(
        HomeItemDraft(
          name: 'Heat Pump',
          category: ItemCategory.hvac,
          warrantyExpiryDate: DateTime(2027, 1, 10),
        ),
      );
    });

    await tester.pumpWidget(wrap(const AppShell(initialIndex: 3)));
    await pumpFrames(tester);

    expect(find.text('EXPIRED'), findsOneWidget);
    expect(find.text('≤ 30 DAYS'), findsOneWidget);
    expect(find.text('Old Washer'), findsOneWidget);
    expect(find.text('Heat Pump'), findsOneWidget);
  });

  testWidgets('history & stats tab displays service timeline and spend', (
    tester,
  ) async {
    await runDb(tester, () async {
      final itemId = await repo.createItem(
        const HomeItemDraft(name: 'Boiler', category: ItemCategory.hvac),
      );
      await repo.createServiceLog(
        ServiceLogDraft(
          itemId: itemId,
          title: 'Pressure valve swap',
          serviceType: ServiceType.repair,
          performedAt: fixedNow,
          cost: 240,
          provider: 'North Heating',
        ),
      );
    });

    await tester.pumpWidget(wrap(const AppShell(initialIndex: 4)));
    await pumpFrames(tester);

    expect(find.text('Spend by category'), findsOneWidget);
    expect(find.text('Spend by provider'), findsOneWidget);
    expect(find.text('North Heating'), findsWidgets);
    await tester.drag(find.byType(ListView), const Offset(0, -400));
    await pumpFrames(tester);
    expect(find.text('Pressure valve swap'), findsOneWidget);
  });

  testWidgets('add item form validates inline and creates item', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(const AddEditItemScreen()));
    await pumpFrames(tester);

    await tester.tap(find.text('Save item'));
    await tester.pump();
    expect(find.text('Enter an item or system name.'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Item name *'),
      'Sump Pump',
    );
    await tester.tap(find.text('Save item'));
    await tester.runAsync(pumpEventQueue);
    await pumpFrames(tester);

    expect(controller.items.any((i) => i.name == 'Sump Pump'), isTrue);
  });

  testWidgets(
    'item detail displays warranty ring, stats, tasks, logs, and documents',
    (tester) async {
      final itemId = await runDb(tester, () async {
        final roomId = await repo.createRoom(const RoomDraft(name: 'Laundry'));
        final id = await repo.createItem(
          HomeItemDraft(
            name: 'Washer',
            roomId: roomId,
            category: ItemCategory.appliance,
            brand: 'LG',
            model: 'WM4000',
            serialNumber: 'SN-555',
            purchaseDate: DateTime(2025, 1, 1),
            purchasePrice: 900,
            warrantyExpiryDate: DateTime(2027, 6, 1),
            notes: 'Front load',
          ),
        );
        await repo.createTask(
          MaintenanceTaskDraft(
            itemId: id,
            title: 'Clean gasket',
            intervalDays: 30,
            startDate: fixedNow,
          ),
        );
        await repo.createServiceLog(
          ServiceLogDraft(
            itemId: id,
            title: 'Drain hose check',
            serviceType: ServiceType.inspection,
            performedAt: fixedNow,
            cost: 50,
          ),
        );
        await repo.createDocument(
          ItemDocumentDraft(
            itemId: id,
            title: 'Purchase Receipt',
            docType: DocumentType.receipt,
            date: fixedNow,
          ),
        );
        return id;
      });

      await tester.pumpWidget(wrap(ItemDetailScreen(itemId: itemId)));
      await pumpFrames(tester);

      expect(find.text('Washer'), findsWidgets);
      expect(find.text('S/N: SN-555'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Clean gasket'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await pumpFrames(tester);
      expect(find.text('Clean gasket'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Purchase Receipt'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await pumpFrames(tester);
      expect(find.text('Drain hose check'), findsOneWidget);
      expect(find.text('Purchase Receipt'), findsOneWidget);
    },
  );

  testWidgets('rooms screen shows empty state and lists rooms', (tester) async {
    await tester.pumpWidget(wrap(const RoomsScreen()));
    await pumpFrames(tester);
    expect(find.text('No rooms yet'), findsOneWidget);

    await runDb(
      tester,
      () => repo.createRoom(
        const RoomDraft(name: 'Garage', iconKey: RoomIconKey.garage),
      ),
    );
    await pumpFrames(tester);
    expect(find.text('Garage'), findsOneWidget);
  });

  testWidgets(
    'settings persists theme and notifications and validates import',
    (tester) async {
      await tester.pumpWidget(wrap(const SettingsScreen()));
      await pumpFrames(tester);

      await tester.tap(find.text('Dark'));
      await tester.runAsync(pumpEventQueue);
      await pumpFrames(tester);
      expect(controller.preferences.themeMode, AppThemeChoice.dark);

      await tester.tap(find.byType(Switch));
      await tester.runAsync(pumpEventQueue);
      await pumpFrames(tester);
      expect(controller.preferences.notificationsEnabled, isTrue);

      await tester.scrollUntilVisible(
        find.text('Import JSON backup'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await pumpFrames(tester);
      await tester.tap(find.text('Import JSON backup'));
      await pumpFrames(tester);
      await tester.enterText(find.byType(TextField), '{bad');
      await tester.tap(find.text('Validate & import'));
      await tester.pump();
      expect(find.textContaining('Invalid JSON syntax'), findsOneWidget);
    },
  );

  testWidgets('about & licences loads bundled OFL/MIT licence assets', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(const AboutLicencesScreen()));
    await pumpFrames(tester);

    expect(find.text('HomeKeep v1.0.0'), findsOneWidget);
    expect(find.text('Sora'), findsOneWidget);
    expect(find.text('Manrope'), findsOneWidget);
    expect(find.text('Phosphor Icons'), findsOneWidget);
  });
}
