import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../kaizen/kaizen.dart';
import '../../compartido/presentation/widgets.dart';

/// E · Paso 6 · Contraseña actualizada. "Entrar a la aplicación" inicia
/// sesión y muestra el saludo.
class ContrasenaActualizadaScreen extends StatelessWidget {
  const ContrasenaActualizadaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppSheets(
      centerContent: true,
      slotGap: AppSpacing.space24,
      actions: [
        AppButton.primary(
          'Entrar a la aplicación',
          onPressed: () => Get.offAllNamed(AppRoutes.hola),
        ),
      ],
      children: const [
        IconoExito(),
        TituloPantalla('Contraseña actualizada correctamente'),
        TextoPantalla('Ahora puedes iniciar sesión con tu nueva contraseña.'),
      ],
    );
  }
}
