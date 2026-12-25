import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/data/homekeep_database.dart';
import 'package:homekeep/data/homekeep_repository.dart';
import 'package:homekeep/main.dart';
import 'package:homekeep/screens/budgets_screen.dart';
import 'package:homekeep/screens/contractors_screen.dart';
import 'package:homekeep/screens/safety_screen.dart';
import 'package:homekeep/state/homekeep_controller.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late HomeKeepDatabase db;
  late HomeKeepController controller;

  setUp(() async {
    db = HomeKeepDatabase.inMemory();
    controller = HomeKeepController(
      HomeKeepRepository(db, clock: () => DateTime(2026, 6, 15)),
      clock: () => DateTime(2026, 6, 15),
    );
    await controller.initialized;
  });

  tearDown(() async {
    controller.dispose();
    await db.close();
  });

  Future<void> pumpScreen(WidgetTester tester, Widget screen) async {
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(412, 915),
          disableAnimations: true,
        ),
        child: HomeKeepApp(controller: controller, home: screen),
      ),
    );
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 120));
    }
  }

  testWidgets('module screens start empty with one clear CTA', (tester) async {
    await pumpScreen(tester, const BudgetsScreen());
    expect(find.text('No budgets yet'), findsOneWidget);
    expect(find.text('Create a budget'), findsOneWidget);

    await pumpScreen(tester, const ContractorsScreen());
    expect(find.text('No contractors yet'), findsOneWidget);

    await pumpScreen(tester, const SafetyScreen());
    expect(find.text('No safety devices tracked'), findsOneWidget);
  });
}
