import 'date_utils.dart';

/// Inline form validation rules for HomeKeep forms.
abstract final class HomeValidators {
  static const int maxRoomName = 60;
  static const int maxItemName = 80;
  static const int maxTaskTitle = 100;
  static const int maxServiceTitle = 100;
  static const int maxDocTitle = 100;
  static const int maxShortField = 80;
  static const int maxNotes = 1000;
  static const int maxIntervalDays = 3650;
  static const double maxCost = 10000000;

  static String? roomName(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return 'Enter a room or area name.';
    if (trimmed.length > maxRoomName) {
      return 'Keep the name under $maxRoomName characters.';
    }
    return null;
  }

  static String? itemName(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return 'Enter an item or system name.';
    if (trimmed.length > maxItemName) {
      return 'Keep the name under $maxItemName characters.';
    }
    return null;
  }

  static String? taskTitle(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return 'Enter a maintenance task title.';
    if (trimmed.length > maxTaskTitle) {
      return 'Keep the title under $maxTaskTitle characters.';
    }
    return null;
  }

  static String? serviceTitle(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return 'Enter a service or repair title.';
    if (trimmed.length > maxServiceTitle) {
      return 'Keep the title under $maxServiceTitle characters.';
    }
    return null;
  }

  static String? documentTitle(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return 'Enter a document title.';
    if (trimmed.length > maxDocTitle) {
      return 'Keep the title under $maxDocTitle characters.';
    }
    return null;
  }

  static String? optionalShortField(String? value, String label) {
    final trimmed = (value ?? '').trim();
    if (trimmed.length > maxShortField) {
      return 'Keep $label under $maxShortField characters.';
    }
    return null;
  }

  static String? optionalNotes(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.length > maxNotes) {
      return 'Keep notes under $maxNotes characters.';
    }
    return null;
  }

  static String? intervalDays(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return 'Enter a repeat interval in days.';
    final parsed = int.tryParse(trimmed);
    if (parsed == null) return 'Enter a whole number of days.';
    if (parsed < 1) return 'Interval must be at least 1 day.';
    if (parsed > maxIntervalDays) {
      return 'Interval cannot exceed $maxIntervalDays days (10 years).';
    }
    return null;
  }

  static String? optionalCost(String? value, {String label = 'amount'}) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return null;
    final parsed = parseCost(trimmed);
    if (parsed == null) return 'Enter a valid $label.';
    if (parsed < 0) return '${_capitalize(label)} cannot be negative.';
    if (parsed > maxCost) return 'Enter a smaller $label.';
    return null;
  }

  /// Parses an optional cost/price string (strips commas and leading symbols).
  static double? parseCost(String? value) {
    if (value == null) return null;
    final cleaned = value
        .trim()
        .replaceAll(',', '')
        .replaceAll(RegExp(r'[\$€£¥₹]|CA\$|A\$'), '')
        .trim();
    if (cleaned.isEmpty) return null;
    return double.tryParse(cleaned);
  }

  /// Ensures warranty expiry is not before purchase date when both are set.
  static String? warrantyRange(DateTime? purchaseDate, DateTime? warrantyExpiry) {
    if (purchaseDate == null || warrantyExpiry == null) return null;
    if (HomeDateUtils.dateOnly(warrantyExpiry)
        .isBefore(HomeDateUtils.dateOnly(purchaseDate))) {
      return 'Warranty expiry cannot be before the purchase date.';
    }
    return null;
  }

  /// Prevents future service or purchase dates beyond [now].
  static String? notFutureDate(
    DateTime? date, {
    required DateTime now,
    required String label,
  }) {
    if (date == null) return null;
    if (HomeDateUtils.dateOnly(date).isAfter(HomeDateUtils.dateOnly(now))) {
      return '$label cannot be in the future.';
    }
    return null;
  }

  static String _capitalize(String value) {
    if (value.isEmpty) return value;
    return '${value[0].toUpperCase()}${value.substring(1)}';
  }
}
