import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/csv_exporter.dart';
import 'package:homekeep/domain/models/home_records.dart';
import 'package:homekeep/domain/models/item_category.dart';
import 'package:homekeep/domain/models/room_icon.dart';

void main() {
  test('field escaping quotes commas, quotes, newlines', () {
    expect(CsvExporter.escapeField('plain'), 'plain');
    expect(CsvExporter.escapeField('a,b'), '"a,b"');
    expect(CsvExporter.escapeField('say "hi"'), '"say ""hi"""');
    expect(CsvExporter.escapeField('line1\nline2'), '"line1\nline2"');
    expect(CsvExporter.escapeField(null), '');
    expect(CsvExporter.escapeField(DateTime(2026, 6, 5)), '2026-06-05');
  });

  test('items CSV has header, room name, escaped notes', () {
    final csv = CsvExporter.itemsCsv(
      [
        HomeItemRecord(
          id: 1,
          name: 'Washer, front load',
          roomId: 7,
          category: ItemCategory.appliance,
          purchaseDate: DateTime(2024, 1, 2),
          purchasePrice: 899,
          notes: 'Bought "on sale"',
          createdAt: DateTime(2024, 1, 2),
          updatedAt: DateTime(2024, 1, 2),
        ),
      ],
      [
        RoomRecord(
          id: 7,
          name: 'Laundry',
          iconKey: RoomIconKey.house,
          createdAt: DateTime(2024, 1, 1),
          updatedAt: DateTime(2024, 1, 1),
        ),
      ],
    );
    final lines = csv.split('\n');
    expect(lines.first, startsWith('id,name,room,category'));
    expect(lines[1], contains('"Washer, front load"'));
    expect(lines[1], contains('Laundry'));
    expect(lines[1], contains('2024-01-02'));
    expect(lines[1], contains('"Bought ""on sale"""'));
  });

  test('empty data set still exports header', () {
    expect(CsvExporter.tasksCsv(const []), contains('intervalDays'));
    expect(CsvExporter.budgetsCsv(const []), contains('monthlyLimit'));
  });
}
