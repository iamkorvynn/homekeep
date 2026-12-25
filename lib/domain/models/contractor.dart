/// Trade a contractor specialises in.
enum ContractorTrade {
  general('general', 'General'),
  plumbing('plumbing', 'Plumbing'),
  electrical('electrical', 'Electrical'),
  hvac('hvac', 'HVAC'),
  carpentry('carpentry', 'Carpentry'),
  painting('painting', 'Painting'),
  roofing('roofing', 'Roofing'),
  landscaping('landscaping', 'Landscaping'),
  cleaning('cleaning', 'Cleaning'),
  appliance('appliance', 'Appliance repair');

  const ContractorTrade(this.storageKey, this.label);
  final String storageKey;
  final String label;

  static ContractorTrade fromStorage(String? value) {
    for (final trade in ContractorTrade.values) {
      if (trade.storageKey == value) return trade;
    }
    return ContractorTrade.general;
  }
}

/// Immutable contractor / provider directory entry. Rating is 0 (unrated)
/// to 5 stars as set by the user.
class ContractorRecord {
  const ContractorRecord({
    required this.id,
    required this.name,
    required this.trade,
    this.phone,
    this.email,
    this.rating = 0,
    this.isFavorite = false,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String name;
  final ContractorTrade trade;
  final String? phone;
  final String? email;
  final int rating;
  final bool isFavorite;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  String get contactLabel {
    final parts = [phone, email].whereType<String>().where((s) => s.isNotEmpty);
    return parts.isEmpty
        ? trade.label
        : '${trade.label} · ${parts.join(' · ')}';
  }
}

/// One visit by a contractor, optionally tied to an item or room.
class ContractorVisitRecord {
  const ContractorVisitRecord({
    required this.id,
    required this.contractorId,
    this.itemId,
    this.roomId,
    required this.title,
    required this.visitedAt,
    this.cost,
    this.rating,
    this.notes,
  });

  final int id;
  final int contractorId;
  final int? itemId;
  final int? roomId;
  final String title;
  final DateTime visitedAt;
  final double? cost;

  /// Per-visit rating 1-5 when the user scored the visit.
  final int? rating;
  final String? notes;
}
