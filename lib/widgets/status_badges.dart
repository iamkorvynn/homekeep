import 'package:material_ui/material_ui.dart';

import '../domain/logic/date_utils.dart';
import '../domain/models/due_status.dart';
import '../theme/homekeep_colors.dart';

/// Compact badge showing overdue / due today / upcoming status with safe contrast.
class DueBadge extends StatelessWidget {
  const DueBadge({
    super.key,
    required this.dueDate,
    required this.status,
    required this.now,
    this.compact = false,
  });

  final DateTime dueDate;
  final DueStatus status;
  final DateTime now;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color bg;
    final Color fg;

    switch (status) {
      case DueStatus.overdue:
        bg = isDark ? HomeColors.darkRustSoft : HomeColors.rustSoft;
        fg = isDark ? HomeColors.darkRust : HomeColors.rust;
      case DueStatus.dueToday:
        bg = isDark ? HomeColors.darkBrassSoft : HomeColors.brassSoft;
        fg = isDark ? HomeColors.brass : HomeColors.brassDeep;
      case DueStatus.upcoming:
        bg = isDark ? HomeColors.darkMossSoft : HomeColors.mossSoft;
        fg = isDark ? HomeColors.darkMoss : HomeColors.mossDeep;
    }

    final text = compact
        ? HomeDateUtils.relativeDueLabel(dueDate, now: now)
        : HomeDateUtils.relativeDueLabel(dueDate, now: now);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'Manrope',
          fontSize: compact ? 11 : 12,
          fontWeight: FontWeight.w700,
          color: fg,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

/// Compact warranty expiry badge showing days remaining or status.
class WarrantyBadge extends StatelessWidget {
  const WarrantyBadge({
    super.key,
    required this.status,
    required this.expiryDate,
    required this.now,
  });

  final WarrantyStatus status;
  final DateTime? expiryDate;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    if (status == WarrantyStatus.none || expiryDate == null) {
      return const SizedBox.shrink();
    }
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color bg;
    final Color fg;
    switch (status) {
      case WarrantyStatus.expired:
        bg = isDark ? HomeColors.darkRustSoft : HomeColors.rustSoft;
        fg = isDark ? HomeColors.darkRust : HomeColors.rust;
      case WarrantyStatus.expiringSoon:
      case WarrantyStatus.expiringQuarter:
        bg = isDark ? HomeColors.darkBrassSoft : HomeColors.brassSoft;
        fg = isDark ? HomeColors.brass : HomeColors.brassDeep;
      case WarrantyStatus.active:
        bg = isDark ? HomeColors.darkMossSoft : HomeColors.mossSoft;
        fg = isDark ? HomeColors.darkMoss : HomeColors.mossDeep;
      case WarrantyStatus.none:
        return const SizedBox.shrink();
    }

    final diff = HomeDateUtils.daysBetween(now, expiryDate!);
    final label = diff < 0
        ? 'Expired ${-diff}d ago'
        : diff == 0
            ? 'Expires today'
            : '${HomeDateUtils.warrantyDaysLabel(expiryDate, now: now)} left';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'Manrope',
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
          color: fg,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
