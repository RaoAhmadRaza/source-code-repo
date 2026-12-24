import 'package:flutter/widgets.dart';

import 'package:spec/theme/spec_tokens.dart';

/// Screen 06's own surfaces, lifted from `SPEC Screens.dc.html`.
abstract final class CollectionsColors {
  /// The `COTTER` pill, a shade brighter than the `EDIT` pill beside it.
  static const specPillFill = Color(0xA6FFFFFF);
  static const specPillBorder = Color(0x290C1A3A);
  static const editPillFill = Color(0x99FFFFFF);
  static const editPillBorder = Color(0x240C1A3A);

  /// `DONE`'s border, the same cobalt outline `EXPORT` wears.
  static const accentOutline = Color(0x661D3BFF);
  static const accentFill = Color(0x141D3BFF);

  /// `EXPORT`'s fill at the peak of its tap flash.
  static const accentFlash = Color(0x331D3BFF);

  /// Above the first zone row, and between the rows.
  static const ruleStrong = Color(0x290C1A3A);
  static const hairline = Color(0x140C1A3A);

  static const thumbBorder = Color(0x240C1A3A);

  /// `+ NEW ZONE`.
  static const chipFill = Color(0x8CFFFFFF);
  static const chipBorder = Color(0x240C1A3A);

  /// A zone row's background while pressed.
  static const rowPress = Color(0x0A0C1A3A);

  /// The ghost rows of the empty state.
  static const ghostName = Color(0x660C1A3A);
  static const ghostCount = Color(0x4D0C1A3A);

  /// The rename and new-zone fields' underline.
  static const fieldUnderline = Color(0x4D0C1A3A);

  /// The `×` circle beside each row in edit mode.
  static const removeBorder = Color(0x330C1A3A);

  /// The lifted row's shadow while it is dragged.
  static const liftShadow = Color(0x240C1A3A);
}

/// Letter spacing is absolute points, so the design's `em` values are
/// pre-multiplied by their font size.
abstract final class CollectionsText {
  /// 10.5pt / 0.24em.
  static const editPill = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 10.5,
    letterSpacing: 2.52,
    color: SpecColors.ink70,
  );

  /// 54pt / 700 / -0.05em.
  static const title = TextStyle(
    fontFamily: SpecFonts.display,
    fontWeight: FontWeight.w700,
    fontSize: 54,
    height: 0.9,
    letterSpacing: -2.70,
    color: SpecColors.ink,
  );

  /// 10pt / 0.22em, the totals column.
  static const totals = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 10,
    height: 1.9,
    letterSpacing: 2.20,
    color: SpecColors.ink62,
  );

  /// 26pt / 500 / -0.035em.
  static const zoneName = TextStyle(
    fontFamily: SpecFonts.display,
    fontWeight: FontWeight.w500,
    fontSize: 26,
    height: 1,
    letterSpacing: -0.91,
    color: SpecColors.ink,
  );

  /// 9.5pt / 0.16em.
  static const zoneSpecs = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 9.5,
    letterSpacing: 1.52,
    color: SpecColors.ink62,
  );

  /// 15pt mono.
  static const zoneCount = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 15,
    color: SpecColors.ink60,
  );

  /// 10pt / 0.20em.
  static const chip = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 10,
    letterSpacing: 2.00,
    color: SpecColors.ink62,
  );

  /// 42pt / 600 / -0.05em.
  static const emptyTitle = TextStyle(
    fontFamily: SpecFonts.display,
    fontWeight: FontWeight.w600,
    fontSize: 42,
    height: 0.92,
    letterSpacing: -2.10,
    color: SpecColors.ink,
  );

  static const emptyBody = TextStyle(
    fontFamily: SpecFonts.display,
    fontSize: 15,
    height: 1.5,
    color: SpecColors.ink70,
  );

  /// The inline delete confirmation, the size of the chips.
  static const confirm = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 10,
    letterSpacing: 2.00,
    color: SpecColors.accent,
  );

  static const remove = TextStyle(
    fontFamily: SpecFonts.display,
    fontSize: 14,
    height: 1,
    color: SpecColors.ink70,
  );
}
