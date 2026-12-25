import 'package:material_ui/material_ui.dart';

/// Flutter 3.50-compatible Phosphor icon descriptor that composes `IconData`
/// instead of extending the now-`final` `IconData` class.
class PhosphorIconData {
  const PhosphorIconData(this.primary, {this.secondary});

  final IconData primary;
  final IconData? secondary;

  bool get isDuotone => secondary != null;
}

/// Renders a Phosphor icon (including two-layer duotone icons) using the
/// bundled MIT-licensed Phosphor TTF fonts.
class PhosphorIcon extends StatelessWidget {
  const PhosphorIcon(
    this.icon, {
    super.key,
    this.size,
    this.color,
    this.duotoneSecondaryColor,
    this.duotoneSecondaryOpacity = 0.24,
    this.semanticLabel,
  });

  final PhosphorIconData icon;
  final double? size;
  final Color? color;
  final Color? duotoneSecondaryColor;
  final double duotoneSecondaryOpacity;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    final resolvedSize = size ?? iconTheme.size ?? 24.0;
    final resolvedColor = color ?? iconTheme.color;

    if (!icon.isDuotone) {
      return Icon(
        icon.primary,
        size: resolvedSize,
        color: resolvedColor,
        semanticLabel: semanticLabel,
      );
    }

    final secondaryBase = duotoneSecondaryColor ?? resolvedColor;
    final secondaryColor = secondaryBase?.withValues(
      alpha: duotoneSecondaryOpacity,
    );

    return Semantics(
      label: semanticLabel,
      child: ExcludeSemantics(
        child: SizedBox(
          width: resolvedSize,
          height: resolvedSize,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(icon.secondary!, size: resolvedSize, color: secondaryColor),
              Icon(icon.primary, size: resolvedSize, color: resolvedColor),
            ],
          ),
        ),
      ),
    );
  }
}

/// Regular-weight Phosphor icons (MIT License; codepoints verified against
/// bundled `assets/fonts/Phosphor.ttf`).
abstract final class PhosphorIconsRegular {
  static const _family = 'PhosphorRegular';

