import '../models/contractor.dart';

/// Aggregated history for one contractor.
class ContractorSummary {
  const ContractorSummary({
    required this.contractor,
    required this.visitCount,
    required this.totalSpend,
    required this.averageVisitRating,
    required this.lastVisitAt,
  });

  final ContractorRecord contractor;
  final int visitCount;
  final double totalSpend;

  /// Mean of rated visits, or null when no visit was rated.
  final double? averageVisitRating;
  final DateTime? lastVisitAt;

  /// Directory rating blended with visit ratings (visits weigh double).
  double get effectiveRating {
    final visit = averageVisitRating;
    if (visit == null) return contractor.rating.toDouble();
    if (contractor.rating == 0) return visit;
    return (contractor.rating + visit * 2) / 3;
  }
}

/// Pure contractor directory analytics.
abstract final class ContractorCalculator {
  static List<ContractorVisitRecord> visitsFor(
    int contractorId,
    List<ContractorVisitRecord> visits,
  ) {
    return visits.where((v) => v.contractorId == contractorId).toList()
      ..sort((a, b) => b.visitedAt.compareTo(a.visitedAt));
  }

  static ContractorSummary summarize(
    ContractorRecord contractor,
    List<ContractorVisitRecord> visits,
  ) {
    final mine = visitsFor(contractor.id, visits);
    final rated = mine.where((v) => v.rating != null).toList();
    return ContractorSummary(
      contractor: contractor,
      visitCount: mine.length,
      totalSpend: mine.fold(0.0, (sum, v) => sum + (v.cost ?? 0)),
      averageVisitRating: rated.isEmpty
          ? null
          : rated.fold(0, (sum, v) => sum + v.rating!) / rated.length,
      lastVisitAt: mine.isEmpty ? null : mine.first.visitedAt,
    );
  }

  /// Favourites first, then effective rating, then most visits, then name.
  static List<ContractorSummary> ranked(
    List<ContractorRecord> contractors,
    List<ContractorVisitRecord> visits,
  ) {
    final summaries = contractors.map((c) => summarize(c, visits)).toList()
      ..sort((a, b) {
        if (a.contractor.isFavorite != b.contractor.isFavorite) {
          return a.contractor.isFavorite ? -1 : 1;
        }
        final byRating = b.effectiveRating.compareTo(a.effectiveRating);
        if (byRating != 0) return byRating;
        final byVisits = b.visitCount.compareTo(a.visitCount);
        if (byVisits != 0) return byVisits;
        return a.contractor.name.compareTo(b.contractor.name);
      });
    return summaries;
  }

  static List<ContractorSummary> filterByTrade(
    List<ContractorSummary> summaries,
    ContractorTrade? trade,
  ) {
    if (trade == null) return summaries;
    return summaries.where((s) => s.contractor.trade == trade).toList();
  }

  static List<ContractorSummary> search(
    List<ContractorSummary> summaries,
    String query,
  ) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return summaries;
    return summaries.where((s) {
      final c = s.contractor;
      return c.name.toLowerCase().contains(q) ||
          c.trade.label.toLowerCase().contains(q) ||
          (c.phone ?? '').contains(q) ||
          (c.email ?? '').toLowerCase().contains(q);
    }).toList();
  }

  static double totalSpendAll(List<ContractorVisitRecord> visits) =>
      visits.fold(0.0, (sum, v) => sum + (v.cost ?? 0));

  static int daysSinceLastVisit(ContractorSummary summary, DateTime now) {
    final last = summary.lastVisitAt;
    if (last == null) return -1;
    return DateTime(
      now.year,
      now.month,
      now.day,
    ).difference(DateTime(last.year, last.month, last.day)).inDays;
  }

  /// Star label like "★★★★☆" built from text glyphs (not an icon font).
  static String starLabel(double rating) {
    final full = rating.round().clamp(0, 5);
    return '${'★' * full}${'☆' * (5 - full)}';
  }
}
