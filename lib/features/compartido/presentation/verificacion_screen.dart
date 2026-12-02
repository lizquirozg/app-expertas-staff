import 'dart:async';

import 'package:flutter/material.dart';

import '../../../app/staff/staff_controller.dart';
import '../../../kaizen/kaizen.dart';
import 'widgets.dart';

/// Pantalla "Verificación" con el código del SMS.
///
/// La comparten Primer acceso, Olvidé mi contraseña y Cambio de dispositivo
/// ("Igual que la verificación de Primer acceso", según el Master).
/// En el prototipo el código correcto siempre es el del archivo de datos.
class VerificacionScreen extends StatefulWidget {
  const VerificacionScreen({
    super.key,
    required this.segundosReenvio,
    required this.onVerificado,
    required this.onRegresar,
    this.onCerrar,
    this.pasoActual,
    this.avisoCodigoEnviado = false,
  });

  /// Duración del contador para reenviar (por definir en el Master).
  final int segundosReenvio;
  final VoidCallback onVerificado;
  final VoidCallback onRegresar;
  final VoidCallback? onCerrar;

  /// Paso de Steps (Primer acceso). Null = sin Steps.
  final int? pasoActual;

  /// Muestra al llegar el aviso "Código enviado" (Olvidé mi contraseña).
  final bool avisoCodigoEnviado;

  @override
  State<VerificacionScreen> createState() => _VerificacionScreenState();
}

class _VerificacionScreenState extends State<VerificacionScreen> {
  final _codigo = TextEditingController();
  Timer? _timer;
  late int _segundos;
  bool _error = false;

  StaffController get _staff => StaffController.to;

  @override
  void initState() {
    super.initState();
    _iniciarContador();
  }

  void _iniciarContador() {
    _timer?.cancel();
    _segundos = widget.segundosReenvio;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() {
        _segundos--;
        if (_segundos <= 0) t.cancel();
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _codigo.dispose();
    super.dispose();
  }

  void _confirmar() {
    if (_staff.codigoCorrecto(_codigo.text)) {
      widget.onVerificado();
    } else {
      setState(() => _error = true);
    }
  }

  void _reenviar() {
    setState(() {
      _error = false;
      _codigo.clear();
      _iniciarContador();
    });
  }

  @override
  Widget build(BuildContext context) {
    // "Confirmar" se activa con los 6 dígitos y se desactiva tras un error
    // hasta que la Experta cambie el código.
    final puedeConfirmar = !_error && _codigo.text.length == 6;
    final celular = StaffController.formatearCelular(
      _staff.celularCapturado.isEmpty
          ? _staff.experta.celular
          : _staff.celularCapturado,
    );

    return AppSheets(
      onBack: widget.onRegresar,
      onClose: widget.onCerrar,
      slotGap: AppSpacing.space24,
      actions: [
        AppButton.primary(
          'Confirmar',
          onPressed: puedeConfirmar ? _confirmar : null,
        ),
      ],
      children: [
        if (widget.pasoActual != null) AppSteps(current: widget.pasoActual!),
        if (widget.avisoCodigoEnviado)
          const AppToastAlert(
            type: AppToastAlertType.success,
            title: 'Código enviado',
            message: 'El código se ha enviado correctamente.',
          ),
        const TituloPantalla('Verificación'),
        Column(
          children: [
            const TextoPantalla('Ingresa el código que se envió al celular'),
            TextoPantalla(
              celular,
              style: AppTypography.subtitleRegular
                  .copyWith(color: AppColors.textPrimary),
            ),
            const SizedBox(height: AppSpacing.space8),
            TextoPantalla(
              'Puede tardar hasta 1 minuto en llegar.',
              style: AppTypography.bodyMediumRegular
                  .copyWith(color: AppColors.textSecondary),
            ),
          ],
        ),
        Column(
          children: [
            Text(
              'Código',
              style: AppTypography.bodyLargeBold
                  .copyWith(color: AppColors.textPrimary),
            ),
            const SizedBox(height: AppSpacing.space8),
            AppCodeInput(
              controller: _codigo,
              errorText: _error
                  ? 'El código no coincide. Inténtalo nuevamente o reenvía '
                      'uno nuevo.'
                  : null,
              onChanged: (_) => setState(() => _error = false),
            ),
          ],
        ),
        Column(
          children: [
            if (_segundos > 0)
              Text(
                'Reenviar código en $_segundos segundos',
                textAlign: TextAlign.center,
                style: AppTypography.bodyMediumRegular
                    .copyWith(color: AppColors.textSecondary),
              ),
            AppLink(
              label: 'Reenviar código',
              onTap: _segundos > 0 ? null : _reenviar,
            ),
          ],
        ),
      ],
    );
  }
}
