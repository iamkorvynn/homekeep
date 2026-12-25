import 'package:material_ui/material_ui.dart';

import '../theme/homekeep_colors.dart';

/// Hand-painted architectural house/roof mark used on Splash and headers.
/// Animates stroke draw-in via [progress] (0.0 → 1.0).
class HomeKeepMark extends StatelessWidget {
  const HomeKeepMark({
    super.key,
    this.size = 96,
    this.progress = 1.0,
    this.strokeColor,
    this.accentColor = HomeColors.brass,
  });

  final double size;
  final double progress;
  final Color? strokeColor;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final resolvedStroke =
        strokeColor ?? (isDark ? HomeColors.paper : HomeColors.slate);
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _HomeKeepMarkPainter(
          progress: progress.clamp(0.0, 1.0),
          strokeColor: resolvedStroke,
          accentColor: accentColor,
          fillColor: isDark ? HomeColors.darkSurface : HomeColors.stone,
        ),
      ),
    );
  }
}

class _HomeKeepMarkPainter extends CustomPainter {
  _HomeKeepMarkPainter({
    required this.progress,
    required this.strokeColor,
    required this.accentColor,
    required this.fillColor,
  });

  final double progress;
  final Color strokeColor;
  final Color accentColor;
  final Color fillColor;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bgPaint = Paint()
      ..color = fillColor.withValues(alpha: progress.clamp(0.0, 1.0))
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, w, h),
        Radius.circular(w * 0.28),
      ),
      bgPaint,
    );

    final housePath = Path()
      ..moveTo(w * 0.18, h * 0.50)
      ..lineTo(w * 0.50, h * 0.23)
      ..lineTo(w * 0.82, h * 0.50)
      ..lineTo(w * 0.72, h * 0.50)
      ..lineTo(w * 0.72, h * 0.77)
      ..lineTo(w * 0.28, h * 0.77)
      ..lineTo(w * 0.28, h * 0.50)
      ..close();

    final strokePaint = Paint()
      ..color = strokeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.065
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    for (final metric in housePath.computeMetrics()) {
      final extract = metric.extractPath(0, metric.length * progress);
      canvas.drawPath(extract, strokePaint);
    }

    // Brass chimney accent dot that pops in late in the sequence.
    final dotProgress = ((progress - 0.55) / 0.45).clamp(0.0, 1.0);
    if (dotProgress > 0) {
      final dotPaint = Paint()
        ..color = accentColor
        ..style = PaintingStyle.fill;
      canvas.drawCircle(
        Offset(w * 0.50, h * 0.60),
        w * 0.095 * dotProgress,
        dotPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _HomeKeepMarkPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.strokeColor != strokeColor ||
        oldDelegate.accentColor != accentColor ||
        oldDelegate.fillColor != fillColor;
  }
}

/// Hand-painted onboarding and empty-state illustration variants in the locked
/// palette (zero licence-unclear third-party artwork).
enum HomeIllustrationKind {
  knowHome,
  maintenance,
  warrantyHistory,
  emptyItems,
  emptyRooms,
  emptyTasks,
  emptyWarranties,
  emptyHistory,
}

class HomeIllustration extends StatelessWidget {
  const HomeIllustration({
    super.key,
    required this.kind,
    this.size = 176,
  });

  final HomeIllustrationKind kind;
  final double size;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      width: size,
      height: size * 0.85,
      child: CustomPaint(
        painter: _HomeIllustrationPainter(kind: kind, isDark: isDark),
      ),
    );
  }
}

class _HomeIllustrationPainter extends CustomPainter {
  _HomeIllustrationPainter({required this.kind, required this.isDark});

  final HomeIllustrationKind kind;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final primary = isDark ? HomeColors.paper : HomeColors.slate;
    final surface = isDark ? HomeColors.darkSurface : HomeColors.stone;
    final surfaceHi = isDark ? HomeColors.darkSurfaceHigh : Colors.white;
    final outline = isDark ? HomeColors.darkOutline : HomeColors.slateOutline16;

