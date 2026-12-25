import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/data/claim_repository.dart';
import 'package:homekeep/data/homekeep_database.dart';
import 'package:homekeep/data/homekeep_repository.dart';
import 'package:homekeep/domain/models/item_category.dart';
import 'package:homekeep/domain/models/warranty_claim.dart';

void main() {
  late HomeKeepDatabase db;
  late HomeKeepRepository repo;

  setUp(() {
    db = HomeKeepDatabase.inMemory();
    repo = HomeKeepRepository(db, clock: () => DateTime(2026, 6, 15));
  });
  tearDown(() async => db.close());

  test('claim lifecycle stamps filed and resolved dates', () async {
    final itemId = await repo.createItem(
      const HomeItemDraft(name: 'Washer', category: ItemCategory.appliance),
    );
    final id = await repo.createWarrantyClaim(
      WarrantyClaimDraft(
        itemId: itemId,
        title: 'Motor fault',
        status: ClaimStatus.draft,
        amountClaimed: 300,
      ),
    );
    var claim = (await repo.watchWarrantyClaims().first).single;
    expect(claim.filedAt, isNull);

    await repo.advanceClaimStatus(id, ClaimStatus.filed);
    claim = (await repo.watchWarrantyClaims().first).single;
    expect(claim.filedAt, DateTime(2026, 6, 15));
    expect(claim.resolvedAt, isNull);

    await repo.advanceClaimStatus(id, ClaimStatus.approved);
    claim = (await repo.watchWarrantyClaims().first).single;
    expect(claim.resolvedAt, DateTime(2026, 6, 15));

    await repo.advanceClaimStatus(id, ClaimStatus.inReview);
    claim = (await repo.watchWarrantyClaims().first).single;
    expect(claim.resolvedAt, isNull, reason: 'reopening clears resolution');

    await repo.deleteWarrantyClaim(id);
    expect(await repo.watchWarrantyClaims().first, isEmpty);
  });

  test('deleting item cascades claims', () async {
    final itemId = await repo.createItem(
      const HomeItemDraft(name: 'Oven', category: ItemCategory.appliance),
    );
    await repo.createWarrantyClaim(
      WarrantyClaimDraft(
        itemId: itemId,
        title: 'Heater',
        status: ClaimStatus.filed,
      ),
    );
    await repo.deleteItem(itemId);
    expect(await repo.watchWarrantyClaims().first, isEmpty);
  });
}
