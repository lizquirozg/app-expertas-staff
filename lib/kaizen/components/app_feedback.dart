import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/app_spacing.dart';
import '../constants/app_typography.dart';
import '../icons/app_phosphor_icons.dart';

/// Estados del Feedback: regla pendiente (gris), cumplida o en error.
enum AppFeedbackStatus { pending, success, error }

/// Feedback de Kaizen: una regla con ícono, debajo de un campo.
///
/// En Figma el estado de error usa texto de 10 px sin variable; aquí se usa
/// 12 px (size-12), el mínimo legible acordado. Queda reportado.
class AppFeedback extends StatelessWidget {
  const AppFeedback({super.key, required this.text, required this.status});

  final String text;
  final AppFeedbackStatus status;

  @override
  Widget build(BuildContext context) {
    final Color color;
    final IconData icon;
    switch (status) {
      case AppFeedbackStatus.pending:
        color = AppColors.textSubtle;
        icon = AppPhosphorIcons.info;
        break;
      case AppFeedbackStatus.success:
        color = AppColors.success600;
        icon = AppPhosphorIcons.checkCircle;
        break;
      case AppFeedbackStatus.error:
        color = AppColors.error600;
        icon = AppPhosphorIcons.xCircle;
        break;
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.space16),
      child: Row(
        children: [
          Icon(icon, size: AppIcons.size3xs, color: color),
          const SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Text(
              text,
              style: AppTypography.captionBold.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }
}
