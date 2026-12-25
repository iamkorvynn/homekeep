import 'package:material_ui/material_ui.dart';

import 'homekeep_colors.dart';

/// Material 3 theme builder for HomeKeep using Sora (display / headlines) and
/// Manrope (body / UI), locked to DESIGN.md §2–§4.
abstract final class HomeTheme {
  static const String displayFont = 'Sora';
  static const String bodyFont = 'Manrope';

  static const double screenPadding = 20.0;
  static const double cardGap = 14.0;
  static const double sectionGap = 24.0;

  static const double radiusInput = 14.0;
  static const double radiusButton = 16.0;
  static const double radiusCard = 20.0;
  static const double radiusSheet = 28.0;

  static ThemeData light() => _build(Brightness.light);

  static ThemeData dark() => _build(Brightness.dark);

  static BoxDecoration cardDecoration(
    BuildContext context, {
    Color? color,
    double radius = radiusCard,
    Color? borderColor,
    bool elevated = true,
  }) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return BoxDecoration(
      color: color ?? scheme.surfaceContainer,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: borderColor ??
            (isDark ? HomeColors.darkOutlineVariant : HomeColors.slateOutline8),
        width: 1,
      ),
      boxShadow: elevated && !isDark
          ? const [
              BoxShadow(
                color: Color(0x0D22333B),
                blurRadius: 16,
                offset: Offset(0, 6),
              ),
            ]
          : null,
    );
  }

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final colorScheme = isDark
        ? const ColorScheme.dark(
            primary: HomeColors.brass,
            onPrimary: HomeColors.slate,
            primaryContainer: HomeColors.darkSurfaceHigh,
            onPrimaryContainer: HomeColors.paper,
            secondary: HomeColors.darkMoss,
            onSecondary: HomeColors.slate,
            secondaryContainer: HomeColors.darkMossSoft,
            onSecondaryContainer: HomeColors.paper,
            tertiary: HomeColors.brass,
            onTertiary: HomeColors.slate,
            tertiaryContainer: HomeColors.darkBrassSoft,
            onTertiaryContainer: HomeColors.brass,
            error: HomeColors.darkRust,
            onError: Color(0xFF28100C),
            errorContainer: HomeColors.darkRustSoft,
            onErrorContainer: Color(0xFFF6D5CD),
            surface: HomeColors.darkBg,
            onSurface: HomeColors.darkOnSurface,
            onSurfaceVariant: HomeColors.darkOnSurfaceMuted,
            surfaceContainerLowest: Color(0xFF0C1418),
            surfaceContainerLow: HomeColors.darkSurfaceLow,
            surfaceContainer: HomeColors.darkSurface,
            surfaceContainerHigh: HomeColors.darkSurfaceHigh,
            surfaceContainerHighest: HomeColors.darkSurfaceHighest,
            outline: HomeColors.darkOutline,
            outlineVariant: HomeColors.darkOutlineVariant,
          )
        : const ColorScheme.light(
            primary: HomeColors.slate,
            onPrimary: HomeColors.paper,
            primaryContainer: HomeColors.brassSoft,
            onPrimaryContainer: HomeColors.slate,
            secondary: HomeColors.mossDeep,
            onSecondary: Colors.white,
            secondaryContainer: HomeColors.mossSoft,
            onSecondaryContainer: HomeColors.mossDeep,
            tertiary: HomeColors.brassDeep,
            onTertiary: Colors.white,
            tertiaryContainer: HomeColors.brassSoft,
            onTertiaryContainer: HomeColors.brassDeep,
            error: HomeColors.rust,
            onError: Colors.white,
            errorContainer: HomeColors.rustSoft,
            onErrorContainer: HomeColors.rust,
            surface: HomeColors.paper,
            onSurface: HomeColors.ink,
            onSurfaceVariant: HomeColors.inkMuted,
            surfaceContainerLowest: Colors.white,
            surfaceContainerLow: Color(0xFFF3EEE3),
            surfaceContainer: HomeColors.stone,
            surfaceContainerHigh: HomeColors.stoneDeep,
            surfaceContainerHighest: Color(0xFFD2C7B0),
            outline: HomeColors.slateOutline16,
            outlineVariant: HomeColors.slateOutline8,
          );

    final textColor = colorScheme.onSurface;
    final mutedColor = colorScheme.onSurfaceVariant;

    final textTheme = TextTheme(
      displayLarge: TextStyle(
        fontFamily: displayFont,
        fontSize: 36,
        height: 42 / 36,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.6,
        color: textColor,
      ),
      displayMedium: TextStyle(
        fontFamily: displayFont,
        fontSize: 32,
        height: 40 / 32,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
        color: textColor,
      ),
      headlineMedium: TextStyle(
        fontFamily: displayFont,
        fontSize: 24,
        height: 32 / 24,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.25,
        color: textColor,
      ),
      headlineSmall: TextStyle(
        fontFamily: displayFont,
        fontSize: 20,
        height: 27 / 20,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
      titleLarge: TextStyle(
        fontFamily: bodyFont,
        fontSize: 18,
        height: 24 / 18,
        fontWeight: FontWeight.w700,
        color: textColor,
      ),
      titleMedium: TextStyle(
        fontFamily: bodyFont,
        fontSize: 16,
        height: 22 / 16,
        fontWeight: FontWeight.w700,
        color: textColor,
      ),
      titleSmall: TextStyle(
        fontFamily: bodyFont,
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w700,
        color: textColor,
      ),
      bodyLarge: TextStyle(
        fontFamily: bodyFont,
        fontSize: 15,
        height: 22 / 15,
        fontWeight: FontWeight.w400,
        color: textColor,
      ),
      bodyMedium: TextStyle(
        fontFamily: bodyFont,
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w400,
        color: textColor,
      ),
      bodySmall: TextStyle(
        fontFamily: bodyFont,
        fontSize: 12,
        height: 16 / 12,
        fontWeight: FontWeight.w500,
        color: mutedColor,
      ),
      labelLarge: TextStyle(
        fontFamily: bodyFont,
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w700,
        color: textColor,
      ),
      labelMedium: TextStyle(
        fontFamily: bodyFont,
        fontSize: 12,
        height: 16 / 12,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.45,
        color: mutedColor,
      ),
      labelSmall: TextStyle(
        fontFamily: bodyFont,
        fontSize: 11,
        height: 14 / 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.65,
        color: mutedColor,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      textTheme: textTheme,
      fontFamily: bodyFont,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.headlineMedium,
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainer,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 52),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          backgroundColor: isDark ? HomeColors.brass : HomeColors.slate,
          foregroundColor: isDark ? HomeColors.slate : HomeColors.paper,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
          textStyle: const TextStyle(
            fontFamily: bodyFont,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          side: BorderSide(color: colorScheme.outline),
          foregroundColor: colorScheme.onSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
          textStyle: const TextStyle(
            fontFamily: bodyFont,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(0, 44),
          foregroundColor: isDark ? HomeColors.brass : HomeColors.brassDeep,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
          textStyle: const TextStyle(
            fontFamily: bodyFont,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: isDark ? HomeColors.brass : HomeColors.slate,
        foregroundColor: isDark ? HomeColors.slate : HomeColors.paper,
        elevation: 3,
        focusElevation: 4,
        hoverElevation: 4,
        highlightElevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        extendedTextStyle: const TextStyle(
          fontFamily: bodyFont,
          fontSize: 15,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.1,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        indicatorColor:
            isDark ? HomeColors.darkBrassSoft : HomeColors.brassSoft,
        height: 76,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: bodyFont,
            fontSize: 11.5,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected
                ? (isDark ? HomeColors.brass : HomeColors.slate)
                : colorScheme.onSurfaceVariant,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 23,
            color: selected
                ? (isDark ? HomeColors.brass : HomeColors.slate)
                : colorScheme.onSurfaceVariant,
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? HomeColors.darkSurfaceLow : Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: BorderSide(color: colorScheme.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.8),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: BorderSide(color: colorScheme.error, width: 1.4),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: BorderSide(color: colorScheme.error, width: 1.8),
        ),
        errorStyle: TextStyle(
          fontFamily: bodyFont,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: colorScheme.error,
        ),
        labelStyle: TextStyle(
          fontFamily: bodyFont,
          fontSize: 14,
          color: colorScheme.onSurfaceVariant,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colorScheme.surfaceContainer,
        selectedColor: isDark ? HomeColors.brass : HomeColors.slate,
        checkmarkColor: isDark ? HomeColors.slate : HomeColors.paper,
        labelStyle: TextStyle(
          fontFamily: bodyFont,
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: colorScheme.onSurface,
        ),
        secondaryLabelStyle: TextStyle(
          fontFamily: bodyFont,
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: isDark ? HomeColors.slate : HomeColors.paper,
        ),
        side: BorderSide(color: colorScheme.outlineVariant),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return isDark ? HomeColors.brass : HomeColors.slate;
            }
            return colorScheme.surfaceContainerLow;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return isDark ? HomeColors.slate : HomeColors.paper;
            }
            return colorScheme.onSurface;
          }),
          side: WidgetStatePropertyAll(
            BorderSide(color: colorScheme.outline),
          ),
          textStyle: const WidgetStatePropertyAll(
            TextStyle(
              fontFamily: bodyFont,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return isDark ? HomeColors.slate : HomeColors.paper;
          }
          return colorScheme.onSurfaceVariant;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return isDark ? HomeColors.brass : HomeColors.slate;
          }
          return colorScheme.surfaceContainerHighest;
        }),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor:
            isDark ? HomeColors.darkSurfaceHighest : HomeColors.slate,
        contentTextStyle: const TextStyle(
          fontFamily: bodyFont,
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: HomeColors.paper,
        ),
        actionTextColor: HomeColors.brass,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(radiusSheet)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        titleTextStyle: textTheme.headlineSmall,
        contentTextStyle: textTheme.bodyMedium,
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
