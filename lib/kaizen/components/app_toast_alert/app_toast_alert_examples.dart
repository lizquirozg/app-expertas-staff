import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../icons/app_phosphor_icons.dart';
import '../examples_scaffold.dart';
import 'app_toast_alert.dart';
import 'app_toast_alert_style.dart';

class AppToastAlertExamples extends StatelessWidget {
  const AppToastAlertExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return const ExamplesScaffold(
      title: 'Toast alert',
      children: [
        AppToastAlert(
          type: AppToastAlertType.info,
          message: 'Usaremos este número solo para verificar tu identidad y '
              'proteger tu cuenta',
        ),
        SizedBox(height: AppSpacing.space16),
        AppToastAlert(
          type: AppToastAlertType.info,
          icon: AppPhosphorIcons.lock,
          message: 'Se piden estos datos para la seguridad de tu cuenta.',
        ),
        SizedBox(height: AppSpacing.space16),
        AppToastAlert(
          type: AppToastAlertType.success,
          title: 'Código enviado',
          message: 'El código se ha enviado correctamente.',
        ),
        SizedBox(height: AppSpacing.space16),
        AppToastAlert(
          type: AppToastAlertType.warning,
          title: 'El número o la contraseña no son correctos',
          message: 'Te quedan 2 intentos. Si se terminan, tendrás que esperar '
              '20 minutos.',
        ),
        SizedBox(height: AppSpacing.space16),
        AppToastAlert(
          type: AppToastAlertType.error,
          message: 'Los datos no coinciden.',
        ),
      ],
    );
  }
}
