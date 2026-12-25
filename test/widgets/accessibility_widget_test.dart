import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/data/homekeep_database.dart';
import 'package:homekeep/data/homekeep_repository.dart';
import 'package:homekeep/main.dart';
import 'package:homekeep/screens/accessibility_screen.dart';
import 'package:homekeep/state/homekeep_controller.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('accessibility screen toggles persist to controller', (
    tester,
  ) async {
    final db = HomeKeepDatabase.inMemory();
    final controller = HomeKeepController(HomeKeepRepository(db));
    await controller.initialized;

    await tester.pumpWidget(
      HomeKeepApp(controller: controller, home: const AccessibilityScreen()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Reduce motion'), findsOneWidget);
    expect(find.text('Large text'), findsOneWidget);
    expect(controller.preferences.reduceMotion, isFalse);

    await tester.tap(find.text('Reduce motion'));
    await tester.pumpAndSettle();
    expect(controller.preferences.reduceMotion, isTrue);

    await tester.tap(find.text('Large text'));
    await tester.pumpAndSettle();
    expect(controller.preferences.largeText, isTrue);

    // Large text scales the preview text.
    final context = tester.element(find.text('Kitchen · Fridge'));
    expect(MediaQuery.of(context).textScaler.scale(10), greaterThan(10));
    expect(MediaQuery.of(context).disableAnimations, isTrue);

    controller.dispose();
    await db.close();
  });
}