    // Soft architectural backdrop blob.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(w * 0.5, h * 0.54),
          width: w * 0.86,
          height: h * 0.72,
        ),
        Radius.circular(h * 0.34),
      ),
      Paint()..color = surface,
    );

    // Subtle Brass orbit ring.
    canvas.drawCircle(
      Offset(w * 0.77, h * 0.24),
      w * 0.08,
      Paint()..color = HomeColors.brass.withValues(alpha: isDark ? 0.45 : 0.85),
    );
    canvas.drawCircle(
      Offset(w * 0.22, h * 0.72),
      w * 0.045,
      Paint()..color = HomeColors.moss.withValues(alpha: 0.75),
    );

    final cardPaint = Paint()..color = surfaceHi;
    final strokePaint = Paint()
      ..color = outline
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    final linePaint = Paint()
      ..color = primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    switch (kind) {
      case HomeIllustrationKind.knowHome:
      case HomeIllustrationKind.emptyRooms:
        // Floor-plan grid + roof silhouette.
        final rect = RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(w * 0.5, h * 0.57),
            width: w * 0.50,
            height: h * 0.42,
          ),
          const Radius.circular(14),
        );
        canvas.drawRRect(rect, cardPaint);
        canvas.drawRRect(rect, strokePaint);
        // Roof chevron.
        final roof = Path()
          ..moveTo(w * 0.21, h * 0.41)
          ..lineTo(w * 0.50, h * 0.19)
          ..lineTo(w * 0.79, h * 0.41);
        canvas.drawPath(roof, linePaint);
        // Interior room dividers.
        canvas.drawLine(
          Offset(w * 0.50, h * 0.36),
          Offset(w * 0.50, h * 0.78),
          strokePaint,
        );
        canvas.drawLine(
          Offset(w * 0.25, h * 0.57),
          Offset(w * 0.75, h * 0.57),
          strokePaint,
        );
        canvas.drawCircle(
          Offset(w * 0.38, h * 0.47),
          6,
          Paint()..color = HomeColors.brass,
        );
        canvas.drawCircle(
          Offset(w * 0.62, h * 0.67),
          6,
          Paint()..color = HomeColors.moss,
        );

      case HomeIllustrationKind.maintenance:
      case HomeIllustrationKind.emptyTasks:
        // Checklist card with check circles.
        final card = RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(w * 0.5, h * 0.52),
            width: w * 0.54,
            height: h * 0.58,
          ),
          const Radius.circular(16),
        );
        canvas.drawRRect(card, cardPaint);
        canvas.drawRRect(card, strokePaint);
        for (var i = 0; i < 3; i++) {
          final cy = h * (0.37 + i * 0.15);
          final circleColor =
              i == 0 ? HomeColors.moss : (i == 1 ? HomeColors.brass : outline);
          canvas.drawCircle(
            Offset(w * 0.35, cy),
            w * 0.04,
            Paint()..color = circleColor,
          );
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(w * 0.43, cy - 4, w * (i == 2 ? 0.18 : 0.24), 8),
              const Radius.circular(4),
            ),
            Paint()..color = primary.withValues(alpha: i == 0 ? 0.85 : 0.35),
          );
        }

      case HomeIllustrationKind.warrantyHistory:
      case HomeIllustrationKind.emptyWarranties:
        // Shield with brass arc and check mark.
        final shield = Path()
          ..moveTo(w * 0.5, h * 0.18)
          ..lineTo(w * 0.72, h * 0.28)
          ..quadraticBezierTo(w * 0.73, h * 0.62, w * 0.50, h * 0.78)
          ..quadraticBezierTo(w * 0.27, h * 0.62, w * 0.28, h * 0.28)
          ..close();
        canvas.drawPath(shield, cardPaint);
        canvas.drawPath(shield, linePaint);
        final check = Path()
          ..moveTo(w * 0.41, h * 0.49)
          ..lineTo(w * 0.48, h * 0.56)
          ..lineTo(w * 0.60, h * 0.41);
        canvas.drawPath(
          check,
          Paint()
            ..color = HomeColors.brass
            ..style = PaintingStyle.stroke
            ..strokeWidth = 4.2
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round,
        );

      case HomeIllustrationKind.emptyItems:
        // Appliance card silhouette.
        final body = RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(w * 0.5, h * 0.53),
            width: w * 0.46,
            height: h * 0.58,
          ),
          const Radius.circular(14),
        );
        canvas.drawRRect(body, cardPaint);
        canvas.drawRRect(body, linePaint);
        canvas.drawLine(
          Offset(w * 0.27, h * 0.37),
          Offset(w * 0.73, h * 0.37),
          strokePaint,
        );
        canvas.drawCircle(
          Offset(w * 0.50, h * 0.58),
          w * 0.11,
          Paint()
            ..color = HomeColors.brass
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3.2,
        );
        canvas.drawCircle(
          Offset(w * 0.38, h * 0.31),
          3.5,
          Paint()..color = HomeColors.moss,
        );

      case HomeIllustrationKind.emptyHistory:
        // Receipt/bar chart timeline card.
        final card = RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(w * 0.5, h * 0.52),
            width: w * 0.56,
            height: h * 0.52,
          ),
          const Radius.circular(16),
        );
        canvas.drawRRect(card, cardPaint);
        canvas.drawRRect(card, strokePaint);
        final heights = [0.20, 0.32, 0.16, 0.28];
        final colors = [
          HomeColors.slate,
          HomeColors.brass,
          HomeColors.moss,
          HomeColors.rust,
        ];
        for (var i = 0; i < heights.length; i++) {
          final bx = w * (0.33 + i * 0.10);
          final bh = h * heights[i];
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(bx, h * 0.68 - bh, w * 0.065, bh),
              const Radius.circular(5),
            ),
            Paint()..color = colors[i],
          );
        }
    }
  }

  @override
  bool shouldRepaint(covariant _HomeIllustrationPainter oldDelegate) {
    return oldDelegate.kind != kind || oldDelegate.isDark != isDark;
  }
}
