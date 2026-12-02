import 'package:flutter/material.dart';

import '../../constants/app_border.dart';
import '../../constants/app_icons.dart';
import '../../constants/app_layout.dart';
import '../../constants/app_radius.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_typography.dart';
import '../../icons/app_phosphor_icons.dart';
import 'app_device_row_style.dart';

/// Renglón con los datos de un celular (modelo, detalle y etiqueta).
/// Corresponde a las tarjetas "Celular · …" del flujo Cambio de dispositivo.
class AppDeviceRow extends StatelessWidget {
  const AppDeviceRow({
    super.key,
    required this.model,
    required this.detail,
    this.chip,
    this.linked = true,
  });

  final String model;
  final String detail;
  final String? chip;

  /// false = celular desvinculado (ícono tachado y texto gris).
  final bool linked;

  @override
  Widget build(BuildContext context) {
    final titleColor = linked
        ? AppDeviceRowStyle.titleActive
        : AppDeviceRowStyle.titleInactive;
    return Container(
      height: AppLayout.deviceRowHeight,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.space16,
        vertical: AppSpacing.space12,
      ),
      decoration: BoxDecoration(
        color: AppDeviceRowStyle.background,
        borderRadius: BorderRadius.circular(AppRadius.radius8),
        border: Border.all(
          color: AppDeviceRowStyle.border,
          width: AppBorder.borderDefault,
        ),
      ),
      child: Row(
        children: [
          Icon(
            linked
                ? AppPhosphorIcons.deviceMobile
                : AppPhosphorIcons.deviceMobileSlash,
            size: AppIcons.sizeXs,
            color: linked
                ? AppDeviceRowStyle.iconActive
                : AppDeviceRowStyle.iconInactive,
          ),
          const SizedBox(width: AppSpacing.space8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  model,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodyMediumBold.copyWith(color: titleColor),
                ),
                Text(
                  detail,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.captionRegular.copyWith(color: titleColor),
                ),
              ],
            ),
          ),
          if (chip != null) ...[
            const SizedBox(width: AppSpacing.space8),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.space8,
                vertical: AppSpacing.space2,
              ),
              decoration: BoxDecoration(
                color: AppDeviceRowStyle.chipBackground,
                borderRadius: BorderRadius.circular(AppRadius.radius4),
              ),
              child: Text(
                chip!,
                style: AppTypography.captionBold
                    .copyWith(color: AppDeviceRowStyle.chipText),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
