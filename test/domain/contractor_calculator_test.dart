import 'package:flutter_test/flutter_test.dart';
import 'package:homekeep/domain/logic/contractor_calculator.dart';
import 'package:homekeep/domain/models/contractor.dart';

ContractorRecord contractor({
  int id = 1,
  String name = 'Ace Plumbing',
  ContractorTrade trade = ContractorTrade.plumbing,
  int rating = 0,
  bool favorite = false,
}) => ContractorRecord(
  id: id,
  name: name,
  trade: trade,
  rating: rating,
  isFavorite: favorite,
  createdAt: DateTime(2026, 1, 1),
  updatedAt: DateTime(2026, 1, 1),
);

ContractorVisitRecord visit({
  int contractorId = 1,
  required DateTime at,
  double? cost,
  int? rating,
}) => ContractorVisitRecord(
  id: at.day,
  contractorId: contractorId,
  title: 'Job',
  visitedAt: at,
  cost: cost,
  rating: rating,
);

void main() {
  test('summary aggregates visits, spend, ratings, last visit', () {
    final s = ContractorCalculator.summarize(contractor(rating: 4), [
      visit(at: DateTime(2026, 5, 1), cost: 100, rating: 5),
      visit(at: DateTime(2026, 6, 1), cost: 50, rating: 3),
      visit(contractorId: 2, at: DateTime(2026, 6, 2), cost: 999),
    ]);
    expect(s.visitCount, 2);
    expect(s.totalSpend, 150);
    expect(s.averageVisitRating, 4);
    expect(s.lastVisitAt, DateTime(2026, 6, 1));
    expect(s.effectiveRating, closeTo((4 + 8) / 3, 0.001));
  });

  test('effective rating falls back sensibly', () {
    expect(
      ContractorCalculator.summarize(
        contractor(rating: 3),
        const [],
      ).effectiveRating,
      3,
    );
    expect(
      ContractorCalculator.summarize(contractor(), [
        visit(at: DateTime(2026, 6, 1), rating: 2),
      ]).effectiveRating,
      2,
    );
    expect(
      ContractorCalculator.summarize(contractor(), const []).effectiveRating,
      0,
    );
  });

  test('ranked puts favourites, then rating, then visits first', () {
    final ranked = ContractorCalculator.ranked(
      [
        contractor(id: 1, name: 'Bravo', rating: 5),
        contractor(id: 2, name: 'Alpha', rating: 1, favorite: true),
        contractor(id: 3, name: 'Charlie', rating: 5),
      ],
      [visit(contractorId: 3, at: DateTime(2026, 6, 1))],
    );
    expect(ranked.map((s) => s.contractor.name), ['Alpha', 'Charlie', 'Bravo']);
  });

  test('trade filter and search', () {
    final summaries = ContractorCalculator.ranked([
      contractor(id: 1, name: 'Ace Plumbing'),
      contractor(
        id: 2,
        name: 'Bright Sparks',
        trade: ContractorTrade.electrical,
      ),
    ], const []);
    expect(
      ContractorCalculator.filterByTrade(
        summaries,
        ContractorTrade.electrical,
      ).single.contractor.name,
      'Bright Sparks',
    );
    expect(ContractorCalculator.filterByTrade(summaries, null).length, 2);
    expect(
      ContractorCalculator.search(summaries, 'ace').single.contractor.name,
      'Ace Plumbing',
    );
    expect(ContractorCalculator.search(summaries, 'zzz'), isEmpty);
    expect(ContractorCalculator.search(summaries, '  ').length, 2);
  });

  test('days since last visit and star label', () {
    final s = ContractorCalculator.summarize(contractor(), [
      visit(at: DateTime(2026, 6, 10)),
    ]);
    expect(
      ContractorCalculator.daysSinceLastVisit(s, DateTime(2026, 6, 15)),
      5,
    );
    expect(
      ContractorCalculator.daysSinceLastVisit(
        ContractorCalculator.summarize(contractor(), const []),
        DateTime(2026, 6, 15),
      ),
      -1,
    );
    expect(ContractorCalculator.starLabel(4.4), '★★★★☆');
    expect(ContractorCalculator.starLabel(0), '☆☆☆☆☆');
    expect(ContractorCalculator.starLabel(9), '★★★★★');
  });
}
