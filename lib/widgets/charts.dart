import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../domain/logic/schedule_calculator.dart';
import '../domain/logic/stats_calculator.dart';
import '../theme/homekeep_colors.dart';
import 'home_icons.dart';

/// Hand-painted animated horizontal bar chart for spend by item category.
class SpendByCategoryChart extends StatelessWidget {
  const SpendByCategoryChart({
    super.key,
    required this.entries,
    required this.formatAmount,
    this.maxItems = 6,
  });

  final List<CategorySpend> entries;
  final String Function(double amount) formatAmount;
  final int maxItems;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return Text(
        'Log a service cost to see spend by category.',
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
      );
    }

    final visible = entries.take(maxItems).toList();
    final maxVal = visible.fold<double>(
      0,
      (prev, e) => math.max(prev, e.amount),
    );
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final textTheme = Theme.of(context).textTheme;
    final trackColor = Theme.of(context).colorScheme.surfaceContainerHigh;

    return Column(
      children: [
        for (var i = 0; i < visible.length; i++)
          Padding(
            padding: EdgeInsets.only(bottom: i == visible.length - 1 ? 0 : 12),
            child: _AnimatedHorizontalBar(
              label: visible[i].category.label,
              valueLabel: formatAmount(visible[i].amount),
              fraction: maxVal <= 0 ? 0 : (visible[i].amount / maxVal),
              color: HomeIcons.colorForCategory(visible[i].category),
              trackColor: trackColor,
              reduceMotion: reduce,
              textTheme: textTheme,
            ),
          ),
      ],
    );
  }
}

/// Hand-painted animated horizontal bar chart for spend by service provider.
class SpendByProviderChart extends StatelessWidget {
  const SpendByProviderChart({
    super.key,
    required this.entries,
    required this.formatAmount,
    this.maxItems = 5,
  });

  final List<ProviderSpend> entries;
  final String Function(double amount) formatAmount;
  final int maxItems;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return Text(
        'Add a provider and cost when logging service to compare spend.',
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
      );
    }

    const palette = [
      HomeColors.slate,
      HomeColors.brass,
      HomeColors.moss,
      Color(0xFF3E6670),
      HomeColors.rust,
    ];

    final visible = entries.take(maxItems).toList();
    final maxVal = visible.fold<double>(
      0,
      (prev, e) => math.max(prev, e.amount),
    );
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final textTheme = Theme.of(context).textTheme;
    final trackColor = Theme.of(context).colorScheme.surfaceContainerHigh;

    return Column(
      children: [
        for (var i = 0; i < visible.length; i++)
          Padding(
            padding: EdgeInsets.only(bottom: i == visible.length - 1 ? 0 : 12),
            child: _AnimatedHorizontalBar(
              label: visible[i].provider,
              valueLabel: formatAmount(visible[i].amount),
              fraction: maxVal <= 0 ? 0 : (visible[i].amount / maxVal),
              color: palette[i % palette.length],
              trackColor: trackColor,
              reduceMotion: reduce,
              textTheme: textTheme,
            ),
          ),
      ],
    );
  }
}

class _AnimatedHorizontalBar extends StatelessWidget {
  const _AnimatedHorizontalBar({
    required this.label,
    required this.valueLabel,
    required this.fraction,
    required this.color,
    required this.trackColor,
    required this.reduceMotion,
    required this.textTheme,
  });

  final String label;
  final String valueLabel;
  final double fraction;
  final Color color;
  final Color trackColor;
  final bool reduceMotion;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    final target = fraction.clamp(0.0, 1.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: textTheme.titleSmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            Text(valueLabel, style: textTheme.bodySmall),
          ],
        ),
        const SizedBox(height: 6),
        if (reduceMotion)
          _BarCanvas(fraction: target, color: color, trackColor: trackColor)
        else
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: target),
            duration: const Duration(milliseconds: 520),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) => _BarCanvas(
              fraction: value,
              color: color,
              trackColor: trackColor,
            ),
          ),
      ],
    );
  }
}

class _BarCanvas extends StatelessWidget {
  const _BarCanvas({
    required this.fraction,
    required this.color,
    required this.trackColor,
  });

  final double fraction;
  final Color color;
  final Color trackColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 12,
      width: double.infinity,
      child: CustomPaint(
        painter: _HorizontalBarPainter(
          fraction: fraction,
          color: color,
          trackColor: trackColor,
        ),
      ),
    );
  }
}

class _HorizontalBarPainter extends CustomPainter {
  _HorizontalBarPainter({
    required this.fraction,
    required this.color,
    required this.trackColor,
  });

  final double fraction;
  final Color color;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final r = Radius.circular(size.height / 2);
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, r),
      Paint()..color = trackColor,
    );
    if (fraction <= 0.005) return;
    final barW = math.max(size.height, size.width * fraction.clamp(0.0, 1.0));
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, barW, size.height),
        r,
      ),
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant _HorizontalBarPainter oldDelegate) {
    return oldDelegate.fraction != fraction ||
        oldDelegate.color != color ||
        oldDelegate.trackColor != trackColor;
  }
}

/// Hand-painted animated vertical bar chart for upcoming maintenance tasks.
class UpcomingTasksChart extends StatelessWidget {
  const UpcomingTasksChart({
    super.key,
    required this.buckets,
    this.height = 138,
  });

  final List<UpcomingBucket> buckets;
  final double height;

  @override
  Widget build(BuildContext context) {
    final maxCount = buckets.fold<int>(0, (m, b) => math.max(m, b.count));
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      height: height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final bucket in buckets)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      '${bucket.count}',
                      style: textTheme.labelMedium?.copyWith(
                        color: bucket.isOverdue && bucket.count > 0
                            ? HomeColors.rustText(context)
                            : scheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Expanded(
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: TweenAnimationBuilder<double>(
                          tween: Tween<double>(
                            begin: reduce ? 1.0 : 0.0,
                            end: 1.0,
                          ),
                          duration: Duration(milliseconds: reduce ? 0 : 540),
                          curve: Curves.easeOutCubic,
                          builder: (context, anim, _) {
                            final ratio = maxCount == 0
                                ? 0.0
                                : (bucket.count / maxCount) * anim;
                            final barColor = bucket.isOverdue
                                ? HomeColors.rust
                                : bucket.isToday
                                    ? HomeColors.brass
                                    : (isDark
                                        ? HomeColors.darkMoss
                                        : HomeColors.slate);
                            return CustomPaint(
                              size: const Size(double.infinity, double.infinity),
                              painter: _VerticalBarPainter(
                                ratio: ratio,
                                barColor: barColor,
                                trackColor: scheme.surfaceContainerHigh,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      bucket.label,
                      style: textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _VerticalBarPainter extends CustomPainter {
  _VerticalBarPainter({
    required this.ratio,
    required this.barColor,
    required this.trackColor,
  });

  final double ratio;
  final Color barColor;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final barW = math.min(28.0, size.width);
    final left = (size.width - barW) / 2;
    const radius = Radius.circular(8);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(left, 0, barW, size.height),
        radius,
      ),
      Paint()..color = trackColor,
    );

    if (ratio <= 0.005) return;
    final barH = math.max(8.0, size.height * ratio.clamp(0.0, 1.0));
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(left, size.height - barH, barW, barH),
        radius,
      ),
      Paint()..color = barColor,
    );
  }

  @override
  bool shouldRepaint(covariant _VerticalBarPainter oldDelegate) {
    return oldDelegate.ratio != ratio ||
        oldDelegate.barColor != barColor ||
        oldDelegate.trackColor != trackColor;
  }
}
