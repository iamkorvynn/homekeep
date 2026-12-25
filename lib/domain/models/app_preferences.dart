/// Persisted theme preference choice.
enum AppThemeChoice {
  system('system', 'System'),
  light('light', 'Light'),
  dark('dark', 'Dark');

  const AppThemeChoice(this.storageKey, this.label);

  final String storageKey;
  final String label;

  static AppThemeChoice fromStorage(String? value) {
    for (final mode in AppThemeChoice.values) {
      if (mode.storageKey == value) return mode;
    }
    return AppThemeChoice.system;
  }

  static bool isValidStorageKey(String? value) {
    if (value == null) return false;
    return AppThemeChoice.values.any((m) => m.storageKey == value);
  }
}

/// Persisted display currency choice.
enum CurrencyChoice {
  usd('USD', r'$', 'US Dollar', 2),
  eur('EUR', '€', 'Euro', 2),
  gbp('GBP', '£', 'British Pound', 2),
  cad('CAD', r'CA$', 'Canadian Dollar', 2),
  aud('AUD', r'A$', 'Australian Dollar', 2),
  jpy('JPY', '¥', 'Japanese Yen', 0),
  inr('INR', '₹', 'Indian Rupee', 2);

  const CurrencyChoice(this.code, this.symbol, this.label, this.decimals);

  final String code;
  final String symbol;
  final String label;
  final int decimals;

  String get storageKey => code;

  static CurrencyChoice fromStorage(String? value) {
    for (final c in CurrencyChoice.values) {
      if (c.code == value) return c;
    }
    return CurrencyChoice.usd;
  }

  static bool isValidStorageKey(String? value) {
    if (value == null) return false;
    return CurrencyChoice.values.any((c) => c.code == value);
  }
}

/// Singleton user preferences persisted in SQLite.
class UserPreferences {
  const UserPreferences({
    this.themeMode = AppThemeChoice.system,
    this.currency = CurrencyChoice.usd,
    this.notificationsEnabled = false,
    this.onboardingCompleted = false,
  });

  final AppThemeChoice themeMode;
  final CurrencyChoice currency;
  final bool notificationsEnabled;
  final bool onboardingCompleted;

  UserPreferences copyWith({
    AppThemeChoice? themeMode,
    CurrencyChoice? currency,
    bool? notificationsEnabled,
    bool? onboardingCompleted,
  }) {
    return UserPreferences(
      themeMode: themeMode ?? this.themeMode,
      currency: currency ?? this.currency,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is UserPreferences &&
            other.themeMode == themeMode &&
            other.currency == currency &&
            other.notificationsEnabled == notificationsEnabled &&
            other.onboardingCompleted == onboardingCompleted;
  }

  @override
  int get hashCode => Object.hash(
        themeMode,
        currency,
        notificationsEnabled,
        onboardingCompleted,
      );
}
