import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/staff/staff_controller.dart';
import '../../../kaizen/kaizen.dart';
import '../../compartido/presentation/formatters.dart';
import '../../compartido/presentation/widgets.dart';

/// A · Paso 3 · Celular.
///
/// - 10 dígitos y formato (primer dígito del 2 al 9): al salir del campo.
/// - Registrado en Salevale: por definir en el Master; aquí se revisa al
///   tocar "Continuar".
class PrimerAccesoCelularScreen extends StatefulWidget {
  const PrimerAccesoCelularScreen({super.key});

  @override
  State<PrimerAccesoCelularScreen> createState() =>
      _PrimerAccesoCelularScreenState();
}

class _PrimerAccesoCelularScreenState extends State<PrimerAccesoCelularScreen> {
  final _celular = TextEditingController();
  String? _error;
  bool _valido = false;

  StaffController get _staff => StaffController.to;

  @override
  void dispose() {
    _celular.dispose();
    super.dispose();
  }

  /// Regresa el mensaje de error de formato, o null si está bien.
  String? _validarFormato() {
    final d = soloDigitos(_celular.text);
    if (d.length < 10) return 'El número debe tener 10 dígitos.';
    if (d.startsWith('0') || d.startsWith('1')) return 'Formato no válido';
    return null;
  }

  void _alSalir(bool enfocado) {
    if (enfocado || _celular.text.isEmpty) return;
    final error = _validarFormato();
    setState(() {
      _error = error;
      _valido = error == null;
    });
  }

  void _continuar() {
    final error = _validarFormato();
    if (error != null) {
      setState(() {
        _error = error;
        _valido = false;
      });
      return;
    }
    final digitos = soloDigitos(_celular.text);
    if (digitos != _staff.experta.celular) {
      setState(() {
        _error = 'Número no registrado en Salevale';
        _valido = false;
      });
      return;
    }
    _staff.celularCapturado = digitos;
    Get.toNamed(AppRoutes.primerAccesoVerificacion);
  }

  @override
  Widget build(BuildContext context) {
    return AppSheets(
      onBack: () => Get.back(),
      onClose: () => Get.offAllNamed(AppRoutes.bienvenida),
      actions: [AppButton.primary('Continuar', onPressed: _continuar)],
      children: [
        const AppSteps(current: 1),
        const TituloPantalla('¡Te damos la bienvenida a Salevale!'),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const TextoPantalla(
              'Ingresa tu número de celular. Recibirás un código de '
              'verificación.',
            ),
            const SizedBox(height: AppSpacing.space12),
            AppTextField(
              controller: _celular,
              hint: 'Ingresa el número de celular',
              rightIcon: AppPhosphorIcons.deviceMobile,
              keyboardType: TextInputType.phone,
              inputFormatters: [CelularInputFormatter()],
              success: _valido,
              errorText: _error,
              supportText: _celular.text.isEmpty
                  ? 'Número de celular de 10 dígitos'
                  : null,
              onFocusChange: _alSalir,
              onChanged: (_) => setState(() {
                _error = null;
                _valido = false;
              }),
            ),
          ],
        ),
        const AppToastAlert(
          type: AppToastAlertType.info,
          message: 'Usaremos este número solo para verificar tu identidad y '
              'proteger tu cuenta',
        ),
      ],
    );
  }
}
