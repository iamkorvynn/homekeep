import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/data/homekeep_database.dart';
import 'package:homekeep/data/homekeep_repository.dart';
import 'package:homekeep/main.dart';
import 'package:homekeep/screens/accessibility_screen.dart';
import 'package:homekeep/state/homekeep_controller.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late HomeKeepDatabase db;
  late HomeKeepController controller;

  setUp(() async {
    db = HomeKeepDatabase.inMemory();
    controller = HomeKeepController(HomeKeepRepository(db));
    await controller.initialized;
  });

  tearDown(() async {
    controller.dispose();
    await db.close();
  });

  Future<void> settleDb(WidgetTester tester) async {
    await tester.runAsync(pumpEventQueue);
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 120));
    }
  }

  testWidgets('accessibility toggles persist and scale text', (tester) async {
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(size: Size(412, 915)),
        child: HomeKeepApp(
          controller: controller,
          home: const AccessibilityScreen(),
        ),
      ),
    );
    await settleDb(tester);

    expect(find.text('Reduce motion'), findsOneWidget);
    expect(find.text('Large text'), findsOneWidget);
    expect(controller.preferences.reduceMotion, isFalse);

    await tester.tap(find.text('Reduce motion'));
    await settleDb(tester);
    expect(controller.preferences.reduceMotion, isTrue);

    await tester.tap(find.text('Large text'));
    await settleDb(tester);
    expect(controller.preferences.largeText, isTrue);

    final context = tester.element(find.text('Kitchen · Fridge'));
    expect(MediaQuery.of(context).textScaler.scale(10), greaterThan(10));
    expect(MediaQuery.of(context).disableAnimations, isTrue);
  });
}
