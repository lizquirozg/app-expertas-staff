import 'package:flutter/painting.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_spacing.dart';

class AppCodeInputStyle {
  AppCodeInputStyle._();

  static const int length = 6;
  static const double gap = AppSpacing.space4;
  static const Color digitBackground = AppColors.surfaceMuted;
  static const Color digitText = AppColors.textPrimary;
  static const Color errorText = AppColors.textError;
}
