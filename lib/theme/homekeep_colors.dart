import 'package:material_ui/material_ui.dart';

/// Locked HomeKeep color palette from DESIGN.md §2 with WCAG contrast verified.
///
/// Rules:
/// - [brass] (#C98A2B) is for fills, icons ≥20dp, rings, charts, and large
///   display elements ONLY — never small text on Paper or Stone.
/// - Small brass-family text uses [brassDeep] (#8F5E14).
/// - Small success text uses [mossDeep] (#3E5A38).
abstract final class HomeColors {
  // Core locked palette
  static const Color slate = Color(0xFF22333B);
  static const Color brass = Color(0xFFC98A2B);
  static const Color brassDeep = Color(0xFF8F5E14);
  static const Color brassSoft = Color(0xFFF3E4C6);
  static const Color stone = Color(0xFFE8E0D0);
  static const Color stoneDeep = Color(0xFFDDD3BF);
  static const Color paper = Color(0xFFFAF7F0);
  static const Color ink = Color(0xFF1E2A30);
  static const Color inkMuted = Color(0xFF4A5A62);
  static const Color moss = Color(0xFF5B7553);
  static const Color mossDeep = Color(0xFF3E5A38);
  static const Color mossSoft = Color(0xFFDEE7D9);
  static const Color rust = Color(0xFFA63D2A);
  static const Color rustSoft = Color(0xFFF3DDD7);

  // Subtle Slate outlines & shadows
  static const Color slateOutline8 = Color(0x1422333B);
  static const Color slateOutline16 = Color(0x2922333B);

  // Dark theme Slate-tinted surfaces (Paper text, Brass/Moss/Rust accents)
  static const Color darkBg = Color(0xFF121C21);
  static const Color darkSurfaceLow = Color(0xFF17242A);
  static const Color darkSurface = Color(0xFF1E2E35);
  static const Color darkSurfaceHigh = Color(0xFF263942);
  static const Color darkSurfaceHighest = Color(0xFF304752);
  static const Color darkOnSurface = Color(0xFFF4EFE4);
  static const Color darkOnSurfaceMuted = Color(0xFFC3CCC8);
  static const Color darkOutline = Color(0x3DF4EFE4);
  static const Color darkOutlineVariant = Color(0x1FF4EFE4);
  static const Color darkBrassSoft = Color(0x33C98A2B);
  static const Color darkMoss = Color(0xFF8EB185);
  static const Color darkMossSoft = Color(0x2E8EB185);
  static const Color darkRust = Color(0xFFE38B78);
  static const Color darkRustSoft = Color(0x33A63D2A);

  /// Brass-family text color safe on current brightness surface.
  static Color brassText(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? brass : brassDeep;
  }

  /// Success text color safe on current brightness surface.
  static Color mossText(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? darkMoss : mossDeep;
  }

  /// Danger/overdue text color safe on current brightness surface.
  static Color rustText(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? darkRust : rust;
  }
}
