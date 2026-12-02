import 'package:flutter/painting.dart';

/// Tipografía de Kaizen 4.0 (familia Roboto, incluida en assets/fonts).
class AppTypography {
  AppTypography._();

  static const String familyDefault = 'Roboto';

  // Size
  static const double size12 = 12;
  static const double size14 = 14;
  static const double size16 = 16;
  static const double size18 = 18;
  static const double size24 = 24;
  static const double size28 = 28;

  // Line height
  static const double line16 = 16;
  static const double line20 = 20;
  static const double line24 = 24;
  static const double line34 = 34;

  // Weight
  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight bold = FontWeight.w700;

  static TextStyle _style(double size, double line, FontWeight weight) =>
      TextStyle(
        fontFamily: familyDefault,
        fontSize: size,
        height: line / size,
        fontWeight: weight,
        letterSpacing: 0,
      );

  /// Title/Large/Light · 28/34
  static final TextStyle titleLargeLight = _style(size28, line34, light);

  /// Title/Medium/Bold · 24/24
  static final TextStyle titleMediumBold = _style(size24, line24, bold);

  /// Subtitle/Regular · 18/24
  static final TextStyle subtitleRegular = _style(size18, line24, regular);

  /// Subtitle/Bold · 18/24 (texto del Button Large)
  static final TextStyle subtitleBold = _style(size18, line24, bold);

  /// Subtitle/Light · 18/24
  static final TextStyle subtitleLight = _style(size18, line24, light);

  /// Body/Large/Regular · 16/24
  static final TextStyle bodyLargeRegular = _style(size16, line24, regular);

  /// Body/Large/Light · 16/24
  static final TextStyle bodyLargeLight = _style(size16, line24, light);

  /// Body/Large/Bold · 16/24
  static final TextStyle bodyLargeBold = _style(size16, line24, bold);

  /// Body/Medium/Regular · 14/20
  static final TextStyle bodyMediumRegular = _style(size14, line20, regular);

  /// Body/Medium/Bold · 14/20
  static final TextStyle bodyMediumBold = _style(size14, line20, bold);

  /// Body/Medium/Light · 14/20
  static final TextStyle bodyMediumLight = _style(size14, line20, light);

  /// Caption/Regular · 12/16
  static final TextStyle captionRegular = _style(size12, line16, regular);

  /// Caption/Bold · 12/16
  static final TextStyle captionBold = _style(size12, line16, bold);
}
