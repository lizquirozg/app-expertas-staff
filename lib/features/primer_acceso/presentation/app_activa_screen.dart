import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../kaizen/kaizen.dart';
import '../../compartido/presentation/widgets.dart';

/// A · Paso 8 · App activa. "Continuar" entra con la sesión iniciada:
/// no vuelve a pedir celular ni contraseña, muestra el saludo y pasa al
/// inicio.
class AppActivaScreen extends StatelessWidget {
  const AppActivaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppSheets(
      centerContent: true,
      slotGap: AppSpacing.space24,
      actions: [
        AppButton.primary(
          'Continuar',
          onPressed: () => Get.offAllNamed(AppRoutes.hola),
        ),
      ],
      children: const [
        IconoExito(),
        TituloPantalla('¡Tu app ya está activa!'),
        TextoPantalla(
          'Ya puedes entrar y firmar tu contrato digital para iniciar tu '
          'negocio.',
        ),
      ],
    );
  }
}
