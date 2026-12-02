import 'package:flutter/painting.dart';

/// Colores de Kaizen 4.0.
///
/// Valores tomados de las variables del archivo de Figma "Kaizen 4.0" que usan
/// las pantallas del Master 01. Los nombres siguen los de Figma, como en el
/// paquete de front.
class AppColors {
  AppColors._();

  // Brand / Primary
  static const Color primary200 = Color(0xFFE3EDFF);
  static const Color primary400 = Color(0xFF425EDB);
  static const Color primary600 = Color(0xFF003595);
  static const Color primary800 = Color(0xFF00205C);

  // Brand / Tertiary
  static const Color tertiary800 = Color(0xFF147EFF);

  // Neutrals / Light
  static const Color white = Color(0xFFFFFFFF);
  static const Color light200 = Color(0xFFF7F8FA);
  static const Color light400 = Color(0xFFF0F1F3);
  static const Color light800 = Color(0xFFD1D4D8);

  // Neutrals / Dark
  static const Color dark400 = Color(0xFF747F87);
  static const Color dark600 = Color(0xFF36424A);
  static const Color dark800 = Color(0xFF24282B);

  // Neutral
  static const Color neutral400 = Color(0xFFA7ACAF);

  // Status / Info
  static const Color info50 = Color(0xFFEFF6FF);
  static const Color info200 = Color(0xFFBFDBFE);
  static const Color info600 = Color(0xFF2563EB);

  // Status / Success
  static const Color success50 = Color(0xFFF0FDF4);
  static const Color success200 = Color(0xFFBBF7D0);
  static const Color success600 = Color(0xFF16A34A);

  // Status / Error
  static const Color error50 = Color(0xFFFEF2F2);
  static const Color error200 = Color(0xFFFECACA);
  static const Color error600 = Color(0xFFDC2626);

  // Status / Warning (secondary)
  static const Color warningSecondary50 = Color(0xFFFDF8E8);
  static const Color warningSecondary200 = Color(0xFFFFF09E);

  /// Status/Warning/warning-600. Lo usa Btn-Style/Critic (vía
  /// Feedback/feedback-warning).
  static const Color warning600 = Color(0xFFF7C71B);

  /// Color del ícono Warning del Toast alert. En Figma el ícono trae este
  /// valor sin variable ligada: pendiente de confirmar su token.
  static const Color warningIcon = warning600;

  // Semánticos (Text / Surface / Border)
  static const Color textPrimary = dark800;
  static const Color textSecondary = dark600;
  static const Color textSubtle = dark400;
  static const Color textBrand = primary600;
  static const Color textInverse = white;
  static const Color textDisabled = neutral400;
  static const Color textError = error600;
  static const Color textFocus = primary400;

  /// Icon/icon-disabled
  static const Color iconDisabled = neutral400;

  static const Color surfaceDefault = white;
  static const Color surfaceSubtle = light200;
  static const Color surfaceMuted = light400;

  static const Color borderColorDefault = Color(0xFFE5E7E8);
  static const Color borderColorFocus = primary400;

  // Botones (Btn-Style)
  static const Color btnPrimaryFill = primary600;
  static const Color btnPrimaryText = white;

  /// Btn-Style/Primary light. Las pantallas del Master usan info-50 de fondo;
  /// la variable del componente apunta a primary-200. Se usa lo que muestran
  /// las pantallas y queda reportado como diferencia.
  static const Color btnPrimaryLightFill = info50;
  static const Color btnPrimaryLightText = primary600;

  /// Btn-Style/Success
  static const Color btnSuccessFill = success600;
  static const Color btnSuccessText = white;

  /// Btn-Style/Ghost (antes componente Link): sin fondo.
  static const Color btnGhostText = tertiary800;
  static const Color btnGhostIcon = tertiary800;
  static const Color btnGhostTextDisabled = neutral400;

  /// Btn-Style/Border: solo contorno, sin fondo.
  static const Color btnBorderColor = primary600;
  static const Color btnBorderText = primary600;

  /// Btn-Style/Critic (ámbar): acciones delicadas que borran o cancelan.
  static const Color btnCriticFill = warning600;
  static const Color btnCriticText = textPrimary;

  static const Color btnDisabledFill = borderColorDefault;
  static const Color btnDisabledText = neutral400;

  // Text field (txf-States)
  static const Color txfDefaultBorder = dark400;
  static const Color txfDefaultText = dark800;
  static const Color txfDefaultSupport = dark600;
  static const Color txfFocusedBorder = borderColorFocus;
  static const Color txfFocusedText = dark600;
  static const Color txfFocusedSupport = textFocus;
  static const Color txfSuccessBorder = success600;
  static const Color txfSuccessText = dark600;
  static const Color txfErrorBorder = error600;
  static const Color txfErrorText = dark600;
  static const Color txfDisabledBackground = light200;
  static const Color txfDisabledBorder = borderColorDefault;
  static const Color txfDisabledText = dark400;
  static const Color txfIcon = dark400;

  /// Fondo de la marca (splash, bienvenida y saludo): degradado de
  /// primary-400 a primary-800.
  static const List<Color> brandGradient = [primary400, primary800];
}
