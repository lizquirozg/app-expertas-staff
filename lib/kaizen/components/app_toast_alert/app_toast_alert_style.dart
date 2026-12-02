import 'package:flutter/widgets.dart';

import '../../constants/app_colors.dart';
import '../../icons/app_phosphor_icons.dart';

/// Tipos del Toast alert de Kaizen.
enum AppToastAlertType { info, success, warning, error }

class AppToastAlertStyle {
  AppToastAlertStyle._();

  static Color background(AppToastAlertType t) {
    switch (t) {
      case AppToastAlertType.info:
        return AppColors.info50;
      case AppToastAlertType.success:
        return AppColors.success50;
      case AppToastAlertType.warning:
        return AppColors.warningSecondary50;
      case AppToastAlertType.error:
        return AppColors.error50;
    }
  }

  static Color border(AppToastAlertType t) {
    switch (t) {
      case AppToastAlertType.info:
        return AppColors.info200;
      case AppToastAlertType.success:
        return AppColors.success200;
      case AppToastAlertType.warning:
        return AppColors.warningSecondary200;
      case AppToastAlertType.error:
        return AppColors.error200;
    }
  }

  static Color iconColor(AppToastAlertType t) {
    switch (t) {
      case AppToastAlertType.info:
        return AppColors.info600;
      case AppToastAlertType.success:
        return AppColors.success600;
      case AppToastAlertType.warning:
        return AppColors.warningIcon;
      case AppToastAlertType.error:
        return AppColors.error600;
    }
  }

  static IconData defaultIcon(AppToastAlertType t) {
    switch (t) {
      case AppToastAlertType.info:
        return AppPhosphorIcons.shieldCheck;
      case AppToastAlertType.success:
        return AppPhosphorIcons.checkCircle;
      case AppToastAlertType.warning:
        return AppPhosphorIcons.warning;
      case AppToastAlertType.error:
        return AppPhosphorIcons.warningCircle;
    }
  }
}
