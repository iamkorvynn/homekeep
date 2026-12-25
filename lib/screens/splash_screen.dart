import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/home_illustrations.dart';
import 'app_shell.dart';
import 'onboarding_screen.dart';

/// Animated launch splash with drawing house/roof mark and staggered wordmark.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _navigated = false;
  Timer? _advanceTimer;

  static const _word = 'HomeKeep';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1150),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_advanceTimer != null) return;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (reduce) {
      _controller.value = 1.0;
      _advanceTimer = Timer(const Duration(milliseconds: 180), _proceed);
    } else {
      _controller.forward();
      _advanceTimer = Timer(const Duration(milliseconds: 1450), _proceed);
    }
  }

  Future<void> _proceed() async {
    if (_navigated || !mounted) return;
    final controller = HomeKeepScope.of(context);
    if (!controller.isLoaded) {
      await controller.initialized;
    }
    if (!mounted || _navigated) return;
    _navigated = true;

    final next = controller.preferences.onboardingCompleted
        ? const AppShell()
        : const OnboardingScreen();

    Navigator.of(context).pushReplacement(
      HomePageRoute(builder: (_) => next),
    );
  }

  @override
  void dispose() {
    _advanceTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? HomeColors.paper : HomeColors.slate;

    return Scaffold(
      backgroundColor: isDark ? HomeColors.darkBg : HomeColors.paper,
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final markProgress =
                (_controller.value / 0.65).clamp(0.0, 1.0);
            final markScale =
                0.86 + Curves.easeOutBack.transform(markProgress) * 0.14;
            final taglineOpacity =
                ((_controller.value - 0.72) / 0.28).clamp(0.0, 1.0);

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Transform.scale(
                  scale: markScale,
                  child: HomeKeepMark(
                    size: 108,
                    progress: Curves.easeOutCubic.transform(markProgress),
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var i = 0; i < _word.length; i++)
                      _StaggerLetter(
                        char: _word[i],
                        index: i,
                        total: _word.length,
                        progress: _controller.value,
                        color: textColor,
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Opacity(
                  opacity: taglineOpacity,
                  child: Text(
                    'Know your home. Keep it running.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _StaggerLetter extends StatelessWidget {
  const _StaggerLetter({
    required this.char,
    required this.index,
    required this.total,
    required this.progress,
    required this.color,
  });

  final String char;
  final int index;
  final int total;
  final double progress;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final start = 0.28 + (index / total) * 0.36;
    final t = ((progress - start) / 0.24).clamp(0.0, 1.0);
    final curved = Curves.easeOutCubic.transform(t);
    return Opacity(
      opacity: curved,
      child: Transform.translate(
        offset: Offset(0, (1 - curved) * 14),
        child: Text(
          char,
          style: TextStyle(
            fontFamily: HomeTheme.displayFont,
            fontSize: 34,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
            color: color,
          ),
        ),
      ),
    );
  }
}
