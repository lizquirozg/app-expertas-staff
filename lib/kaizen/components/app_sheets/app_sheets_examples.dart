import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_typography.dart';
import '../app_button/app_button.dart';
import '../app_steps.dart';
import 'app_sheets.dart';

/// Ejemplo del Frame tipo Sheet. El botón de abajo cambia el fondo entre
/// White y Gray.
class AppSheetsExamples extends StatefulWidget {
  const AppSheetsExamples({super.key});

  @override
  State<AppSheetsExamples> createState() => _AppSheetsExamplesState();
}

class _AppSheetsExamplesState extends State<AppSheetsExamples> {
  var _background = AppSheetsBackground.white;

  @override
  Widget build(BuildContext context) {
    final gray = _background == AppSheetsBackground.gray;
    return AppSheets(
      background: _background,
      onBack: () => Navigator.of(context).maybePop(),
      onClose: () => Navigator.of(context).maybePop(),
      actions: [
        AppButton.primary('Continuar', onPressed: () {}),
        AppButton.border(
          gray ? 'Ver fondo White' : 'Ver fondo Gray',
          onPressed: () => setState(() {
            _background =
                gray ? AppSheetsBackground.white : AppSheetsBackground.gray;
          }),
        ),
      ],
      children: [
        const AppSteps(current: 1),
        Text(
          'Frame · Sheet',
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
