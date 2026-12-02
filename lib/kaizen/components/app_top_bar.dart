import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/app_layout.dart';
import '../constants/app_spacing.dart';
import '../icons/app_phosphor_icons.dart';

/// Top bar del Sheets tipo Modal: regreso a la izquierda y cerrar a la
/// derecha, sin título. Si un callback es null, ese ícono no se muestra.
class AppTopBar extends StatelessWidget {
  const AppTopBar({super.key, this.onBack, this.onClose});

  final VoidCallback? onBack;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppLayout.topBarHeight,
      child: Padding(
        padding: const EdgeInsets.only(
          left: AppSpacing.paddingDefault,
          right: AppSpacing.paddingDefault,
          bottom: AppSpacing.space4,
        ),
        child: Align(
          alignment: Alignment.bottomCenter,
          child: SizedBox(
            height: AppLayout.controlHeight,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _TopBarIcon(
                  icon: AppPhosphorIcons.caretLeft,
                  label: 'Regresar',
                  onTap: onBack,
                  alignment: Alignment.centerLeft,
                ),
                _TopBarIcon(
                  icon: AppPhosphorIcons.x,
                  label: 'Cerrar',
                  onTap: onClose,
                  alignment: Alignment.centerRight,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TopBarIcon extends StatelessWidget {
  const _TopBarIcon({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.alignment,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    // Área táctil de 48 aunque el ícono mida 24.
    return SizedBox(
      width: AppLayout.controlHeight,
      height: AppLayout.controlHeight,
      child: onTap == null
          ? null
          : Semantics(
              button: true,
              label: label,
              child: InkWell(
                onTap: onTap,
                customBorder: const CircleBorder(),
                child: Align(
                  alignment: alignment,
                  child: Icon(
                    icon,
                    size: AppIcons.sizeXs,
                    color: AppColors.primary400,
                  ),
                ),
              ),
            ),
    );
  }
}
