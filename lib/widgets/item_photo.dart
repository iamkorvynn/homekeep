import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../domain/models/item_category.dart';
import '../theme/homekeep_colors.dart';
import 'home_icons.dart';
import 'phosphor_shim.dart';

/// Displays an item's local photo when available, or a graceful Phosphor
/// category glyph disc otherwise.
class ItemPhoto extends StatelessWidget {
  const ItemPhoto({
    super.key,
    required this.category,
    this.photoPath,
    this.size = 48,
    this.borderRadius = 16,
  });

  final ItemCategory category;
  final String? photoPath;
  final double size;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final path = photoPath?.trim();
    final hasFile = path != null && path.isNotEmpty && File(path).existsSync();

    if (hasFile) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: Image.file(
          File(path),
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _FallbackGlyph(
            category: category,
            size: size,
            borderRadius: borderRadius,
          ),
        ),
      );
    }

    return _FallbackGlyph(
      category: category,
      size: size,
      borderRadius: borderRadius,
    );
  }
}

class _FallbackGlyph extends StatelessWidget {
  const _FallbackGlyph({
    required this.category,
    required this.size,
    required this.borderRadius,
  });

  final ItemCategory category;
  final double size;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = HomeIcons.colorForCategory(category);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: isDark ? HomeColors.darkSurfaceHigh : HomeColors.paper,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: isDark ? HomeColors.darkOutlineVariant : HomeColors.slateOutline8,
        ),
      ),
      child: Center(
        child: PhosphorIcon(
          HomeIcons.forCategory(category),
          size: size * 0.5,
          color: isDark ? HomeColors.paper : accent,
          duotoneSecondaryColor: HomeColors.brass,
          duotoneSecondaryOpacity: isDark ? 0.35 : 0.28,
        ),
      ),
    );
  }
}
