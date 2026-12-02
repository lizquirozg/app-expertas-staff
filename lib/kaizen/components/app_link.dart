import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/app_layout.dart';
import '../constants/app_spacing.dart';
import '../constants/app_typography.dart';

/// Link de Kaizen: texto de acción con ícono opcional a la izquierda.
/// Si [onTap] es null, se muestra deshabilitado.
class AppLink extends StatelessWidget {
  const AppLink({super.key, required this.label, this.onTap, this.leftIcon});

  final String label;
  final VoidCallback? onTap;
  final IconData? leftIcon;

  @override
  Widget build(BuildContext context) {
    final color = onTap == null ? AppColors.textDisabled : AppColors.tertiary800;
    return Semantics(
      button: true,
      enabled: onTap != null,
      label: label,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          // Área táctil de 48 aunque el texto mida 20.
          constraints:
              const BoxConstraints(minHeight: AppLayout.controlHeight),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (leftIcon != null) ...[
                Icon(leftIcon, size: AppIcons.size2xs, color: color),
                const SizedBox(width: AppSpacing.space8),
              ],
              Flexible(
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: AppTypography.bodyMediumRegular.copyWith(color: color),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
