import 'package:flutter/material.dart';

import '../../../app/staff/staff_controller.dart';
import '../../../kaizen/kaizen.dart';
import '../../compartido/presentation/widgets.dart';

/// Pantalla de App Expertas Staff (no existe en la app real): marca dónde
/// termina el Master 01. El inicio de la app se arma en otro Master.
class FinDelFlujoScreen extends StatelessWidget {
  const FinDelFlujoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final staff = StaffController.to;
    return AppSheets(
      centerContent: true,
      slotGap: AppSpacing.space24,
      actions: [
        AppButton.primary('Volver a empezar', onPressed: staff.reiniciar),
      ],
      children: [
        const IconoExito(),
        const TituloPantalla('La Experta ya entró a su app'),
        TextoPantalla(
          'Aquí termina el Master 01 · Onboarding y accesos. Las pantallas '
          'del inicio se agregan cuando se construya su Master.',
          style: AppTypography.bodyLargeRegular
              .copyWith(color: AppColors.textSecondary),
        ),
        const AppToastAlert(
          type: AppToastAlertType.info,
          icon: AppPhosphorIcons.info,
          title: 'Pantalla de App Expertas Staff',
          message: 'Esta pantalla no existe en la app de las Expertas. '
              'Elige otro escenario en el panel o vuelve a empezar.',
        ),
      ],
    );
  }
}
