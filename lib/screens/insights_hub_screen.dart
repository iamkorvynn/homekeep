import 'package:material_ui/material_ui.dart';

import '../state/homekeep_controller.dart';
import '../theme/homekeep_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/module_widgets.dart';
import '../widgets/phosphor_shim.dart';
import 'accessibility_screen.dart';
import 'budgets_screen.dart';
import 'claims_screen.dart';
import 'contractors_screen.dart';
import 'document_expiry_screen.dart';
import 'deep_stats_screen.dart';
import 'export_center_screen.dart';
import 'lifespan_screen.dart';
import 'consumables_screen.dart';
import 'inspections_screen.dart';
import 'meters_screen.dart';
import 'photo_timeline_screen.dart';
import 'projects_screen.dart';
import 'reminders_screen.dart';
import 'saved_filters_screen.dart';
import 'safety_screen.dart';
import 'seasonal_screen.dart';

/// Hub for the expansion modules: money, people, home systems, planning,
/// and personalisation. Each entry shows a live count from real data.
class InsightsHubScreen extends StatelessWidget {
  const InsightsHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HomeKeepScope.of(context);
    return Scaffold(
      appBar: AppBar(
        titleSpacing: HomeTheme.screenPadding,
        title: const Text('Insights & more'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          HomeTheme.screenPadding,
          8,
          HomeTheme.screenPadding,
          40,
        ),
        children: [
          ModuleSummaryCard(
            eyebrow: 'Needs attention today',
            value: controller.reminderDigest.isEmpty
                ? 'All clear'
                : '${controller.reminderDigest.totalCount} items',
            subtitle:
                '${controller.safetyAttentionCount} safety · ${controller.overdueCount} overdue tasks · ${controller.lowStockCount} low stock · ${controller.documentAttentionCount} documents',
            icon: PhosphorIconsRegular.bell,
          ),
          const ModuleSectionHeader(title: 'Money'),
          _HubEntry(
            icon: PhosphorIconsRegular.chartLineUp,
            title: 'Budgets & forecast',
            subtitle:
                '${controller.budgets.length} budgets · next month forecast ${controller.formatMoney(controller.forecastNextMonthSpend)}',
            onTap: () =>
                Navigator.of(context)
                    .push(HomePageRoute(builder: (_) => const BudgetsScreen())),
          ),
          const ModuleSectionHeader(title: 'People'),
          HubEntry(
            icon: PhosphorIconsRegular.toolbox,
            title: 'Contractors',
            subtitle:
                '${controller.contractors.length} providers · ${controller.contractorVisits.length} visits logged',
            onTap: () => Navigator.of(context)
                .push(HomePageRoute(builder: (_) => const ContractorsScreen())),
          ),
          HubEntry(
            icon: PhosphorIconsRegular.shieldCheck,
            title: 'Warranty claims',
            subtitle:
                '${controller.openClaimCount} open of ${controller.claims.length} claims',
            onTap: () =>
                Navigator.of(context)
                    .push(HomePageRoute(builder: (_) => const ClaimsScreen())),
          ),
          HubEntry(
            icon: PhosphorIconsRegular.trendDown,
            title: 'Lifespan & value',
            subtitle:
                '${controller.lifespanEstimates.length} items · value ${controller.formatMoney(controller.lifespanEstimates.fold(0.0, (s, e) => s + (e.currentValue ?? 0)))}',
            onTap: () => Navigator.of(context)
                .push(HomePageRoute(builder: (_) => const LifespanScreen())),
          ),
          const ModuleSectionHeader(title: 'Home systems'),
          HubEntry(
            icon: PhosphorIconsRegular.tree,
            title: 'Seasonal checklist',
            subtitle:
                '${controller.seasonalPlans.length} checklists confirmed · suggestions need your approval',
            onTap: () => Navigator.of(context)
                .push(HomePageRoute(builder: (_) => const SeasonalScreen())),
          ),
          HubEntry(
            icon: PhosphorIconsRegular.lightning,
            title: 'Meter readings',
            subtitle: '${controller.meterReadings.length} readings logged',
            onTap: () =>
                Navigator.of(context)
                    .push(HomePageRoute(builder: (_) => const MetersScreen())),
          ),
          HubEntry(
            icon: PhosphorIconsRegular.archive,
            title: 'Consumables & spares',
            subtitle:
                '${controller.consumables.length} tracked · ${controller.lowStockCount} low stock',
            onTap: () => Navigator.of(context)
                .push(HomePageRoute(builder: (_) => const ConsumablesScreen())),
          ),
          HubEntry(
            icon: PhosphorIconsRegular.clipboardText,
            title: 'Room inspections',
            subtitle:
                '${controller.inspections.length} inspections${controller.homeConditionIndex == null ? '' : ' · condition ${controller.homeConditionIndex!.toStringAsFixed(1)}/5'}',
            onTap: () => Navigator.of(context)
                .push(HomePageRoute(builder: (_) => const InspectionsScreen())),
          ),
          HubEntry(
            icon: PhosphorIconsRegular.shieldCheck,
            title: 'Safety checks',
            subtitle:
                '${controller.safetyChecks.length} devices · ${controller.safetyAttentionCount} need attention',
            onTap: () =>
                Navigator.of(context)
                    .push(HomePageRoute(builder: (_) => const SafetyScreen())),
          ),
          HubEntry(
            icon: PhosphorIconsRegular.fileText,
            title: 'Document expiry',
            subtitle:
                '${controller.expiringDocuments.length} documents · ${controller.documentAttentionCount} need attention',
            onTap: () => Navigator.of(
              context,
            ).push(HomePageRoute(builder: (_) => const DocumentExpiryScreen())),
          ),
          const ModuleSectionHeader(title: 'Planning'),
          HubEntry(
            icon: PhosphorIconsRegular.hammer,
            title: 'Projects',
            subtitle:
                '${controller.projects.length} projects · ${controller.projectTasks.length} tasks',
            onTap: () => Navigator.of(context)
                .push(HomePageRoute(builder: (_) => const ProjectsScreen())),
          ),
          HubEntry(
            icon: PhosphorIconsRegular.bell,
            title: 'Reminders & digest',
            subtitle:
                '${controller.reminderDigest.totalCount} items need attention today',
            onTap: () => Navigator.of(context)
                .push(HomePageRoute(builder: (_) => const RemindersScreen())),
          ),
          HubEntry(
            icon: PhosphorIconsRegular.export,
            title: 'Export & backups',
            subtitle:
                'CSV data sets · ${controller.backupSnapshots.length} snapshots',
            onTap: () => Navigator.of(
              context,
            ).push(HomePageRoute(builder: (_) => const ExportCenterScreen())),
          ),
          HubEntry(
            icon: PhosphorIconsRegular.chartBar,
            title: 'Deep stats',
            subtitle:
                'Risk ${controller.deepStats.overdueRiskScore}/100 · spend ${controller.formatMoney(controller.deepStats.spendThisYear)} this year',
            onTap: () => Navigator.of(context)
                .push(HomePageRoute(builder: (_) => const DeepStatsScreen())),
          ),
          HubEntry(
            icon: PhosphorIconsRegular.sparkle,
            title: 'Accessibility',
            subtitle: 'Reduce motion and large text',
            onTap: () => Navigator.of(
              context,
            ).push(HomePageRoute(builder: (_) => const AccessibilityScreen())),
          ),
          HubEntry(
            icon: PhosphorIconsRegular.funnel,
            title: 'Saved filters',
            subtitle: '${controller.savedFilters.length} saved item filters',
            onTap: () => Navigator.of(
              context,
            ).push(HomePageRoute(builder: (_) => const SavedFiltersScreen())),
          ),
          HubEntry(
            icon: PhosphorIconsRegular.image,
            title: 'Photo timeline',
            subtitle: '${controller.itemPhotos.length} photos across your home',
            onTap: () => Navigator.of(
              context,
            ).push(HomePageRoute(builder: (_) => const PhotoTimelineScreen())),
          ),
          // __HUB_ENTRIES__
        ],
      ),
    );
  }
}

class _HubEntry extends StatelessWidget {
  const _HubEntry({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final PhosphorIconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ModuleListCard(
      icon: icon,
      title: title,
      subtitle: subtitle,
      onTap: onTap,
    );
  }
}

/// Shared hub entry widget for module integrations.
class HubEntry extends StatelessWidget {
  const HubEntry({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final PhosphorIconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) =>
      _HubEntry(icon: icon, title: title, subtitle: subtitle, onTap: onTap);
}
