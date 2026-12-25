import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../data/homekeep_repository.dart';
import '../domain/logic/backup_serializer.dart';
import '../domain/logic/currency_formatter.dart';
import '../domain/logic/item_query.dart';
import '../domain/logic/schedule_calculator.dart';
import '../domain/logic/stats_calculator.dart';
import '../domain/logic/warranty_calculator.dart';
import '../domain/models/app_preferences.dart';
import '../domain/models/due_status.dart';
import '../domain/models/home_records.dart';
import '../domain/models/item_category.dart';
import '../domain/models/service_type.dart';
import '../domain/models/item_photo_entry.dart';
import '../domain/logic/photo_timeline_calculator.dart';
import '../data/item_photo_repository.dart';
import '../domain/models/saved_filter.dart';
import '../data/saved_filter_repository.dart';
import '../domain/logic/deep_stats_calculator.dart';
import '../domain/models/backup_snapshot.dart';
import '../domain/logic/csv_exporter.dart';
import '../data/backup_snapshot_repository.dart';
import '../domain/models/project.dart';
import '../domain/logic/project_calculator.dart';
import '../data/project_repository.dart';
import '../domain/models/expiring_document.dart';
import '../domain/logic/document_expiry_calculator.dart';
import '../data/document_expiry_repository.dart';
import '../domain/models/safety_check.dart';
import '../domain/logic/safety_calculator.dart';
import '../data/safety_repository.dart';
import '../domain/models/inspection.dart';
import '../domain/logic/inspection_calculator.dart';
import '../data/inspection_repository.dart';
import '../domain/models/consumable.dart';
import '../domain/logic/consumable_calculator.dart';
import '../data/consumable_repository.dart';
import '../domain/models/meter_reading.dart';
import '../data/meter_repository.dart';
import '../domain/models/seasonal_plan.dart';
import '../domain/logic/seasonal_checklist.dart';
import '../data/seasonal_repository.dart';
import '../domain/logic/lifespan_calculator.dart';
import '../domain/logic/reminder_digest.dart';
import '../domain/models/warranty_claim.dart';
import '../domain/logic/claim_calculator.dart';
import '../data/claim_repository.dart';
import '../domain/models/contractor.dart';
import '../domain/logic/contractor_calculator.dart';
import '../data/contractor_repository.dart';
import '../domain/models/budget.dart';
import '../domain/logic/budget_calculator.dart';
import '../data/budget_repository.dart';

