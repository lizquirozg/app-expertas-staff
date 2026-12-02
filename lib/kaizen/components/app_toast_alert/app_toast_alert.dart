import 'package:flutter/material.dart';

import '../../constants/app_border.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_icons.dart';
import '../../constants/app_radius.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_typography.dart';
import 'app_toast_alert_style.dart';

/// Toast alert de Kaizen: aviso con ícono y título opcional.
class AppToastAlert extends StatelessWidget {
  const AppToastAlert({
    super.key,
    required this.type,
    required this.message,
    this.title,
    this.icon,
  });

  final AppToastAlertType type;
  final String message;
  final String? title;

  /// Si es null, se usa el ícono por defecto del tipo.
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final textStyle = AppTypography.bodyMediumRegular
        .copyWith(color: AppColors.textPrimary);
    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.space12),
        decoration: BoxDecoration(
          color: AppToastAlertStyle.background(type),
          borderRadius: BorderRadius.circular(AppRadius.radius12),
          border: Border.all(
            color: AppToastAlertStyle.border(type),
            width: AppBorder.borderDefault,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.space4),
              child: Icon(
                icon ?? AppToastAlertStyle.defaultIcon(type),
                size: AppIcons.sizeXs,
                color: AppToastAlertStyle.iconColor(type),
              ),
            ),
            const SizedBox(width: AppSpacing.space12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (title != null)
                    Text(
                      title!,
                      style: AppTypography.bodyMediumBold
                          .copyWith(color: AppColors.textPrimary),
                    ),
                  Text(message, style: textStyle),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
