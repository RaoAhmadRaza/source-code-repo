import 'package:flutter/widgets.dart';

/// Design tokens for Cotter: navy ink and one cobalt accent on drafting
/// paper. Metrics are lifted 1:1 from `SPEC Screens.dc.html`; the colours are
/// Cotter's own.
///
/// The number on an ink step is its rank in the design file, not its alpha.
/// The faint steps are set darker than their names so that every one of them
/// keeps 4.5:1 on [bg] at the 9.5pt the mono labels use.
///
/// Surfaces are translucent white, edges and rules are translucent ink.
abstract final class SpecColors {
  static const bg = Color(0xFFEEF2F8);
  static const ink = Color(0xFF0C1A3A);
  static const ink90 = Color(0xE60C1A3A);
  static const ink85 = Color(0xD90C1A3A);
  static const ink75 = Color(0xBF0C1A3A);
  static const ink72 = Color(0xB80C1A3A);
  static const ink80 = Color(0xCC0C1A3A);
  static const ink78 = Color(0xC70C1A3A);
  static const ink70 = Color(0xB50C1A3A);
  static const ink68 = Color(0xB20C1A3A);
  static const ink62 = Color(0xB00C1A3A);
  static const ink60 = Color(0xAD0C1A3A);
  static const ink55 = Color(0xA80C1A3A);
  static const ink50 = Color(0xA60C1A3A);
  static const ink45 = Color(0xA30C1A3A);

  /// Base tint of the ghost specs. The pulse animation multiplies this.
  static const ghost = Color(0x8C0C1A3A);

  static const accent = Color(0xFF1D3BFF);

  /// Behind selected text.
  static const selection = Color(0x401D3BFF);

  /// Text and icons drawn on top of [accent].
  static const onAccent = Color(0xFFFFFFFF);

  /// Text and icons drawn over a photograph, on its navy scrim.
  static const onPhoto = Color(0xFFF7F9FF);
  static const onPhoto85 = Color(0xD9F7F9FF);

  /// `box-shadow: 0 0 18px rgba(29,59,255,0.5)` on the cobalt rule.
  static const accentGlow = Color(0x801D3BFF);

  /// Stops of the radial glow behind the wordmark. The mid stop sits above a
  /// straight linear falloff, which keeps the spread soft rather than ringed.
  static const glowInner = Color(0x2E1D3BFF);
  static const glowMid = Color(0x171D3BFF);
  static const glowOuter = Color(0x001D3BFF);

  /// Unfilled part of the progress hairline.
  static const track = Color(0x240C1A3A);

  /// Inner stop of the welcome screen's glow, which is denser and smaller than
  /// the splash's.
  static const welcomeGlowInner = Color(0x291D3BFF);

  /// Frosted surfaces: the header pill and the floating spec chips.
  static const pillFill = Color(0xA6FFFFFF);
  static const pillBorder = Color(0x290C1A3A);
  static const glassFill = Color(0xB3FFFFFF);
  static const glassBorder = Color(0x2E0C1A3A);
  static const glassFaintFill = Color(0x8CFFFFFF);
  static const glassFaintBorder = Color(0x240C1A3A);

  static const chipShadow = Color(0x210C1A3A);
  static const accentChipShadow = Color(0x471D3BFF);
  static const buttonShadow = Color(0x3D1D3BFF);

  /// Band that sweeps across the primary button.
  static const shinePeak = Color(0x8CFFFFFF);
  static const shinePeakSoft = Color(0x80FFFFFF);
  static const shineEdge = Color(0x00FFFFFF);

  /// Step cards. The cobalt one is a tinted variant of the same shell.
  static const cardFill = Color(0xCCFFFFFF);
  static const cardBorder = Color(0x240C1A3A);
  static const cardShadow = Color(0x210C1A3A);
  static const accentCardFill = Color(0x171D3BFF);
  static const accentCardBorder = Color(0x8C1D3BFF);
  static const accentCardShadow = Color(0x291D3BFF);

  /// The 64pt square that leads each step card.
  static const leadingFill = Color(0x99FFFFFF);
  static const leadingBorder = Color(0x290C1A3A);
  static const accentLeadingFill = Color(0x241D3BFF);
  static const accentLeadingBorder = Color(0x661D3BFF);

  /// The capture frame: a flat tile with cobalt brackets and pulsing rings.
  static const tile = Color(0xFFDCE4F2);
  static const frameBorder = Color(0x290C1A3A);
  static const bracket = Color(0xE61D3BFF);
  static const ring = Color(0xB31D3BFF);

  /// Unselected suggestion chips.
  static const suggestionFill = Color(0x99FFFFFF);
  static const suggestionBorder = Color(0x290C1A3A);

  /// Page dots that are not the current page.
  static const dotIdle = Color(0x470C1A3A);

  static const nextButtonShadow = Color(0x381D3BFF);
}

abstract final class SpecFonts {
  static const display = 'GeneralSans';
  static const mono = 'GeistMono';
}

/// Letter spacing is absolute points in Flutter, so the CSS `em` values are
/// pre-multiplied by their font size here.
abstract final class SpecText {
  /// 92pt / 700 / -0.05em.
  static const wordmark = TextStyle(
    fontFamily: SpecFonts.display,
    fontWeight: FontWeight.w700,
    fontSize: 92,
    height: 0.9,
    letterSpacing: -4.6,
    color: SpecColors.ink,
  );

