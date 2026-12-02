import 'package:flutter/material.dart';

import '../../constants/app_icons.dart';
import '../../constants/app_layout.dart';
import '../../constants/app_radius.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_typography.dart';
import 'app_button_style.dart';

/// Button de Kaizen (tamaño Default, 48 de alto, ancho completo).
///
/// Si [onPressed] es null, el botón se muestra en estado Disabled.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.type = AppButtonType.primary,
    this.rightIcon,
  });

  const AppButton.primary(
    this.label, {
    super.key,
    required this.onPressed,
    this.rightIcon,
  }) : type = AppButtonType.primary;

  const AppButton.primaryLight(
    this.label, {
    super.key,
    required this.onPressed,
    this.rightIcon,
  }) : type = AppButtonType.primaryLight;

  const AppButton.secondary(
    this.label, {
    super.key,
    required this.onPressed,
    this.rightIcon,
  }) : type = AppButtonType.secondary;

  final String label;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final IconData? rightIcon;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    final contentColor = AppButtonStyle.content(type, enabled: enabled);
    return Semantics(
      button: true,
      enabled: enabled,
      label: label,
      child: Material(
        color: AppButtonStyle.fill(type, enabled: enabled),
        borderRadius: BorderRadius.circular(AppRadius.full),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(AppRadius.full),
          child: SizedBox(
            height: AppLayout.controlHeight,
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.paddingDefault,
                vertical: AppSpacing.space12,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.bodyLargeBold
                          .copyWith(color: contentColor),
                    ),
                  ),
                  if (rightIcon != null) ...[
                    const SizedBox(width: AppSpacing.space12),
                    Icon(rightIcon, size: AppIcons.size2xs, color: contentColor),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
