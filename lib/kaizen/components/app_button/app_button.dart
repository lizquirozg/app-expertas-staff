import 'package:flutter/material.dart';

import '../../constants/app_icons.dart';
import '../../constants/app_layout.dart';
import '../../constants/app_radius.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_typography.dart';
import '../../icons/app_icon.dart';
import 'app_button_style.dart';

/// Button de Kaizen (tamaño Default: 48 de alto, ancho completo).
///
/// - Si [onPressed] es null, el botón se muestra en estado Disabled.
/// - Lleva ícono a la izquierda O a la derecha, nunca los dos (regla de
///   Figma). El ícono mide 16 (icon-16).
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.type = AppButtonType.primary,
    this.leftIcon,
    this.rightIcon,
  }) : assert(
          leftIcon == null || rightIcon == null,
          'Un botón lleva ícono a la izquierda o a la derecha, no los dos.',
        );

  const AppButton.primary(
    this.label, {
    super.key,
    required this.onPressed,
    this.leftIcon,
    this.rightIcon,
  })  : type = AppButtonType.primary,
        assert(leftIcon == null || rightIcon == null);

  const AppButton.primaryLight(
    this.label, {
    super.key,
    required this.onPressed,
    this.leftIcon,
    this.rightIcon,
  })  : type = AppButtonType.primaryLight,
        assert(leftIcon == null || rightIcon == null);

  const AppButton.success(
    this.label, {
    super.key,
    required this.onPressed,
    this.leftIcon,
    this.rightIcon,
  })  : type = AppButtonType.success,
        assert(leftIcon == null || rightIcon == null);

  const AppButton.ghost(
    this.label, {
    super.key,
    required this.onPressed,
    this.leftIcon,
    this.rightIcon,
  })  : type = AppButtonType.ghost,
        assert(leftIcon == null || rightIcon == null);

  final String label;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final AppIconSource? leftIcon;
  final AppIconSource? rightIcon;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    final textColor = AppButtonStyle.text(type, enabled: enabled);
    final iconColor = AppButtonStyle.icon(type, enabled: enabled);
    final fill = AppButtonStyle.fill(type, enabled: enabled);

    Widget icono(AppIconSource source) =>
        AppIcon(source, size: AppIcons.size2xs, color: iconColor);

    return Semantics(
      button: true,
      enabled: enabled,
      label: label,
      excludeSemantics: true,
      child: Material(
        type: fill == null ? MaterialType.transparency : MaterialType.canvas,
        color: fill,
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
                  if (leftIcon != null) ...[
                    icono(leftIcon!),
                    const SizedBox(width: AppSpacing.space12),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style:
                          AppTypography.bodyLargeBold.copyWith(color: textColor),
                    ),
                  ),
                  if (rightIcon != null) ...[
                    const SizedBox(width: AppSpacing.space12),
                    icono(rightIcon!),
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
