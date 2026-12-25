import '../models/budget.dart';
import '../models/consumable.dart';
import '../models/contractor.dart';
import '../models/home_records.dart';
import '../models/meter_reading.dart';
import '../models/project.dart';
import '../models/safety_check.dart';

/// RFC 4180-style CSV export for HomeKeep data sets.
///
/// Fields containing commas, quotes, or newlines are quoted and inner
/// quotes doubled. Dates export as ISO yyyy-MM-dd.
abstract final class CsvExporter {
  static String escapeField(Object? value) {
    if (value == null) return '';
    final text = value is DateTime ? _date(value) : value.toString();
    if (text.contains(',') || text.contains('"') || text.contains('\n')) {
      return '"${text.replaceAll('"', '""')}"';
    }
    return text;
  }

  static String _date(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  static String _rows(List<String> header, List<List<Object?>> rows) {
    final lines = [header.map(escapeField).join(',')];
    for (final row in rows) {
      lines.add(row.map(escapeField).join(','));
    }
    return lines.join('\n');
  }

  static String itemsCsv(List<HomeItemRecord> items, List<RoomRecord> rooms) {
    final roomNames = {for (final r in rooms) r.id: r.name};
    return _rows(
      [
        'id',
        'name',
        'room',
        'category',
        'brand',
        'model',
        'serialNumber',
        'purchaseDate',
        'purchasePrice',
        'warrantyExpiryDate',
        'archived',
        'notes',
      ],
      [
        for (final i in items)
          [
            i.id,
            i.name,
            roomNames[i.roomId],
            i.category.label,
            i.brand,
            i.model,
            i.serialNumber,
            i.purchaseDate,
            i.purchasePrice,
            i.warrantyExpiryDate,
            i.isArchived,
            i.notes,
          ],
      ],
    );
  }

  static String tasksCsv(List<MaintenanceTaskRecord> tasks) {
    return _rows(
      [
        'id',
        'title',
        'itemId',
        'roomId',
        'intervalDays',
        'nextDueAt',
        'enabled',
      ],
      [
        for (final t in tasks)
          [
            t.id,
            t.title,
            t.itemId,
            t.roomId,
            t.intervalDays,
            t.effectiveDueAt,
            t.isEnabled,
          ],
      ],
    );
  }

  static String serviceLogsCsv(List<ServiceLogRecord> logs) {
    return _rows(
      [
        'id',
        'title',
        'type',
        'performedAt',
        'cost',
        'provider',
        'itemId',
        'roomId',
        'skipped',
        'notes',
      ],
      [
        for (final l in logs)
          [
            l.id,
            l.title,
            l.serviceType.label,
            l.performedAt,
            l.cost,
            l.provider,
            l.itemId,
            l.roomId,
            l.wasSkipped,
            l.notes,
          ],
      ],
    );
  }

  static String budgetsCsv(List<BudgetRecord> budgets) {
    return _rows(
      ['id', 'name', 'scope', 'roomId', 'category', 'monthlyLimit', 'notes'],
      [
        for (final b in budgets)
          [
            b.id,
            b.name,
            b.scope.label,
            b.roomId,
            b.category?.label,
            b.monthlyLimit,
            b.notes,
          ],
      ],
    );
  }

  static String contractorsCsv(List<ContractorRecord> contractors) {
    return _rows(
      ['id', 'name', 'trade', 'phone', 'email', 'rating', 'favorite', 'notes'],
      [
        for (final c in contractors)
          [
            c.id,
            c.name,
            c.trade.label,
            c.phone,
            c.email,
            c.rating,
            c.isFavorite,
            c.notes,
          ],
      ],
    );
  }

  static String consumablesCsv(List<ConsumableRecord> items) {
    return _rows(
      [
        'id',
        'name',
        'category',
        'quantity',
        'unit',
        'reorderThreshold',
        'unitCost',
        'expiryDate',
      ],
      [
        for (final i in items)
          [
            i.id,
            i.name,
            i.category.label,
            i.quantity,
            i.unit,
            i.reorderThreshold,
            i.unitCost,
            i.expiryDate,
          ],
      ],
    );
  }

  static String meterReadingsCsv(List<MeterReadingRecord> readings) {
    return _rows(
      ['id', 'meterType', 'reading', 'unit', 'readAt', 'costPerUnit', 'notes'],
      [
        for (final r in readings)
          [
            r.id,
            r.meterType.label,
            r.reading,
            r.unit,
            r.readAt,
            r.costPerUnit,
            r.notes,
          ],
      ],
    );
  }

  static String projectsCsv(List<ProjectRecord> projects) {
    return _rows(
      [
        'id',
        'name',
        'status',
        'roomId',
        'budget',
        'startDate',
        'targetDate',
        'notes',
      ],
      [
        for (final p in projects)
          [
            p.id,
            p.name,
            p.status.label,
            p.roomId,
            p.budget,
            p.startDate,
            p.targetDate,
            p.notes,
          ],
      ],
    );
  }

  static String safetyChecksCsv(List<SafetyCheckRecord> checks) {
    return _rows(
      [
        'id',
        'name',
        'type',
        'roomId',
        'intervalDays',
        'lastCheckedAt',
        'expiresAt',
        'notes',
      ],
      [
        for (final c in checks)
          [
            c.id,
            c.name,
            c.safetyType.label,
            c.roomId,
            c.intervalDays,
            c.lastCheckedAt,
            c.expiresAt,
            c.notes,
          ],
      ],
    );
  }
}
