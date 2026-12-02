import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/staff/staff_controller.dart';
import '../../../kaizen/kaizen.dart';
import '../../compartido/presentation/widgets.dart';

/// F · Paso 2 · Otro celular. Aparece al iniciar sesión en un celular
/// distinto al registrado. "Cancelar" regresa al login sin cambiar.
///
/// Por definir en el Master: el texto menciona "una foto de tu cara", pero
/// el flujo no tiene prueba de vida.
class OtroCelularScreen extends StatelessWidget {
  const OtroCelularScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final staff = StaffController.to;
    final nuevo = staff.experta.celularActual;
    return AppSheets(
      slotGap: AppSpacing.space24,
      actions: [
        AppButton.primary(
          'Usar este celular',
          onPressed: () {
            staff.celularCapturado = staff.experta.celular;
            Get.toNamed(AppRoutes.cambioVerificacion);
          },
        ),
        AppButton.primaryLight(
          'Cancelar',
          onPressed: () => Get.offAllNamed(AppRoutes.login),
        ),
      ],
      children: [
        const TituloPantalla('Estás entrando desde otro celular'),
        const TextoPantalla(
          'Por tu seguridad, solo puedes usar la app en un celular a la vez. '
          'Verificaremos que eres tú con un código y una foto de tu cara.',
        ),
        AppDeviceRow(
          model: nuevo.modelo,
          detail: '${nuevo.ultimoAcceso} · ${nuevo.ciudad}',
          chip: 'Este celular',
        ),
      ],
    );
  }
}
