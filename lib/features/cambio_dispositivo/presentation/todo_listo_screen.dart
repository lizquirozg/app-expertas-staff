import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/staff/staff_controller.dart';
import '../../../kaizen/kaizen.dart';
import '../../compartido/presentation/widgets.dart';

/// F · Paso 5 · Todo listo: el celular nuevo queda vinculado y el anterior
/// desvinculado.
class TodoListoScreen extends StatelessWidget {
  const TodoListoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final experta = StaffController.to.experta;
    return AppSheets(
      centerContent: true,
      slotGap: AppSpacing.space24,
      actions: [
        AppButton.primary(
          'Entrar a la aplicación',
          onPressed: () => Get.offAllNamed(AppRoutes.hola),
        ),
      ],
      children: [
        const IconoExito(),
        const TituloPantalla('¡Todo listo!'),
        const TextoPantalla('Ya puedes usar la app en este celular.'),
        AppDeviceRow(
          model: experta.celularActual.modelo,
          detail: 'Desde aquí vas a entrar a tu app.',
          chip: 'Celular vinculado',
        ),
        AppDeviceRow(
          model: experta.celularRegistrado.modelo,
          detail: 'Este celular quedó desvinculado.',
          linked: false,
        ),
      ],
    );
  }
}
