import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../app/staff/staff_controller.dart';
import '../../../kaizen/kaizen.dart';
import 'formatters.dart';
import 'widgets.dart';

/// En qué flujo se usa "Confirma que eres tú". Cambian textos, intentos y
/// a dónde lleva el bloqueo.
enum ModoIdentidad { primerAcceso, olvideContrasena, cambioDispositivo }

/// Pantalla "Confirma que eres tú": número de Experta y fecha de nacimiento.
class ConfirmaIdentidadScreen extends StatefulWidget {
  const ConfirmaIdentidadScreen({
    super.key,
    required this.modo,
    required this.onCorrecto,
    required this.onRegresar,
    required this.onBloqueo,
    this.onCerrar,
  });

  final ModoIdentidad modo;
  final VoidCallback onCorrecto;
  final VoidCallback onRegresar;
  final VoidCallback? onCerrar;

  /// Al fallar el 5.º intento (Primer acceso y Olvidé mi contraseña).
  final VoidCallback onBloqueo;

  @override
  State<ConfirmaIdentidadScreen> createState() =>
      _ConfirmaIdentidadScreenState();
}

class _ConfirmaIdentidadScreenState extends State<ConfirmaIdentidadScreen> {
  final _numero = TextEditingController();
  final _fecha = TextEditingController();
  String? _aviso;
  bool _camposEnError = false;

  StaffController get _staff => StaffController.to;
  bool get _esPrimerAcceso => widget.modo == ModoIdentidad.primerAcceso;

  @override
  void dispose() {
    _numero.dispose();
    _fecha.dispose();
    super.dispose();
  }

  void _limpiarError(String _) {
    if (_camposEnError || _aviso != null) {
      setState(() {
        _camposEnError = false;
        _aviso = null;
      });
    } else {
      setState(() {});
    }
  }

  Future<void> _elegirFecha() async {
    final hoy = DateTime.now();
    final elegida = await showDatePicker(
      context: context,
      initialDate: DateTime(hoy.year - 40),
      firstDate: DateTime(1920),
      lastDate: hoy,
      initialEntryMode: DatePickerEntryMode.calendarOnly,
    );
    if (elegida == null) return;
    String dos(int n) => n.toString().padLeft(2, '0');
    _fecha.text = '${dos(elegida.day)}/${dos(elegida.month)}/${elegida.year}';
    _limpiarError('');
  }

  void _continuar() {
    if (_staff.datosIdentidadCorrectos(_numero.text, _fecha.text)) {
      widget.onCorrecto();
      return;
    }

    // Cambio de dispositivo: intentos por definir en el Master; solo avisa.
    if (widget.modo == ModoIdentidad.cambioDispositivo) {
      setState(() {
        _camposEnError = true;
        _aviso = 'Los datos no coinciden.';
      });
      return;
    }

    final intentos = _esPrimerAcceso
        ? ++_staff.intentosActivacion
        : ++_staff.intentosOlvide;

    if (intentos >= StaffController.intentosPermitidos) {
      final hasta = DateTime.now().add(StaffController.duracionBloqueo);
      if (_esPrimerAcceso) {
        _staff.bloqueoActivacionHasta = hasta;
        _staff.intentosActivacion = 0;
      } else {
        _staff.bloqueoOlvideHasta = hasta;
        _staff.intentosOlvide = 0;
      }
      widget.onBloqueo();
      return;
    }

    setState(() {
      _camposEnError = true;
      if (intentos == StaffController.intentosPermitidos - 1) {
        _aviso = _esPrimerAcceso
            ? 'Te queda 1 intento, si vuelves a fallar tendrás que esperar '
                '20 minutos para intentar de nuevo'
            : 'Te queda 1 intento. Si vuelves a fallar, tendrás que esperar '
                '20 minutos para intentar de nuevo.';
      } else {
        _aviso = 'Los datos no coinciden.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final completos =
        _numero.text.isNotEmpty && _fecha.text.length == 10;
    // En Primer acceso el botón se ve activo desde el inicio; en los otros
    // flujos se activa cuando los dos datos están escritos.
    final puedeContinuar = _esPrimerAcceso || completos;

    final avisoError = _aviso == null
        ? null
        : AppToastAlert(type: AppToastAlertType.error, message: _aviso!);

    return AppSheets(
      onBack: widget.onRegresar,
      onClose: widget.onCerrar,
      slotGap: _esPrimerAcceso ? AppSpacing.space40 : AppSpacing.space24,
      // Primer acceso: el aviso flota arriba de la pantalla.
      topToast: _esPrimerAcceso ? avisoError : null,
      actions: [
        AppButton.primary(
          'Continuar',
          onPressed: puedeContinuar ? _continuar : null,
        ),
      ],
      children: [
        if (_esPrimerAcceso) const AppSteps(current: 3),
        if (!_esPrimerAcceso && avisoError != null) avisoError,
        const TituloPantalla('Confirma que eres tú'),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const TextoPantalla(
              'Escribe tu número de Experta y tu fecha de nacimiento.',
            ),
            const SizedBox(height: AppSpacing.space24),
            AppTextField(
              controller: _numero,
              hint: 'Número de Experta',
              keyboardType: TextInputType.number,
              showError: _camposEnError,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10),
              ],
              onChanged: _limpiarError,
            ),
            const SizedBox(height: AppSpacing.space16),
            AppTextField(
              controller: _fecha,
              hint: _esPrimerAcceso
                  ? 'Fecha de nacimiento'
                  : 'Fecha de nacimiento (DD/MM/AAAA)',
              keyboardType: TextInputType.number,
              showError: _camposEnError,
              rightIcon: AppPhosphorIcons.calendarBlank,
              rightIconLabel: 'Elegir fecha',
              onRightIconTap: _elegirFecha,
              inputFormatters: [FechaInputFormatter()],
              onChanged: _limpiarError,
            ),
            const SizedBox(height: AppSpacing.space24),
            AppToastAlert(
              type: AppToastAlertType.info,
              icon: _esPrimerAcceso
                  ? AppPhosphorIcons.shieldCheck
                  : AppPhosphorIcons.lock,
              message: _esPrimerAcceso
                  ? 'Se piden estos datos para seguridad de tu cuenta.'
                  : 'Se piden estos datos para la seguridad de tu cuenta.',
            ),
          ],
        ),
      ],
    );
  }
}