  static const trademark = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 12,
    color: SpecColors.ink72,
  );

  /// 11pt / 0.28em.
  static const tagline = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 11,
    height: 1.9,
    letterSpacing: 3.08,
    color: SpecColors.ink72,
  );

  /// 9.5pt / 0.24em.
  static const caption = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 9.5,
    letterSpacing: 2.28,
    color: SpecColors.ink62,
  );

  /// 86pt / 700 / -0.05em, the welcome screen's wordmark.
  static const welcomeWordmark = TextStyle(
    fontFamily: SpecFonts.display,
    fontWeight: FontWeight.w700,
    fontSize: 86,
    height: 0.84,
    letterSpacing: -4.3,
    color: SpecColors.ink,
  );

  static const welcomeTrademark = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 13,
    color: SpecColors.ink75,
  );

  /// 26pt / 500 / -0.03em.
  static const headline = TextStyle(
    fontFamily: SpecFonts.display,
    fontWeight: FontWeight.w500,
    fontSize: 26,
    height: 1.2,
    letterSpacing: -0.78,
    color: SpecColors.ink,
  );

  /// 11pt / 0.24em.
  static const privacy = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 11,
    height: 1.9,
    letterSpacing: 2.64,
    color: SpecColors.ink70,
  );

  /// 13pt / 0.14em.
  static const chip = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 13,
    letterSpacing: 1.82,
    color: SpecColors.ink90,
  );

  /// 12pt / 0.14em.
  static const chipFaint = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 12,
    letterSpacing: 1.68,
    color: SpecColors.ink75,
  );

  static const chipAccent = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 13,
    letterSpacing: 1.82,
    color: SpecColors.onAccent,
  );

  /// 11pt / 0.30em.
  static const pill = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 11,
    letterSpacing: 3.30,
    color: SpecColors.ink85,
  );

  /// 40pt / 700 / -0.05em, the how-it-works headline.
  static const howHeadline = TextStyle(
    fontFamily: SpecFonts.display,
    fontWeight: FontWeight.w700,
    fontSize: 40,
    height: 0.92,
    letterSpacing: -2.00,
    color: SpecColors.ink,
  );

  /// 46pt / 700 / -0.05em, the first-object headline.
  static const firstObjectHeadline = TextStyle(
    fontFamily: SpecFonts.display,
    fontWeight: FontWeight.w700,
    fontSize: 46,
    height: 0.92,
    letterSpacing: -2.30,
    color: SpecColors.ink,
  );

  static const bodyCopy = TextStyle(
    fontFamily: SpecFonts.display,
    fontWeight: FontWeight.w400,
    fontSize: 15,
    height: 1.5,
    color: SpecColors.ink70,
  );

  /// 10.5pt / 0.18em.
  static const suggestion = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 10.5,
    letterSpacing: 1.89,
    color: SpecColors.ink75,
  );

  static const suggestionSelected = TextStyle(
    fontFamily: SpecFonts.mono,
    fontWeight: FontWeight.w500,
    fontSize: 10.5,
    letterSpacing: 1.89,
    color: SpecColors.onAccent,
  );

  /// 9.5pt / 0.18em.
  static const frameCaption = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 9.5,
    letterSpacing: 1.71,
    color: SpecColors.ink62,
  );

  /// 9.5pt / 0.22em. Scaled with the headline so the pairing holds.
  static const kicker = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 9.5,
    letterSpacing: 2.09,
    color: SpecColors.ink70,
  );

  /// 9.5pt / 0.24em.
  static const stepLabel = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 9.5,
    letterSpacing: 2.28,
    color: SpecColors.accent,
  );

  /// 19pt / 600 / -0.02em.
  static const cardTitle = TextStyle(
    fontFamily: SpecFonts.display,
    fontWeight: FontWeight.w600,
    fontSize: 19,
    letterSpacing: -0.38,
    color: SpecColors.ink,
  );

  static const cardBody = TextStyle(
    fontFamily: SpecFonts.display,
    fontWeight: FontWeight.w400,
    fontSize: 13,
    color: SpecColors.ink70,
  );

  /// The cobalt card's body sits a touch brighter than the glass cards'.
  static const cardBodyBright = TextStyle(
    fontFamily: SpecFonts.display,
    fontWeight: FontWeight.w400,
    fontSize: 13,
    color: SpecColors.ink72,
  );

  /// 17pt / 700 / -0.02em, the `B22` standing in for an icon.
  static const accentLeading = TextStyle(
    fontFamily: SpecFonts.display,
    fontWeight: FontWeight.w700,
    fontSize: 17,
    letterSpacing: -0.34,
    color: SpecColors.accent,
  );

  /// 15pt / 600 / 0.06em.
  static const nextButton = TextStyle(
    fontFamily: SpecFonts.display,
    fontWeight: FontWeight.w600,
    fontSize: 15,
    letterSpacing: 0.90,
    color: SpecColors.onAccent,
  );

  /// 10.5pt / 0.24em.
  static const skip = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 10.5,
    letterSpacing: 2.52,
    color: SpecColors.ink70,
  );

  /// 16pt / 600 / 0.06em.
  static const button = TextStyle(
    fontFamily: SpecFonts.display,
    fontWeight: FontWeight.w600,
    fontSize: 16,
    letterSpacing: 0.96,
    color: SpecColors.onAccent,
  );

  /// 11pt / 0.18em.
  static const ghostSpec = TextStyle(
    fontFamily: SpecFonts.mono,
    fontSize: 11,
    letterSpacing: 1.98,
    color: SpecColors.ghost,
  );
}
