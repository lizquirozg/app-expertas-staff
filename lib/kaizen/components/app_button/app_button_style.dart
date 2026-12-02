import 'package:flutter/painting.dart';

import '../../constants/app_colors.dart';

/// Tipos del componente Button de Kaizen que usan las pantallas.
/// Disabled se maneja como estado (igual que front), no como tipo.
///
/// Ghost: botón sin fondo, texto de color tertiary. Antes era el componente
/// Link; en Figma hoy se llama Type=Ghost (podría pasar a llamarse Link).
enum AppButtonType { primary, primaryLight, success, ghost }

class AppButtonStyle {
  AppButtonStyle._();

  /// Fondo del botón. Ghost no tiene fondo, tampoco deshabilitado.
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
      case AppButtonType.ghost:
        return null;
    }
  }

  /// Color del texto.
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
      case AppButtonType.success:
        return AppColors.btnSuccessText;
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
}