  static const archive = PhosphorIconData(
    IconData(0xe00c, fontFamily: _family),
  );
  static const arrowCounterClockwise = PhosphorIconData(
    IconData(0xe038, fontFamily: _family),
  );
  static const arrowLeft = PhosphorIconData(
    IconData(0xe058, fontFamily: _family),
  );
  static const arrowRight = PhosphorIconData(
    IconData(0xe06c, fontFamily: _family),
  );
  static const bathtub = PhosphorIconData(
    IconData(0xe81e, fontFamily: _family),
  );
  static const bed = PhosphorIconData(IconData(0xe0cc, fontFamily: _family));
  static const bell = PhosphorIconData(IconData(0xe0ce, fontFamily: _family));
  static const bellSlash = PhosphorIconData(
    IconData(0xe0d4, fontFamily: _family),
  );
  static const boxArrowUp = PhosphorIconData(
    IconData(0xee54, fontFamily: _family),
  );
  static const broom = PhosphorIconData(IconData(0xec54, fontFamily: _family));
  static const buildings = PhosphorIconData(
    IconData(0xe102, fontFamily: _family),
  );
  static const calendarBlank = PhosphorIconData(
    IconData(0xe10a, fontFamily: _family),
  );
  static const calendarCheck = PhosphorIconData(
    IconData(0xe712, fontFamily: _family),
  );
  static const calendarPlus = PhosphorIconData(
    IconData(0xe714, fontFamily: _family),
  );
  static const camera = PhosphorIconData(IconData(0xe10e, fontFamily: _family));
  static const caretDown = PhosphorIconData(
    IconData(0xe136, fontFamily: _family),
  );
  static const caretRight = PhosphorIconData(
    IconData(0xe13a, fontFamily: _family),
  );
  static const caretUp = PhosphorIconData(
    IconData(0xe13c, fontFamily: _family),
  );
  static const chartBar = PhosphorIconData(
    IconData(0xe150, fontFamily: _family),
  );
  static const chartLineUp = PhosphorIconData(
    IconData(0xe156, fontFamily: _family),
  );
  static const check = PhosphorIconData(IconData(0xe182, fontFamily: _family));
  static const checkCircle = PhosphorIconData(
    IconData(0xe184, fontFamily: _family),
  );
  static const clipboardText = PhosphorIconData(
    IconData(0xe198, fontFamily: _family),
  );
  static const clock = PhosphorIconData(IconData(0xe19a, fontFamily: _family));
  static const clockCounterClockwise = PhosphorIconData(
    IconData(0xe1a0, fontFamily: _family),
  );
  static const cookingPot = PhosphorIconData(
    IconData(0xe764, fontFamily: _family),
  );
  static const copy = PhosphorIconData(IconData(0xe1ca, fontFamily: _family));
  static const couch = PhosphorIconData(IconData(0xe7f6, fontFamily: _family));
  static const cpu = PhosphorIconData(IconData(0xe610, fontFamily: _family));
  static const currencyDollar = PhosphorIconData(
    IconData(0xe550, fontFamily: _family),
  );
  static const desk = PhosphorIconData(IconData(0xed16, fontFamily: _family));
  static const desktop = PhosphorIconData(
    IconData(0xe560, fontFamily: _family),
  );
  static const door = PhosphorIconData(IconData(0xe61c, fontFamily: _family));
  static const dotsThreeVertical = PhosphorIconData(
    IconData(0xe208, fontFamily: _family),
  );
  static const downloadSimple = PhosphorIconData(
    IconData(0xe20c, fontFamily: _family),
  );
  static const drop = PhosphorIconData(IconData(0xe210, fontFamily: _family));
  static const export = PhosphorIconData(IconData(0xeaf0, fontFamily: _family));
  static const fan = PhosphorIconData(IconData(0xe9f2, fontFamily: _family));
  static const fileText = PhosphorIconData(
    IconData(0xe23a, fontFamily: _family),
  );
  static const fire = PhosphorIconData(IconData(0xe242, fontFamily: _family));
  static const firstAidKit = PhosphorIconData(
    IconData(0xe570, fontFamily: _family),
  );
  static const flame = PhosphorIconData(IconData(0xe624, fontFamily: _family));
  static const folder = PhosphorIconData(IconData(0xe24a, fontFamily: _family));
  static const funnel = PhosphorIconData(IconData(0xe266, fontFamily: _family));
  static const garage = PhosphorIconData(IconData(0xecd6, fontFamily: _family));
  static const gear = PhosphorIconData(IconData(0xe270, fontFamily: _family));
  static const hammer = PhosphorIconData(IconData(0xe80e, fontFamily: _family));
  static const house = PhosphorIconData(IconData(0xe2c2, fontFamily: _family));
  static const houseLine = PhosphorIconData(
    IconData(0xe2c4, fontFamily: _family),
  );
  static const image = PhosphorIconData(IconData(0xe2ca, fontFamily: _family));
  static const info = PhosphorIconData(IconData(0xe2ce, fontFamily: _family));
  static const key = PhosphorIconData(IconData(0xe2d6, fontFamily: _family));
  static const lamp = PhosphorIconData(IconData(0xe638, fontFamily: _family));
  static const lightbulb = PhosphorIconData(
    IconData(0xe2dc, fontFamily: _family),
  );
  static const lightning = PhosphorIconData(
    IconData(0xe2de, fontFamily: _family),
  );
  static const list = PhosphorIconData(IconData(0xe2f0, fontFamily: _family));
  static const lock = PhosphorIconData(IconData(0xe2fa, fontFamily: _family));
  static const magnifyingGlass = PhosphorIconData(
    IconData(0xe30c, fontFamily: _family),
  );
  static const minus = PhosphorIconData(IconData(0xe32a, fontFamily: _family));
  static const moon = PhosphorIconData(IconData(0xe330, fontFamily: _family));
  static const note = PhosphorIconData(IconData(0xe348, fontFamily: _family));
  static const notePencil = PhosphorIconData(
    IconData(0xe34c, fontFamily: _family),
  );
  static const oven = PhosphorIconData(IconData(0xed8c, fontFamily: _family));
  static const paintRoller = PhosphorIconData(
    IconData(0xe6f4, fontFamily: _family),
  );
  static const paperclip = PhosphorIconData(
    IconData(0xe39a, fontFamily: _family),
  );
  static const pencilSimple = PhosphorIconData(
    IconData(0xe3b4, fontFamily: _family),
  );
  static const pipeWrench = PhosphorIconData(
    IconData(0xed88, fontFamily: _family),
  );
  static const plug = PhosphorIconData(IconData(0xe946, fontFamily: _family));
  static const plus = PhosphorIconData(IconData(0xe3d4, fontFamily: _family));
  static const receipt = PhosphorIconData(
    IconData(0xe3ec, fontFamily: _family),
  );
  static const screwdriver = PhosphorIconData(
    IconData(0xe86e, fontFamily: _family),
  );
  static const securityCamera = PhosphorIconData(
    IconData(0xeca4, fontFamily: _family),
  );
  static const shieldCheck = PhosphorIconData(
    IconData(0xe40c, fontFamily: _family),
  );
  static const shieldWarning = PhosphorIconData(
    IconData(0xe412, fontFamily: _family),
  );
  static const shower = PhosphorIconData(IconData(0xe776, fontFamily: _family));
  static const skipForward = PhosphorIconData(
    IconData(0xe5a6, fontFamily: _family),
  );
  static const slidersHorizontal = PhosphorIconData(
    IconData(0xe434, fontFamily: _family),
  );
  static const snowflake = PhosphorIconData(
    IconData(0xe5aa, fontFamily: _family),
  );
  static const sortAscending = PhosphorIconData(
    IconData(0xe444, fontFamily: _family),
  );
  static const sparkle = PhosphorIconData(
    IconData(0xe6a2, fontFamily: _family),
  );
  static const squaresFour = PhosphorIconData(
    IconData(0xe464, fontFamily: _family),
  );
  static const star = PhosphorIconData(IconData(0xe46a, fontFamily: _family));
  static const stairs = PhosphorIconData(IconData(0xe8ec, fontFamily: _family));
  static const star = PhosphorIconData(IconData(0xe46a, fontFamily: _family));
  static const sun = PhosphorIconData(IconData(0xe472, fontFamily: _family));
  static const tag = PhosphorIconData(IconData(0xe478, fontFamily: _family));
  static const television = PhosphorIconData(
    IconData(0xe754, fontFamily: _family),
  );
  static const thermometer = PhosphorIconData(
    IconData(0xe5c6, fontFamily: _family),
  );
  static const toolbox = PhosphorIconData(
    IconData(0xeca0, fontFamily: _family),
  );
  static const trash = PhosphorIconData(IconData(0xe4a6, fontFamily: _family));
  static const tree = PhosphorIconData(IconData(0xe6da, fontFamily: _family));
  static const trendDown = PhosphorIconData(
    IconData(0xe4ac, fontFamily: _family),
  );
  static const trendUp = PhosphorIconData(
    IconData(0xe4ae, fontFamily: _family),
  );
  static const uploadSimple = PhosphorIconData(
    IconData(0xe4c0, fontFamily: _family),
  );
  static const wall = PhosphorIconData(IconData(0xe688, fontFamily: _family));
  static const warehouse = PhosphorIconData(
    IconData(0xecd4, fontFamily: _family),
  );
  static const warning = PhosphorIconData(
    IconData(0xe4e0, fontFamily: _family),
  );
  static const warningCircle = PhosphorIconData(
    IconData(0xe4e2, fontFamily: _family),
  );
  static const washingMachine = PhosphorIconData(
    IconData(0xede8, fontFamily: _family),
  );
  static const wifiHigh = PhosphorIconData(
    IconData(0xe4ea, fontFamily: _family),
  );
  static const wind = PhosphorIconData(IconData(0xe5d2, fontFamily: _family));
  static const wrench = PhosphorIconData(IconData(0xe5d4, fontFamily: _family));
  static const x = PhosphorIconData(IconData(0xe4f6, fontFamily: _family));
}

