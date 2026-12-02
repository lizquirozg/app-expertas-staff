import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_typography.dart';
import '../app_button/app_button.dart';
import '../app_steps.dart';
import 'app_sheets.dart';

class AppSheetsExamples extends StatelessWidget {
  const AppSheetsExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return AppSheets(
      onBack: () => Navigator.of(context).maybePop(),
      onClose: () => Navigator.of(context).maybePop(),
      actions: [AppButton.primary('Continuar', onPressed: () {})],
      children: [
        const AppSteps(current: 1),
        Text(
          'Sheets · Modal',
          textAlign: TextAlign.center,
          style: AppTypography.titleMediumBold
              .copyWith(color: AppColors.textBrand),
        ),
        Text(
          'Plantilla de pantalla con Top bar, Slot y Actions.',
          textAlign: TextAlign.center,
          style: AppTypography.subtitleRegular
              .copyWith(color: AppColors.textPrimary),
        ),
      ],
    );
  }
}
