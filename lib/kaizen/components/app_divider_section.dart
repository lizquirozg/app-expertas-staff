import 'package:flutter/material.dart';

import '../constants/app_border.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../constants/app_typography.dart';

/// Divider section de Kaizen: línea con un título al centro.
/// Se usa sobre el fondo de marca de la bienvenida (texto y línea blancos,
/// opacidad 34 %, como en Figma).
class AppDividerSection extends StatelessWidget {
  const AppDividerSection({super.key, required this.title});

  final String title;

  static const double _opacity = 0.34;

  @override
  Widget build(BuildContext context) {
    const line = Expanded(
      child: Divider(
        color: AppColors.white,
        thickness: AppBorder.borderDefault,
        height: AppBorder.borderDefault,
      ),
    );
    return Opacity(
      opacity: _opacity,
      child: Row(
        children: [
          line,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.space4),
            child: Text(
              title,
              style: AppTypography.bodyMediumRegular
                  .copyWith(color: AppColors.white),
            ),
          ),
          line,
        ],
      ),
    );
  }
}
