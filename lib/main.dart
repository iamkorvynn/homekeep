import 'package:material_ui/material_ui.dart';

import 'data/homekeep_database.dart';
import 'data/homekeep_repository.dart';
import 'screens/splash_screen.dart';
import 'state/homekeep_controller.dart';
import 'theme/homekeep_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final database = HomeKeepDatabase.persistent();
  final repository = HomeKeepRepository(database);
  final controller = HomeKeepController(repository);
  runApp(HomeKeepApp(controller: controller));
}

/// Root widget for HomeKeep.
class HomeKeepApp extends StatelessWidget {
  const HomeKeepApp({super.key, required this.controller, this.home});

  final HomeKeepController controller;
  final Widget? home;

  @override
  Widget build(BuildContext context) {
    return HomeKeepScope(
      controller: controller,
      child: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          return MaterialApp(
            title: 'HomeKeep',
            debugShowCheckedModeBanner: false,
            theme: HomeTheme.light(),
            darkTheme: HomeTheme.dark(),
            themeMode: controller.themeMode,
            builder: (context, child) {
              final prefs = controller.preferences;
              final media = MediaQuery.of(context);
              final baseScale = media.textScaler.scale(1);
              return MediaQuery(
                data: media.copyWith(
                  disableAnimations:
                      media.disableAnimations || prefs.reduceMotion,
                  textScaler: TextScaler.linear(
                    prefs.largeText ? baseScale * 1.25 : baseScale,
                  ),
                ),
                child: child ?? const SizedBox.shrink(),
              );
            },
            home: home ?? const SplashScreen(),
          );
        },
      ),
    );
  }
}
