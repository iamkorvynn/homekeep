import 'package:material_ui/material_ui.dart';

import '../state/homekeep_controller.dart';
import '../theme/homekeep_colors.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/home_illustrations.dart';
import 'app_shell.dart';

/// Three-step first-run onboarding with parallax illustrations and morphing
/// page indicator. Completion is persisted in SQLite.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  double _page = 0;

  static const _steps = [
    (
      kind: HomeIllustrationKind.knowHome,
      eyebrow: 'Organise by room',
      title: 'Know your home',
      body:
          'Log every appliance and system by room with serial numbers, purchase dates, photos, and manuals — all stored locally.',
    ),
    (
      kind: HomeIllustrationKind.maintenance,
      eyebrow: 'Stay ahead',
      title: 'Never miss maintenance',
      body:
          'Set recurring intervals for filters, inspections, and seasonal upkeep. Check off, snooze, or skip with one-tap undo.',
    ),
    (
      kind: HomeIllustrationKind.warrantyHistory,
      eyebrow: 'Protect value',
      title: 'Warranties & history',
      body:
          'Spot expiring warranties early, track repair spend by category and provider, and keep a complete service timeline.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      if (mounted) {
        setState(() => _page = _pageController.page ?? 0);
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await HomeKeepScope.of(context).completeOnboarding();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      HomePageRoute(builder: (_) => const AppShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final currentIndex = _page.round().clamp(0, _steps.length - 1);
    final isLast = currentIndex == _steps.length - 1;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            HomeTheme.screenPadding,
            12,
            HomeTheme.screenPadding,
            24,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: _finish,
                    child: const Text('Skip'),
                  ),
                ],
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _steps.length,
                  itemBuilder: (context, index) {
                    final step = _steps[index];
                    final delta = index - _page;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Transform.translate(
                            offset: Offset(delta * 40, 0),
                            child: GentleFloat(
                              amplitude: 6,
                              child: HomeIllustration(
                                kind: step.kind,
                                size: 220,
                              ),
                            ),
                          ),
                          const SizedBox(height: 28),
                          Transform.translate(
                            offset: Offset(delta * 18, 0),
                            child: Column(
                              children: [
                                Text(
                                  step.eyebrow.toUpperCase(),
                                  style: textTheme.labelSmall?.copyWith(
                                    color: HomeColors.brassText(context),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  step.title,
                                  style: textTheme.displayMedium,
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  step.body,
                                  style: textTheme.bodyLarge?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < _steps.length; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 240),
                      curve: Curves.easeOutCubic,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: i == currentIndex ? 26 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        color: i == currentIndex
                            ? HomeColors.brass
                            : scheme.surfaceContainerHighest,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    if (isLast) {
                      _finish();
                    } else {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOutCubic,
                      );
                    }
                  },
                  child: Text(isLast ? 'Get started' : 'Next'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