/// Fill-weight Phosphor icons (MIT License).
abstract final class PhosphorIconsFill {
  static const _family = 'PhosphorFill';

  static const calendarCheck = PhosphorIconData(
    IconData(0xe712, fontFamily: _family),
  );
  static const chartBar = PhosphorIconData(
    IconData(0xe150, fontFamily: _family),
  );
  static const checkCircle = PhosphorIconData(
    IconData(0xe184, fontFamily: _family),
  );
  static const clockCounterClockwise = PhosphorIconData(
    IconData(0xe1a0, fontFamily: _family),
  );
  static const drop = PhosphorIconData(IconData(0xe210, fontFamily: _family));
  static const fan = PhosphorIconData(IconData(0xe9f2, fontFamily: _family));
  static const gear = PhosphorIconData(IconData(0xe270, fontFamily: _family));
  static const house = PhosphorIconData(IconData(0xe2c2, fontFamily: _family));
  static const lightning = PhosphorIconData(
    IconData(0xe2de, fontFamily: _family),
  );
  static const shieldCheck = PhosphorIconData(
    IconData(0xe40c, fontFamily: _family),
  );
  static const squaresFour = PhosphorIconData(
    IconData(0xe464, fontFamily: _family),
  );
  static const tag = PhosphorIconData(IconData(0xe478, fontFamily: _family));
  static const toolbox = PhosphorIconData(
    IconData(0xeca0, fontFamily: _family),
  );
  static const wall = PhosphorIconData(IconData(0xe688, fontFamily: _family));
  static const warningCircle = PhosphorIconData(
    IconData(0xe4e2, fontFamily: _family),
  );
  static const washingMachine = PhosphorIconData(
    IconData(0xede8, fontFamily: _family),
  );
  static const wrench = PhosphorIconData(IconData(0xe5d4, fontFamily: _family));
}

