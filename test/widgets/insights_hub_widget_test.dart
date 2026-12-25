import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/data/homekeep_database.dart';
import 'package:homekeep/data/homekeep_repository.dart';
import 'package:homekeep/main.dart';
import 'package:homekeep/screens/insights_hub_screen.dart';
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

  testWidgets('hub shows attention summary and module entries', (tester) async {
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(412, 915),
          disableAnimations: true,
        ),
        child: HomeKeepApp(
          controller: controller,
          home: const InsightsHubScreen(),
        ),
      ),
    );
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 120));
    }
    expect(find.text('Insights & more'), findsOneWidget);
    expect(find.text('All clear'), findsOneWidget);
    expect(find.text('Budgets & forecast'), findsOneWidget);
    expect(find.text('Contractors'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Safety checks'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Safety checks'), findsOneWidget);
  });
}
