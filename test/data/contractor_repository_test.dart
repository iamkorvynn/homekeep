import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/data/contractor_repository.dart';
import 'package:homekeep/data/homekeep_database.dart';
import 'package:homekeep/data/homekeep_repository.dart';
import 'package:homekeep/domain/models/contractor.dart';

void main() {
  late HomeKeepDatabase db;
  late HomeKeepRepository repo;

  setUp(() {
    db = HomeKeepDatabase.inMemory();
    repo = HomeKeepRepository(db, clock: () => DateTime(2026, 6, 15));
  });
  tearDown(() async => db.close());

  test('starts empty', () async {
    expect(await repo.watchContractors().first, isEmpty);
    expect(await repo.watchContractorVisits().first, isEmpty);
  });

  test('contractor and visit round trip with cascade delete', () async {
    final id = await repo.createContractor(
      const ContractorDraft(
        name: 'Ace Plumbing',
        trade: ContractorTrade.plumbing,
        phone: '555-0100',
        rating: 9,
        isFavorite: true,
      ),
    );
    final created = (await repo.watchContractors().first).single;
    expect(created.rating, 5, reason: 'rating clamps to 5');
    expect(created.isFavorite, isTrue);

    await repo.createContractorVisit(
      ContractorVisitDraft(
        contractorId: id,
        title: 'Fixed leak',
        visitedAt: DateTime(2026, 6, 1),
        cost: 120,
        rating: 5,
      ),
    );
    expect(
      (await repo.watchContractorVisits().first).single.title,
      'Fixed leak',
    );

    await repo.updateContractor(
      id,
      const ContractorDraft(
        name: 'Ace Plumbing Co',
        trade: ContractorTrade.plumbing,
      ),
    );
    expect(
      (await repo.watchContractors().first).single.name,
      'Ace Plumbing Co',
    );

    await repo.deleteContractor(id);
    expect(await repo.watchContractors().first, isEmpty);
    expect(await repo.watchContractorVisits().first, isEmpty);
  });
}
