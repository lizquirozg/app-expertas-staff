import 'package:flutter/painting.dart';

import '../../constants/app_colors.dart';

/// Estados del Text field de Kaizen.
enum AppTextFieldState { normal, focused, success, error, disabled }

class AppTextFieldStyle {
  AppTextFieldStyle._();

  static Color background(AppTextFieldState s) =>
      s == AppTextFieldState.disabled
          ? AppColors.txfDisabledBackground
          : AppColors.surfaceDefault;

  static Color border(AppTextFieldState s) {
    switch (s) {
      case AppTextFieldState.normal:
        return AppColors.txfDefaultBorder;
      case AppTextFieldState.focused:
        return AppColors.txfFocusedBorder;
      case AppTextFieldState.success:
        return AppColors.txfSuccessBorder;
      case AppTextFieldState.error:
        return AppColors.txfErrorBorder;
      case AppTextFieldState.disabled:
        return AppColors.txfDisabledBorder;
    }
  }

  static Color text(AppTextFieldState s) {
    switch (s) {
      case AppTextFieldState.normal:
        return AppColors.txfDefaultText;
      case AppTextFieldState.focused:
        return AppColors.txfFocusedText;
      case AppTextFieldState.success:
        return AppColors.txfSuccessText;
      case AppTextFieldState.error:
        return AppColors.txfErrorText;
      case AppTextFieldState.disabled:
        return AppColors.txfDisabledText;
    }
  }

  static Color support(AppTextFieldState s) {
    switch (s) {
      case AppTextFieldState.normal:
      case AppTextFieldState.disabled:
        return AppColors.txfDefaultSupport;
      case AppTextFieldState.focused:
        return AppColors.txfFocusedSupport;
      case AppTextFieldState.success:
        return AppColors.txfSuccessBorder;
      case AppTextFieldState.error:
        return AppColors.txfErrorBorder;
    }
  }
}