/// Reactive controller exposing derived HomeKeep state and mutations.
class HomeKeepController extends ChangeNotifier {
  HomeKeepController(this.repository, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now {
    _subscribe();
  }

  final HomeKeepRepository repository;
  final DateTime Function() _clock;

  final List<StreamSubscription<dynamic>> _subscriptions = [];

  List<RoomRecord> _rooms = const [];
  List<HomeItemRecord> _items = const [];
  List<MaintenanceTaskRecord> _tasks = const [];
  List<ServiceLogRecord> _serviceLogs = const [];
  List<ItemDocumentRecord> _documents = const [];
  UserPreferences _preferences = const UserPreferences();
  List<ItemPhotoEntry> _itemPhotos = const [];
  List<SavedFilterRecord> _savedFilters = const [];
  // Deep stats derive from core streams; no extra subscription.
  List<BackupSnapshotRecord> _backupSnapshots = const [];
  List<ProjectRecord> _projects = const [];
  List<ProjectTaskRecord> _projectTasks = const [];
  List<ExpiringDocumentRecord> _expiringDocuments = const [];
  List<SafetyCheckRecord> _safetyChecks = const [];
  List<InspectionRecord> _inspections = const [];
  List<ConsumableRecord> _consumables = const [];
  List<MeterReadingRecord> _meterReadings = const [];
  List<SeasonalPlanRecord> _seasonalPlans = const [];
  // Lifespan estimates derive from items; no extra stream needed.
  List<WarrantyClaimRecord> _claims = const [];
  List<ContractorRecord> _contractors = const [];
  List<ContractorVisitRecord> _contractorVisits = const [];
  List<BudgetRecord> _budgets = const [];

  bool _isLoaded = false;
  int _loadedMask = 0;
  int _pendingSettingsWrites = 0;
  final Completer<void> _loadedCompleter = Completer<void>();

  /// Completes once all six initial Drift streams have emitted.
  Future<void> get initialized => _loadedCompleter.future;

  void _subscribe() {
    _subscriptions.add(
      repository.watchRooms().listen((data) {
        _rooms = data;
        _markLoaded(1);
      }),
    );
    _subscriptions.add(
      repository.watchItems().listen((data) {
        _items = data;
        _markLoaded(2);
      }),
    );
    _subscriptions.add(
      repository.watchTasks().listen((data) {
        _tasks = data;
        _markLoaded(4);
      }),
    );
    _subscriptions.add(
      repository.watchServiceLogs().listen((data) {
        _serviceLogs = data;
        _markLoaded(8);
      }),
    );
    _subscriptions.add(
      repository.watchDocuments().listen((data) {
        _documents = data;
        _markLoaded(16);
      }),
    );
    _subscriptions.add(
      repository.watchBudgets().listen((data) {
        _budgets = data;
        notifyListeners();
      }),
    );
    _subscriptions.add(
      repository.watchContractors().listen((data) {
        _contractors = data;
        notifyListeners();
      }),
    );
    _subscriptions.add(
      repository.watchContractorVisits().listen((data) {
        _contractorVisits = data;
        notifyListeners();
      }),
    );
    _subscriptions.add(
      repository.watchWarrantyClaims().listen((data) {
        _claims = data;
        notifyListeners();
      }),
    );
    _subscriptions.add(
      repository.watchSeasonalPlans().listen((data) {
        _seasonalPlans = data;
        notifyListeners();
      }),
    );
    _subscriptions.add(
      repository.watchMeterReadings().listen((data) {
        _meterReadings = data;
        notifyListeners();
      }),
    );
    _subscriptions.add(
      repository.watchConsumables().listen((data) {
        _consumables = data;
        notifyListeners();
      }),
    );
    _subscriptions.add(
      repository.watchInspections().listen((data) {
        _inspections = data;
        notifyListeners();
      }),
    );
    _subscriptions.add(
      repository.watchSafetyChecks().listen((data) {
        _safetyChecks = data;
        notifyListeners();
      }),
    );
    _subscriptions.add(
      repository.watchExpiringDocuments().listen((data) {
        _expiringDocuments = data;
        notifyListeners();
      }),
    );
    _subscriptions.add(
      repository.watchProjects().listen((data) {
        _projects = data;
        notifyListeners();
      }),
    );
    _subscriptions.add(
      repository.watchProjectTasks().listen((data) {
        _projectTasks = data;
        notifyListeners();
      }),
    );
    _subscriptions.add(
      repository.watchBackupSnapshots().listen((data) {
        _backupSnapshots = data;
        notifyListeners();
      }),
    );
    _subscriptions.add(
      repository.watchSavedFilters().listen((data) {
        _savedFilters = data;
        notifyListeners();
      }),
    );
    _subscriptions.add(
      repository.watchItemPhotos().listen((data) {
        _itemPhotos = data;
        notifyListeners();
      }),
    );
    _subscriptions.add(
      repository.watchSettings().listen((data) {
        if (_pendingSettingsWrites == 0) {
          _preferences = data;
        }
        _markLoaded(32);
      }),
    );
  }

  void _markLoaded(int bit) {
    _loadedMask |= bit;
    if (_loadedMask == 63) {
      _isLoaded = true;
      if (!_loadedCompleter.isCompleted) {
        _loadedCompleter.complete();
      }
    }
    notifyListeners();
  }

  DateTime get now => _clock();
  bool get isLoaded => _isLoaded;

  List<RoomRecord> get rooms => _rooms;
  List<HomeItemRecord> get items => _items;
  List<HomeItemRecord> get activeItems =>
      _items.where((i) => !i.isArchived).toList();
  List<MaintenanceTaskRecord> get tasks => _tasks;
  List<ServiceLogRecord> get serviceLogs => _serviceLogs;
  List<ItemDocumentRecord> get documents => _documents;
  UserPreferences get preferences => _preferences;
  List<ItemPhotoEntry> get itemPhotos => _itemPhotos;

  List<ItemPhotoEntry> photosForItem(int itemId) =>
      PhotoTimelineCalculator.forItem(itemId, _itemPhotos);

  List<SavedFilterRecord> get savedFilters => _savedFilters;

  DeepStats get deepStats => DeepStatsCalculator.summarize(
    items: _items,
    activeTasks: activeTasks,
    logs: _serviceLogs,
    now: now,
  );

  List<BackupSnapshotRecord> get backupSnapshots => _backupSnapshots;

  List<ProjectRecord> get projects => _projects;
  List<ProjectTaskRecord> get projectTasks => _projectTasks;

  List<ProjectSummary> get projectSummaries =>
      ProjectCalculator.ranked(_projects, _projectTasks);

  List<ExpiringDocumentRecord> get expiringDocuments => _expiringDocuments;

  int get documentAttentionCount =>
      DocumentExpiryCalculator.attentionCount(_expiringDocuments, now);

  List<SafetyCheckRecord> get safetyChecks => _safetyChecks;

  int get safetyAttentionCount =>
      SafetyCalculator.attentionCount(_safetyChecks, now: now);

  List<InspectionRecord> get inspections => _inspections;

  double? get homeConditionIndex =>
      InspectionCalculator.homeConditionIndex(_inspections);

  List<ConsumableRecord> get consumables => _consumables;

  int get lowStockCount => ConsumableCalculator.lowStockCount(_consumables);

  List<MeterReadingRecord> get meterReadings => _meterReadings;

  List<SeasonalPlanRecord> get seasonalPlans => _seasonalPlans;

  List<LifespanEstimate> get lifespanEstimates =>
      LifespanCalculator.estimates(_items, now: now);

  List<WarrantyClaimRecord> get claims => _claims;

  List<ClaimView> get claimViews => ClaimCalculator.views(_claims, _items);

  int get openClaimCount => ClaimCalculator.openCount(_claims);

  List<ContractorRecord> get contractors => _contractors;
  List<ContractorVisitRecord> get contractorVisits => _contractorVisits;

  List<ContractorSummary> get contractorSummaries =>
      ContractorCalculator.ranked(_contractors, _contractorVisits);

  List<BudgetRecord> get budgets => _budgets;

  List<BudgetStatus> get budgetStatuses =>
      BudgetCalculator.statuses(_budgets, _serviceLogs, _items, now: now);

  double get forecastNextMonthSpend =>
      BudgetCalculator.forecastNextMonth(_serviceLogs, now: now);

  ThemeMode get themeMode {
    switch (_preferences.themeMode) {
      case AppThemeChoice.system:
        return ThemeMode.system;
      case AppThemeChoice.light:
        return ThemeMode.light;
      case AppThemeChoice.dark:
        return ThemeMode.dark;
    }
  }

  CurrencyChoice get currency => _preferences.currency;

  String formatMoney(double amount, {bool showZeroDecimals = false}) =>
      CurrencyFormatter.format(
        amount,
        currency: currency,
        showZeroDecimals: showZeroDecimals,
      );

  String formatMoneyCompact(double amount) =>
      CurrencyFormatter.formatCompact(amount, currency: currency);

  RoomRecord? roomById(int? id) {
    if (id == null) return null;
    for (final r in _rooms) {
      if (r.id == id) return r;
    }
    return null;
  }

  HomeItemRecord? itemById(int? id) {
    if (id == null) return null;
    for (final i in _items) {
      if (i.id == id) return i;
    }
    return null;
  }

  List<ItemWithSummary> get itemSummaries => _items
      .map(
        (i) => ScheduleCalculator.summarizeItem(
          i,
          _rooms,
          _tasks,
          _serviceLogs,
          _documents,
          now: now,
        ),
      )
      .toList();

  ItemWithSummary? summaryForItem(int itemId) {
    final item = itemById(itemId);
    if (item == null) return null;
    return ScheduleCalculator.summarizeItem(
      item,
      _rooms,
      _tasks,
      _serviceLogs,
      _documents,
      now: now,
    );
  }

  List<ScheduledTaskView> get activeTasks =>
      ScheduleCalculator.allActiveTasks(_items, _rooms, _tasks, now: now);

  Map<DueStatus, List<ScheduledTaskView>> get groupedActiveTasks =>
      ScheduleCalculator.groupByStatus(activeTasks);

  List<ScheduledTaskView> get urgentTasks =>
      activeTasks.where((t) => t.status.isActionable).toList();

  List<UpcomingBucket> get upcomingTaskBuckets =>
      ScheduleCalculator.upcomingBuckets(activeTasks);

  List<RoomWithSummary> get roomSummaries => _rooms
      .map((r) => ScheduleCalculator.summarizeRoom(r, _items, activeTasks))
      .toList();

  int get overdueCount =>
      activeTasks.where((t) => t.status == DueStatus.overdue).length;

  int get dueTodayCount =>
      activeTasks.where((t) => t.status == DueStatus.dueToday).length;

  int get warrantiesExpiringSoonCount =>
      WarrantyCalculator.expiringSoonCount(_items, now: now);

  List<WarrantyEntry> get warrantyEntries =>
      WarrantyCalculator.buildEntries(_items, _rooms, now: now);

  Map<WarrantyStatus, List<WarrantyEntry>> get groupedWarranties =>
      WarrantyCalculator.groupByStatus(warrantyEntries);

  Map<ItemCategory, int> get categoryCounts =>
      ItemQueryEngine.countByCategory(_items);

  List<ItemWithSummary> queryItems(ItemFilter filter) =>
      ItemQueryEngine.apply(itemSummaries, filter);

  List<MaintenanceTaskRecord> tasksForItem(int itemId) =>
      _tasks.where((t) => t.itemId == itemId).toList()
        ..sort((a, b) => a.effectiveDueAt.compareTo(b.effectiveDueAt));

  List<ServiceLogRecord> logsForItem(int itemId) =>
      _serviceLogs.where((l) => l.itemId == itemId).toList();

  List<ItemDocumentRecord> documentsForItem(int itemId) =>
      _documents.where((d) => d.itemId == itemId).toList();

  HomeStatsSummary statsSummary({ServiceType? filterType}) =>
      StatsCalculator.summarize(
        items: _items,
        logs: _serviceLogs,
        now: now,
        filterType: filterType,
      );

  // ---------------------------------------------------------------------------
  // Mutations
  // ---------------------------------------------------------------------------

  Future<int> createRoom(RoomDraft draft) => repository.createRoom(draft);

  Future<void> updateRoom(int roomId, RoomDraft draft) =>
      repository.updateRoom(roomId, draft);

  Future<void> deleteRoom(int roomId) => repository.deleteRoom(roomId);

  Future<int> createItem(HomeItemDraft draft) => repository.createItem(draft);

  Future<void> updateItem(int itemId, HomeItemDraft draft) =>
      repository.updateItem(itemId, draft);

  Future<void> setItemArchived(int itemId, {required bool archived}) =>
      repository.setItemArchived(itemId, archived: archived);

  Future<HomeKeepBackup?> deleteItemWithSnapshot(int itemId) async {
    final snapshot = await repository.snapshotSingleItem(itemId);
    await repository.deleteItem(itemId);
    return snapshot;
  }

  Future<void> restoreItemSnapshot(HomeKeepBackup snapshot) =>
      repository.restoreItemSnapshot(snapshot);

  Future<int> createTask(MaintenanceTaskDraft draft) =>
      repository.createTask(draft);

  Future<void> updateTask(int taskId, MaintenanceTaskDraft draft) =>
      repository.updateTask(taskId, draft);

  Future<void> deleteTask(int taskId) => repository.deleteTask(taskId);

  Future<int> completeTask({
    required int taskId,
    DateTime? performedAt,
    double? cost,
    String? provider,
    String? notes,
  }) => repository.completeTask(
    taskId: taskId,
    performedAt: performedAt,
    cost: cost,
    provider: provider,
    notes: notes,
  );

  Future<int> skipTask({
    required int taskId,
    DateTime? performedAt,
    String? notes,
  }) => repository.skipTask(
    taskId: taskId,
    performedAt: performedAt,
    notes: notes,
  );

  Future<void> snoozeTask({required int taskId, required int days}) =>
      repository.snoozeTask(taskId: taskId, days: days);

  Future<int> createServiceLog(ServiceLogDraft draft) =>
      repository.createServiceLog(draft);

  Future<void> updateServiceLog(int logId, ServiceLogDraft draft) =>
      repository.updateServiceLog(logId, draft);

  Future<bool> undoServiceLog(int logId) => repository.undoServiceLog(logId);

  Future<int> createDocument(ItemDocumentDraft draft) =>
      repository.createDocument(draft);

  Future<void> deleteDocument(int docId) => repository.deleteDocument(docId);

  Future<void> _savePreferences(UserPreferences next) async {
    _preferences = next;
    _pendingSettingsWrites++;
    notifyListeners();
    try {
      await repository.updateSettings(next);
    } finally {
      _pendingSettingsWrites--;
    }
  }

  Future<void> setThemeMode(AppThemeChoice mode) =>
      _savePreferences(_preferences.copyWith(themeMode: mode));

  Future<void> setCurrency(CurrencyChoice currency) =>
      _savePreferences(_preferences.copyWith(currency: currency));

  Future<void> setNotificationsEnabled(bool enabled) =>
      _savePreferences(_preferences.copyWith(notificationsEnabled: enabled));

  Future<void> completeOnboarding() =>
      _savePreferences(_preferences.copyWith(onboardingCompleted: true));

  Future<void> setDigestEnabled(bool enabled) =>
      _savePreferences(_preferences.copyWith(digestEnabled: enabled));

  Future<void> setDigestHour(int hour) =>
      _savePreferences(_preferences.copyWith(digestHour: hour.clamp(0, 23)));

  Future<void> setQuietHours({required int startHour, required int endHour}) =>
      _savePreferences(
        _preferences.copyWith(
          quietStartHour: startHour.clamp(0, 23),
          quietEndHour: endHour.clamp(0, 23),
        ),
      );

  Future<void> setReduceMotion(bool enabled) =>
      _savePreferences(_preferences.copyWith(reduceMotion: enabled));

  Future<void> setLargeText(bool enabled) =>
      _savePreferences(_preferences.copyWith(largeText: enabled));

  Future<int> createBudget(BudgetDraft draft) => repository.createBudget(draft);

  Future<void> updateBudget(int id, BudgetDraft draft) =>
      repository.updateBudget(id, draft);

  Future<void> deleteBudget(int id) => repository.deleteBudget(id);

  Future<int> createContractor(ContractorDraft draft) =>
      repository.createContractor(draft);

  Future<void> updateContractor(int id, ContractorDraft draft) =>
      repository.updateContractor(id, draft);

  Future<void> deleteContractor(int id) => repository.deleteContractor(id);

  Future<int> createContractorVisit(ContractorVisitDraft draft) =>
      repository.createContractorVisit(draft);

  Future<void> deleteContractorVisit(int id) =>
      repository.deleteContractorVisit(id);

  Future<int> createWarrantyClaim(WarrantyClaimDraft draft) =>
      repository.createWarrantyClaim(draft);

  Future<void> updateWarrantyClaim(int id, WarrantyClaimDraft draft) =>
      repository.updateWarrantyClaim(id, draft);

  Future<void> advanceClaimStatus(int id, ClaimStatus status) =>
      repository.advanceClaimStatus(id, status);

  Future<void> deleteWarrantyClaim(int id) =>
      repository.deleteWarrantyClaim(id);

  Future<int> confirmSeasonalSuggestions({
    required Season season,
    required List<SeasonalSuggestion> selected,
  }) =>
      repository.confirmSeasonalSuggestions(season: season, selected: selected);

  Future<void> deleteSeasonalPlan(int id) => repository.deleteSeasonalPlan(id);

  Future<int> createMeterReading(MeterReadingDraft draft) =>
      repository.createMeterReading(draft);

  Future<void> deleteMeterReading(int id) => repository.deleteMeterReading(id);

  Future<int> createConsumable(ConsumableDraft draft) =>
      repository.createConsumable(draft);

  Future<void> updateConsumable(int id, ConsumableDraft draft) =>
      repository.updateConsumable(id, draft);

  Future<double> adjustConsumableQuantity(int id, double delta) =>
      repository.adjustConsumableQuantity(id, delta);

  Future<void> deleteConsumable(int id) => repository.deleteConsumable(id);

  Future<int> createInspection(InspectionDraft draft) =>
      repository.createInspection(draft);

  Future<void> deleteInspection(int id) => repository.deleteInspection(id);

  Future<int> createSafetyCheck(SafetyCheckDraft draft) =>
      repository.createSafetyCheck(draft);

  Future<void> updateSafetyCheck(int id, SafetyCheckDraft draft) =>
      repository.updateSafetyCheck(id, draft);

  Future<void> markSafetyChecked(int id) => repository.markSafetyChecked(id);

  Future<void> deleteSafetyCheck(int id) => repository.deleteSafetyCheck(id);

  Future<int> createExpiringDocument(ExpiringDocumentDraft draft) =>
      repository.createExpiringDocument(draft);

  Future<void> updateExpiringDocument(int id, ExpiringDocumentDraft draft) =>
      repository.updateExpiringDocument(id, draft);

  Future<void> renewExpiringDocument(int id, DateTime newExpiry) =>
      repository.renewExpiringDocument(id, newExpiry);

  Future<void> deleteExpiringDocument(int id) =>
      repository.deleteExpiringDocument(id);

  Future<int> createProject(ProjectDraft draft) =>
      repository.createProject(draft);

  Future<void> updateProject(int id, ProjectDraft draft) =>
      repository.updateProject(id, draft);

  Future<void> deleteProject(int id) => repository.deleteProject(id);

  Future<int> createProjectTask(ProjectTaskDraft draft) =>
      repository.createProjectTask(draft);

  Future<void> updateProjectTask(int id, ProjectTaskDraft draft) =>
      repository.updateProjectTask(id, draft);

  Future<void> setProjectTaskDone(int id, {required bool done}) =>
      repository.setProjectTaskDone(id, done: done);

  Future<void> deleteProjectTask(int id) => repository.deleteProjectTask(id);

  /// Today's reminder digest assembled from every module's attention items.
  ReminderDigest get reminderDigest {
    return DigestBuilder.build(
      now: now,
      prefs: _preferences,
      overdueTasks: activeTasks
          .where((t) => t.status == DueStatus.overdue)
          .map((t) => t.task.title)
          .toList(),
      dueTodayTasks: activeTasks
          .where((t) => t.status == DueStatus.dueToday)
          .map((t) => t.task.title)
          .toList(),
      warrantiesExpiringSoon: warrantyEntries
          .where((e) => e.daysRemaining >= 0 && e.daysRemaining <= 30)
          .map((e) => e.item.name)
          .toList(),
      safetyAttention: _safetyChecks
          .where((c) => SafetyCalculator.statusOf(c, now: now).needsAttention)
          .map((c) => c.name)
          .toList(),
      documentsAttention: _expiringDocuments
          .where(
            (d) =>
                DocumentExpiryCalculator.statusOf(d, now) !=
                ExpiryStatus.active,
          )
          .map((d) => d.title)
          .toList(),
      staleClaims: ClaimCalculator.staleOpenClaims(
        _claims,
        now: now,
      ).map((c) => c.title).toList(),
      lowStock: _consumables
          .where((c) => c.isLowStock)
          .map((c) => c.name)
          .toList(),
      overBudget: budgetStatuses
          .where((s) => s.health == BudgetHealth.over)
          .map((s) => s.budget.name)
          .toList(),
    );
  }

  Future<int> saveBackupSnapshot(String label) =>
      repository.saveBackupSnapshot(label);

  Future<void> restoreBackupSnapshot(int id) =>
      repository.restoreBackupSnapshot(id);

  Future<void> deleteBackupSnapshot(int id) =>
      repository.deleteBackupSnapshot(id);

  /// CSV export by data-set key for the export centre.
  String exportCsv(String dataset) {
    switch (dataset) {
      case 'items':
        return CsvExporter.itemsCsv(_items, _rooms);
      case 'tasks':
        return CsvExporter.tasksCsv(_tasks);
      case 'serviceLogs':
        return CsvExporter.serviceLogsCsv(_serviceLogs);
      case 'budgets':
        return CsvExporter.budgetsCsv(_budgets);
      case 'contractors':
        return CsvExporter.contractorsCsv(_contractors);
      case 'consumables':
        return CsvExporter.consumablesCsv(_consumables);
      case 'meters':
        return CsvExporter.meterReadingsCsv(_meterReadings);
      case 'projects':
        return CsvExporter.projectsCsv(_projects);
      case 'safety':
        return CsvExporter.safetyChecksCsv(_safetyChecks);
      default:
        return '';
    }
  }

  Future<int> createSavedFilter(SavedFilterDraft draft) =>
      repository.createSavedFilter(draft);

  Future<void> deleteSavedFilter(int id) => repository.deleteSavedFilter(id);

  Future<int> createItemPhoto(ItemPhotoDraft draft) =>
      repository.createItemPhoto(draft);

  Future<void> deleteItemPhoto(int id) => repository.deleteItemPhoto(id);

  Future<String> exportBackupJson() => repository.exportBackupJson();

  Future<HomeKeepBackup> importBackupJson(String jsonText) =>
      repository.importBackupJson(jsonText);

  Future<void> clearAllData({bool resetOnboarding = false}) =>
      repository.clearAllData(resetOnboarding: resetOnboarding);

  @override
  void dispose() {
    for (final sub in _subscriptions) {
      sub.cancel();
    }
    super.dispose();
  }
}

/// Inherited notifier providing [HomeKeepController] down the widget tree.
class HomeKeepScope extends InheritedNotifier<HomeKeepController> {
  const HomeKeepScope({
    super.key,
    required HomeKeepController controller,
    required super.child,
  }) : super(notifier: controller);

  static HomeKeepController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<HomeKeepScope>();
    assert(scope != null, 'No HomeKeepScope found in widget tree.');
    return scope!.notifier!;
  }
}
