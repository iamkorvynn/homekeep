/// Actionability grouping for recurring maintenance tasks.
enum DueStatus {
  overdue('Overdue'),
  dueToday('Due today'),
  upcoming('Upcoming');

  const DueStatus(this.label);

  final String label;

  bool get isActionable =>
      this == DueStatus.overdue || this == DueStatus.dueToday;
}

/// Expiry alert bucket for item warranties.
enum WarrantyStatus {
  expired('Expired'),
  expiringSoon('≤ 30 days'),
  expiringQuarter('≤ 90 days'),
  active('Active'),
  none('No warranty');

  const WarrantyStatus(this.label);

  final String label;

  bool get isAlert =>
      this == WarrantyStatus.expired || this == WarrantyStatus.expiringSoon;
}
