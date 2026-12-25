import '../models/app_preferences.dart';

/// Formats and parses currency values according to the selected [CurrencyChoice].
abstract final class CurrencyFormatter {
  /// Formats [amount] with grouping separators and currency symbol.
  static String format(
    double amount, {
    required CurrencyChoice currency,
    bool showZeroDecimals = false,
  }) {
    final negative = amount < 0;
    final abs = amount.abs();
    final decimals = currency.decimals;
    final fixed = abs.toStringAsFixed(decimals);
    final parts = fixed.split('.');
    final intPart = _groupThousands(parts[0]);

    String numeric;
    if (decimals == 0) {
      numeric = intPart;
    } else if (!showZeroDecimals && parts[1] == '0' * decimals) {
      numeric = intPart;
    } else {
      numeric = '$intPart.${parts[1]}';
    }
    return negative
        ? '-${currency.symbol}$numeric'
        : '${currency.symbol}$numeric';
  }

  /// Compact format for chart labels and tight stat tiles (e.g. `$1.2k`).
  static String formatCompact(
    double amount, {
    required CurrencyChoice currency,
  }) {
    final negative = amount < 0;
    final abs = amount.abs();
    String body;
    if (abs >= 1000000) {
      body = '${(abs / 1000000).toStringAsFixed(1)}M';
    } else if (abs >= 1000) {
      final k = abs / 1000;
      body = k >= 10 ? '${k.toStringAsFixed(0)}k' : '${k.toStringAsFixed(1)}k';
      body = body.replaceAll('.0k', 'k');
    } else {
      return format(amount, currency: currency);
    }
    return negative ? '-${currency.symbol}$body' : '${currency.symbol}$body';
  }

  static String _groupThousands(String digits) {
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      final fromEnd = digits.length - i;
      if (i > 0 && fromEnd % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }
}