/// Bold-weight Phosphor icons (MIT License).
abstract final class PhosphorIconsBold {
  static const _family = 'PhosphorBold';

  static const arrowRight = PhosphorIconData(
    IconData(0xe06c, fontFamily: _family),
  );
  static const check = PhosphorIconData(IconData(0xe182, fontFamily: _family));
  static const house = PhosphorIconData(IconData(0xe2c2, fontFamily: _family));
  static const plus = PhosphorIconData(IconData(0xe3d4, fontFamily: _family));
  static const x = PhosphorIconData(IconData(0xe4f6, fontFamily: _family));
}

/// Duotone-weight Phosphor icons (MIT License; secondary codepoints verified).
abstract final class PhosphorIconsDuotone {
  static const _family = 'PhosphorDuotone';

  static const bathtub = PhosphorIconData(
    IconData(0xe81e, fontFamily: _family),
    secondary: IconData(0xe81f, fontFamily: _family),
  );
  static const bed = PhosphorIconData(
    IconData(0xe0cc, fontFamily: _family),
    secondary: IconData(0xe0cd, fontFamily: _family),
  );
  static const bell = PhosphorIconData(
    IconData(0xe0ce, fontFamily: _family),
    secondary: IconData(0xe0cf, fontFamily: _family),
  );
  static const bellSlash = PhosphorIconData(
    IconData(0xe0d4, fontFamily: _family),
    secondary: IconData(0xe0d5, fontFamily: _family),
  );
  static const calendarCheck = PhosphorIconData(
    IconData(0xe712, fontFamily: _family),
    secondary: IconData(0xe713, fontFamily: _family),
  );
  static const chartBar = PhosphorIconData(
    IconData(0xe150, fontFamily: _family),
    secondary: IconData(0xe151, fontFamily: _family),
  );
  static const chartLineUp = PhosphorIconData(
    IconData(0xe156, fontFamily: _family),
    secondary: IconData(0xe157, fontFamily: _family),
  );
  static const checkCircle = PhosphorIconData(
    IconData(0xe184, fontFamily: _family),
    secondary: IconData(0xe185, fontFamily: _family),
  );
  static const clipboardText = PhosphorIconData(
    IconData(0xe198, fontFamily: _family),
    secondary: IconData(0xe199, fontFamily: _family),
  );
  static const clockCounterClockwise = PhosphorIconData(
    IconData(0xe1a0, fontFamily: _family),
    secondary: IconData(0xe1a1, fontFamily: _family),
  );
  static const cookingPot = PhosphorIconData(
    IconData(0xe764, fontFamily: _family),
    secondary: IconData(0xe765, fontFamily: _family),
  );
  static const couch = PhosphorIconData(
    IconData(0xe7f6, fontFamily: _family),
    secondary: IconData(0xe7f7, fontFamily: _family),
  );
  static const desktop = PhosphorIconData(
    IconData(0xe560, fontFamily: _family),
    secondary: IconData(0xe561, fontFamily: _family),
  );
  static const door = PhosphorIconData(
    IconData(0xe61c, fontFamily: _family),
    secondary: IconData(0xe61d, fontFamily: _family),
  );
  static const drop = PhosphorIconData(
    IconData(0xe210, fontFamily: _family),
    secondary: IconData(0xe211, fontFamily: _family),
  );
  static const fan = PhosphorIconData(
    IconData(0xe9f2, fontFamily: _family),
    secondary: IconData(0xe9f3, fontFamily: _family),
  );
  static const fileText = PhosphorIconData(
    IconData(0xe23a, fontFamily: _family),
    secondary: IconData(0xe23b, fontFamily: _family),
  );
  static const flame = PhosphorIconData(
    IconData(0xe624, fontFamily: _family),
    secondary: IconData(0xe625, fontFamily: _family),
  );
  static const folder = PhosphorIconData(
    IconData(0xe24a, fontFamily: _family),
    secondary: IconData(0xe24b, fontFamily: _family),
  );
  static const garage = PhosphorIconData(
    IconData(0xecd6, fontFamily: _family),
    secondary: IconData(0xecd7, fontFamily: _family),
  );
  static const gear = PhosphorIconData(
    IconData(0xe270, fontFamily: _family),
    secondary: IconData(0xe271, fontFamily: _family),
  );
  static const hammer = PhosphorIconData(
    IconData(0xe80e, fontFamily: _family),
    secondary: IconData(0xe80f, fontFamily: _family),
  );
  static const house = PhosphorIconData(
    IconData(0xe2c2, fontFamily: _family),
    secondary: IconData(0xe2c3, fontFamily: _family),
  );
  static const houseLine = PhosphorIconData(
    IconData(0xe2c4, fontFamily: _family),
    secondary: IconData(0xe2c5, fontFamily: _family),
  );
  static const key = PhosphorIconData(
    IconData(0xe2d6, fontFamily: _family),
    secondary: IconData(0xe2d7, fontFamily: _family),
  );
  static const lamp = PhosphorIconData(
    IconData(0xe638, fontFamily: _family),
    secondary: IconData(0xe639, fontFamily: _family),
  );
  static const lightning = PhosphorIconData(
    IconData(0xe2de, fontFamily: _family),
    secondary: IconData(0xe2df, fontFamily: _family),
  );
  static const lock = PhosphorIconData(
    IconData(0xe2fa, fontFamily: _family),
    secondary: IconData(0xe2fb, fontFamily: _family),
  );
  static const plug = PhosphorIconData(
    IconData(0xe946, fontFamily: _family),
    secondary: IconData(0xe947, fontFamily: _family),
  );
  static const receipt = PhosphorIconData(
    IconData(0xe3ec, fontFamily: _family),
    secondary: IconData(0xe3f1, fontFamily: _family),
  );
  static const securityCamera = PhosphorIconData(
    IconData(0xeca4, fontFamily: _family),
    secondary: IconData(0xeca5, fontFamily: _family),
  );
  static const shieldCheck = PhosphorIconData(
    IconData(0xe40c, fontFamily: _family),
    secondary: IconData(0xe40f, fontFamily: _family),
  );
  static const shieldWarning = PhosphorIconData(
    IconData(0xe412, fontFamily: _family),
    secondary: IconData(0xe414, fontFamily: _family),
  );
  static const stairs = PhosphorIconData(
    IconData(0xe8ec, fontFamily: _family),
    secondary: IconData(0xe8ed, fontFamily: _family),
  );
  static const tag = PhosphorIconData(
    IconData(0xe478, fontFamily: _family),
    secondary: IconData(0xe479, fontFamily: _family),
  );
  static const thermometer = PhosphorIconData(
    IconData(0xe5c6, fontFamily: _family),
    secondary: IconData(0xe5c7, fontFamily: _family),
  );
  static const toolbox = PhosphorIconData(
    IconData(0xeca0, fontFamily: _family),
    secondary: IconData(0xeca1, fontFamily: _family),
  );
  static const tree = PhosphorIconData(
    IconData(0xe6da, fontFamily: _family),
    secondary: IconData(0xe6db, fontFamily: _family),
  );
  static const wall = PhosphorIconData(
    IconData(0xe688, fontFamily: _family),
    secondary: IconData(0xe689, fontFamily: _family),
  );
  static const warehouse = PhosphorIconData(
    IconData(0xecd4, fontFamily: _family),
    secondary: IconData(0xecd5, fontFamily: _family),
  );
  static const warningCircle = PhosphorIconData(
    IconData(0xe4e2, fontFamily: _family),
    secondary: IconData(0xe4e3, fontFamily: _family),
  );
  static const washingMachine = PhosphorIconData(
    IconData(0xede8, fontFamily: _family),
    secondary: IconData(0xede9, fontFamily: _family),
  );
  static const wrench = PhosphorIconData(
    IconData(0xe5d4, fontFamily: _family),
    secondary: IconData(0xe5d5, fontFamily: _family),
  );
}
