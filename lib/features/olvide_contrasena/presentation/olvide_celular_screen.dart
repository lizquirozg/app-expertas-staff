import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/staff/staff_controller.dart';
import '../../../kaizen/kaizen.dart';
import '../../compartido/presentation/formatters.dart';
import '../../compartido/presentation/widgets.dart';

/// E · Paso 2 · Celular ("Actualiza tu contraseña").
///
/// "Enviar código" se activa con los 10 dígitos. El mensaje de formato
/// incorrecto está por definir en el Master, así que aquí no se valida el
/// formato. Si el escenario tiene "Falla el envío", sale el aviso de error
/// y se queda en la pantalla.
class OlvideCelularScreen extends StatefulWidget {
  const OlvideCelularScreen({super.key});

  @override
  State<OlvideCelularScreen> createState() => _OlvideCelularScreenState();
}

class _OlvideCelularScreenState extends State<OlvideCelularScreen> {
  final _celular = TextEditingController();
  bool _errorEnvio = false;

  @override
  void dispose() {
    _celular.dispose();
    super.dispose();
  }

  void _enviar() {
    final staff = StaffController.to;
    if (staff.fallaEnvioCodigo) {
      setState(() => _errorEnvio = true);
      return;
    }
    staff.celularCapturado = soloDigitos(_celular.text);
    Get.toNamed(AppRoutes.olvideVerificacion);
  }

  @override
  Widget build(BuildContext context) {
    final completo = soloDigitos(_celular.text).length == 10;
    return AppSheets(
      onBack: () => Get.back(),
      onClose: () => Get.offAllNamed(AppRoutes.login),
      slotGap: AppSpacing.space24,
      actions: [
        AppButton.primary(
          'Enviar código',
          onPressed: completo ? _enviar : null,
        ),
      ],
      children: [
        if (_errorEnvio)
          const AppToastAlert(
            type: AppToastAlertType.error,
            message:
                'Error en el envío del código de seguridad, intenta de nuevo.',
          ),
        const TituloPantalla('Actualiza tu contraseña'),
        const TextoPantalla(
          'Ingresa tu número de celular. Recibirás un código de verificación.',
        ),
        AppTextField(
          controller: _celular,
          hint: 'Número de celular',
          keyboardType: TextInputType.phone,
          inputFormatters: [CelularInputFormatter()],
          supportText: 'Número de celular de 10 dígitos',
          success: completo,
          onChanged: (_) => setState(() => _errorEnvio = false),
        ),
        const AppToastAlert(
          type: AppToastAlertType.info,
          icon: AppPhosphorIcons.lock,
          message: 'Usaremos este número solo para verificar tu identidad y '
              'proteger tu cuenta.',
        ),
      ],
    );
  }
}
