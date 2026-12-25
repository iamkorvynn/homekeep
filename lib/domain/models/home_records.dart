import 'document_type.dart';
import 'due_status.dart';
import 'item_category.dart';
import 'room_icon.dart';
import 'service_type.dart';

/// Immutable domain model for a room or area inside the home.
class RoomRecord {
  const RoomRecord({
    required this.id,
    required this.name,
    this.iconKey = RoomIconKey.house,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String name;
  final RoomIconKey iconKey;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
}

/// Immutable domain model for an appliance or home system.
class HomeItemRecord {
  const HomeItemRecord({
    required this.id,
    required this.name,
    this.roomId,
    required this.category,
    this.brand,
    this.model,
    this.serialNumber,
    this.purchaseDate,
    this.purchasePrice,
    this.warrantyExpiryDate,
    this.photoPath,
    this.notes,
    this.isArchived = false,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String name;
  final int? roomId;
  final ItemCategory category;
  final String? brand;
  final String? model;
  final String? serialNumber;
  final DateTime? purchaseDate;
  final double? purchasePrice;
  final DateTime? warrantyExpiryDate;
  final String? photoPath;
  final String? notes;
  final bool isArchived;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Compact subtitle combining brand and model when present.
  String? get brandModelLabel {
    final parts = [brand, model]
        .whereType<String>()
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
    if (parts.isEmpty) return null;
    return parts.join(' · ');
  }
}

/// Immutable domain model for a recurring maintenance task.
///
/// Tasks may belong to an item ([itemId] non-null), to a room directly
/// ([itemId] null and [roomId] non-null), or to the whole home (both null).
class MaintenanceTaskRecord {
  const MaintenanceTaskRecord({
    required this.id,
    this.itemId,
    this.roomId,
    required this.title,
    required this.intervalDays,
    required this.startDate,
    this.lastCompletedAt,
    required this.nextDueAt,
    this.snoozedUntil,
    this.notes,
    this.isEnabled = true,
  });

  final int id;
  final int? itemId;
  final int? roomId;
  final String title;
  final int intervalDays;
  final DateTime startDate;
  final DateTime? lastCompletedAt;
  final DateTime nextDueAt;
  final DateTime? snoozedUntil;
  final String? notes;
  final bool isEnabled;

  /// Effective due date accounting for an active snooze.
  DateTime get effectiveDueAt {
    if (snoozedUntil != null && snoozedUntil!.isAfter(nextDueAt)) {
      return snoozedUntil!;
    }
    return nextDueAt;
  }

  /// Human-readable scope label for home/room-level tasks.
  bool get isHomeLevel => itemId == null && roomId == null;
  bool get isRoomLevel => itemId == null && roomId != null;
}

/// Immutable domain model for a service, repair, inspection, or task log.
class ServiceLogRecord {
  const ServiceLogRecord({
    required this.id,
    this.itemId,
    this.taskId,
    this.roomId,
    required this.title,
    required this.serviceType,
    required this.performedAt,
    this.cost,
    this.provider,
    this.notes,
    this.wasSkipped = false,
    this.previousDueAt,
    this.previousLastCompletedAt,
    this.previousSnoozedUntil,
  });

  final int id;
  final int? itemId;
  final int? taskId;
  final int? roomId;
  final String title;
  final ServiceType serviceType;
  final DateTime performedAt;
  final double? cost;
  final String? provider;
  final String? notes;
  final bool wasSkipped;
  final DateTime? previousDueAt;
  final DateTime? previousLastCompletedAt;
  final DateTime? previousSnoozedUntil;

  /// True when this log can restore a task's prior due state on undo.
  bool get canUndoTaskState => taskId != null && previousDueAt != null;
}

/// Immutable domain model for a document or note record attached to an item.
class ItemDocumentRecord {
  const ItemDocumentRecord({
    required this.id,
    required this.itemId,
    required this.title,
    required this.docType,
    required this.date,
    this.filePath,
    this.notes,
    required this.createdAt,
  });

  final int id;
  final int itemId;
  final String title;
  final DocumentType docType;
  final DateTime date;
  final String? filePath;
  final String? notes;
  final DateTime createdAt;
}

/// Derived view joining a maintenance task with its optional item/room context.
class ScheduledTaskView {
  const ScheduledTaskView({
    required this.task,
    this.item,
    this.room,
    required this.effectiveDueDate,
    required this.status,
    required this.daysFromToday,
  });

  final MaintenanceTaskRecord task;
  final HomeItemRecord? item;
  final RoomRecord? room;
  final DateTime effectiveDueDate;
  final DueStatus status;
  final int daysFromToday;

  String get contextLabel {
    if (item != null && room != null) {
      return '${item!.name} · ${room!.name}';
    }
    if (item != null) return item!.name;
    if (room != null) return room!.name;
    return 'Whole home';
  }
}

/// Derived view combining an item with its room, schedule status, warranty, and spend.
class ItemWithSummary {
  const ItemWithSummary({
    required this.item,
    this.room,
    required this.nextDueAt,
    required this.nextDueStatus,
    required this.overdueTaskCount,
    required this.dueTodayTaskCount,
    required this.taskCount,
    required this.warrantyStatus,
    required this.warrantyDaysRemaining,
    required this.warrantyProgress,
    required this.lastServiceDate,
    required this.totalServiceSpend,
    required this.documentCount,
  });

  final HomeItemRecord item;
  final RoomRecord? room;
  final DateTime? nextDueAt;
  final DueStatus? nextDueStatus;
  final int overdueTaskCount;
  final int dueTodayTaskCount;
  final int taskCount;
  final WarrantyStatus warrantyStatus;
  final int? warrantyDaysRemaining;
  final double warrantyProgress;
  final DateTime? lastServiceDate;
  final double totalServiceSpend;
  final int documentCount;
}

/// Derived view summarizing a room's item counts and urgent tasks.
class RoomWithSummary {
  const RoomWithSummary({
    required this.room,
    required this.activeItemCount,
    required this.archivedItemCount,
    required this.overdueTaskCount,
    required this.dueTodayTaskCount,
    required this.nextDueAt,
  });

  final RoomRecord room;
  final int activeItemCount;
  final int archivedItemCount;
  final int overdueTaskCount;
  final int dueTodayTaskCount;
  final DateTime? nextDueAt;

  int get totalItemCount => activeItemCount + archivedItemCount;
}

/// Derived warranty alert entry sorted by expiry date.
class WarrantyEntry {
  const WarrantyEntry({
    required this.item,
    this.room,
    required this.expiryDate,
    required this.status,
    required this.daysRemaining,
    required this.progress,
  });

  final HomeItemRecord item;
  final RoomRecord? room;
  final DateTime expiryDate;
  final WarrantyStatus status;
  final int daysRemaining;
  final double progress;
}
