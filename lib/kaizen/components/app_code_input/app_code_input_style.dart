import 'package:flutter/painting.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_spacing.dart';

class AppCodeInputStyle {
  AppCodeInputStyle._();

  static const int length = 6;
  static const double gap = AppSpacing.space4;
  static const Color digitBackground = AppColors.surfaceMuted;
  static const Color digitText = AppColors.textPrimary;

  /// Borde de las casillas en Focus y Filled (Border/border-color-focus).
  static const Color digitBorderFocus = AppColors.borderColorFocus;
  static const Color errorText = AppColors.textError;
}
