import 'package:flutter/painting.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_icons.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_typography.dart';

/// Tipos del componente Button de Kaizen 4.0 (publicado el 2-dic-2026).
/// Disabled se maneja como estado (igual que front), no como tipo.
///
/// - Primary: acción principal; solo uno por pantalla.
/// - Primary light y Border: acciones secundarias.
/// - Success: confirmar algo positivo.
/// - Critic (ámbar): acciones delicadas que borran o cancelan algo.
/// - Ghost: sin fondo ni borde, texto de color tertiary. Antes era el
///   componente Link.
enum AppButtonType { primary, primaryLight, border, success, critic, ghost }

/// Tamaños del Button: Small (32), Default (48) y Large (56).
enum AppButtonSize { small, defaultSize, large }

class AppButtonStyle {
  AppButtonStyle._();

  /// Fondo del botón. Ghost no tiene fondo; Border solo cuando está
  /// deshabilitado (en Figma, Disabled es un tipo con fondo gris).
  static Color? fill(AppButtonType type, {required bool enabled}) {
    if (type == AppButtonType.ghost) return null;
    if (!enabled) return AppColors.btnDisabledFill;
    switch (type) {
      case AppButtonType.primary:
        return AppColors.btnPrimaryFill;
      case AppButtonType.primaryLight:
        return AppColors.btnPrimaryLightFill;
      case AppButtonType.success:
        return AppColors.btnSuccessFill;
      case AppButtonType.critic:
        return AppColors.btnCriticFill;
      case AppButtonType.border:
      case AppButtonType.ghost:
        return null;
    }
  }

  /// Contorno (solo Border). Deshabilitado no lleva contorno en Figma:
  /// se muestra con el fondo de Disabled.
  static Color? borderColor(AppButtonType type, {required bool enabled}) {
    if (type != AppButtonType.border || !enabled) return null;
    return AppColors.btnBorderColor;
  }

  /// Color del texto. El loader usa este mismo color.
  static Color text(AppButtonType type, {required bool enabled}) {
    if (!enabled) {
      return type == AppButtonType.ghost
          ? AppColors.btnGhostTextDisabled
          : AppColors.btnDisabledText;
    }
    switch (type) {
      case AppButtonType.primary:
        return AppColors.btnPrimaryText;
      case AppButtonType.primaryLight:
        return AppColors.btnPrimaryLightText;
      case AppButtonType.border:
        return AppColors.btnBorderText;
      case AppButtonType.success:
        return AppColors.btnSuccessText;
      case AppButtonType.critic:
        return AppColors.btnCriticText;
      case AppButtonType.ghost:
        return AppColors.btnGhostText;
    }
  }

  /// Color del ícono.
  static Color icon(AppButtonType type, {required bool enabled}) {
    if (type == AppButtonType.ghost) {
      return enabled ? AppColors.btnGhostIcon : AppColors.iconDisabled;
    }
    return text(type, enabled: enabled);
  }

  // Btn-Size: padding vertical, padding horizontal y gap por tamaño.
  static double paddingVertical(AppButtonSize size) => switch (size) {
        AppButtonSize.small => AppSpacing.space8,
        AppButtonSize.defaultSize => AppSpacing.space12,
        AppButtonSize.large => AppSpacing.space16,
      };

  static double paddingHorizontal(AppButtonSize size) => switch (size) {
        AppButtonSize.small => AppSpacing.space12,
        AppButtonSize.defaultSize => AppSpacing.space20,
        AppButtonSize.large => AppSpacing.space24,
      };

  static double gap(AppButtonSize size) => switch (size) {
        AppButtonSize.small => AppSpacing.space8,
        AppButtonSize.defaultSize => AppSpacing.space12,
        AppButtonSize.large => AppSpacing.space16,
      };

  /// Texto: Small = Caption/Regular, Default = Body/Large/Bold,
  /// Large = Subtitle/Bold.
  static TextStyle textStyle(AppButtonSize size) => switch (size) {
        AppButtonSize.small => AppTypography.captionRegular,
        AppButtonSize.defaultSize => AppTypography.bodyLargeBold,
        AppButtonSize.large => AppTypography.subtitleBold,
      };

  /// Ícono: 16 en Small y Default, 20 en Large.
  static double iconSize(AppButtonSize size) =>
      size == AppButtonSize.large ? AppIcons.size20 : AppIcons.size2xs;

  /// Loader (State=Loading): 16 en Small, 20 en Default, 24 en Large.
  static double loaderSize(AppButtonSize size) => switch (size) {
        AppButtonSize.small => AppIcons.size2xs,
        AppButtonSize.defaultSize => AppIcons.size20,
        AppButtonSize.large => AppIcons.sizeXs,
      };

  /// Grosor del aro del loader. En Figma es un arco de 270° con radio
  /// interior de 72 %: (1 − 0.72) / 2 del tamaño del loader.
  static double loaderStroke(AppButtonSize size) =>
      loaderSize(size) * 0.14;
}
