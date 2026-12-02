import 'package:flutter/painting.dart';

import '../../constants/app_colors.dart';

/// Tipos del componente Button de Kaizen que usa el Master 01.
/// Disabled se maneja como estado (igual que front), no como tipo.
enum AppButtonType { primary, primaryLight, secondary }

class AppButtonStyle {
  AppButtonStyle._();

  static Color fill(AppButtonType type, {required bool enabled}) {
    if (!enabled) return AppColors.btnDisabledFill;
    switch (type) {
      case AppButtonType.primary:
        return AppColors.btnPrimaryFill;
      case AppButtonType.primaryLight:
        return AppColors.btnPrimaryLightFill;
      case AppButtonType.secondary:
        return AppColors.btnSecondaryFill;
    }
  }

  static Color content(AppButtonType type, {required bool enabled}) {
    if (!enabled) return AppColors.btnDisabledText;
    switch (type) {
      case AppButtonType.primary:
        return AppColors.btnPrimaryText;
      case AppButtonType.primaryLight:
        return AppColors.btnPrimaryLightText;
      case AppButtonType.secondary:
        return AppColors.btnSecondaryText;
    }
  }
}
