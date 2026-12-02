import 'package:flutter/material.dart';

import '../../../app/staff/staff_controller.dart';
import '../../../kaizen/kaizen.dart';
import 'widgets.dart';

/// Pantalla para crear o actualizar la contraseña.
///
/// Reglas (HU 101059 y tablas del Master):
/// - Al menos 12 caracteres y al menos una letra y un número: se marcan
///   mientras escribe; al salir del primer campo, las que faltan se marcan
///   en error.
/// - "Ambas contraseñas coinciden" se valida al salir del segundo campo.
/// - Al tocar el botón se revisa que no incluya su nombre ni sea una
///   contraseña que ya usó.
class ContrasenaScreen extends StatefulWidget {
  const ContrasenaScreen({
    super.key,
    required this.titulo,
    required this.textoReglaLetraNumero,
    required this.textoBoton,
    required this.onGuardada,
    required this.onRegresar,
    this.onCerrar,
    this.pasoActual,
  });

  final String titulo;
  final String textoReglaLetraNumero;
  final String textoBoton;
  final VoidCallback onGuardada;
  final VoidCallback onRegresar;
  final VoidCallback? onCerrar;
  final int? pasoActual;

  @override
  State<ContrasenaScreen> createState() => _ContrasenaScreenState();
}

class _ContrasenaScreenState extends State<ContrasenaScreen> {
  final _nueva = TextEditingController();
  final _confirmar = TextEditingController();
  bool _verNueva = false;
  bool _verConfirmar = false;
  bool _salioPrimero = false;
  bool _salioSegundo = false;
  String? _errorNueva;

  StaffController get _staff => StaffController.to;

  @override
  void dispose() {
    _nueva.dispose();
    _confirmar.dispose();
    super.dispose();
  }

  bool get _largo => _nueva.text.length >= 12;
  bool get _letraYNumero =>
      RegExp(r'[A-Za-zÁÉÍÓÚáéíóúÑñÜü]').hasMatch(_nueva.text) &&
      RegExp(r'\d').hasMatch(_nueva.text);
  bool get _coinciden =>
      _confirmar.text.isNotEmpty && _confirmar.text == _nueva.text;

  AppFeedbackStatus _estado(bool cumple, bool validar) {
    if (cumple) return AppFeedbackStatus.success;
    return validar ? AppFeedbackStatus.error : AppFeedbackStatus.pending;
  }

  void _guardar() {
    final valor = _nueva.text;
    if (_staff.contrasenaIncluyeNombre(valor)) {
      setState(() => _errorNueva = 'La contraseña no debe incluir tu nombre.');
      return;
    }
    if (_staff.contrasenaYaUsada(valor)) {
      setState(
        () => _errorNueva = 'Ya usaste esta contraseña antes. Crea una nueva.',
      );
      return;
    }
    _staff.guardarContrasena(valor);
    widget.onGuardada();
  }

  @override
  Widget build(BuildContext context) {
    final cumpleTodo = _largo && _letraYNumero && _coinciden;
    final coincidenEstado = _salioSegundo
        ? _estado(_coinciden, true)
        : (_coinciden ? AppFeedbackStatus.success : AppFeedbackStatus.pending);

    return AppSheets(
      onBack: widget.onRegresar,
      onClose: widget.onCerrar,
      slotGap: widget.pasoActual != null
          ? AppSpacing.space40
          : AppSpacing.space24,
      actions: [
        AppButton.primary(
          widget.textoBoton,
          onPressed: cumpleTodo && _errorNueva == null ? _guardar : null,
        ),
      ],
      children: [
        if (widget.pasoActual != null) AppSteps(current: widget.pasoActual!),
        Column(
          children: [
            TituloPantalla(widget.titulo),
            const SizedBox(height: AppSpacing.space24),
            const TextoPantalla(
              'La contraseña no debe incluir tu nombre ni ser alguna que ya '
              'hayas usado.',
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppTextField(
              controller: _nueva,
              hint: 'Nueva contraseña',
              obscureText: !_verNueva,
              errorText: _errorNueva,
              rightIcon:
                  _verNueva ? AppPhosphorIcons.eyeSlash : AppPhosphorIcons.eye,
              rightIconLabel:
                  _verNueva ? 'Ocultar contraseña' : 'Mostrar contraseña',
              onRightIconTap: () => setState(() => _verNueva = !_verNueva),
              onChanged: (_) => setState(() => _errorNueva = null),
              onFocusChange: (enfocado) {
                if (!enfocado && _nueva.text.isNotEmpty) {
                  setState(() => _salioPrimero = true);
                }
              },
            ),
            const SizedBox(height: AppSpacing.space16),
            AppTextField(
              controller: _confirmar,
              hint: 'Confirmar contraseña',
              obscureText: !_verConfirmar,
              showError: _salioSegundo && !_coinciden,
              rightIcon: _verConfirmar
                  ? AppPhosphorIcons.eyeSlash
                  : AppPhosphorIcons.eye,
              rightIconLabel:
                  _verConfirmar ? 'Ocultar contraseña' : 'Mostrar contraseña',
              onRightIconTap: () =>
                  setState(() => _verConfirmar = !_verConfirmar),
              onChanged: (_) => setState(() {}),
              onFocusChange: (enfocado) {
                if (!enfocado && _confirmar.text.isNotEmpty) {
                  setState(() => _salioSegundo = true);
                }
              },
            ),
            const SizedBox(height: AppSpacing.space8),
            AppFeedback(
              text: 'Al menos 12 caracteres',
              status: _estado(_largo, _salioPrimero),
            ),
            const SizedBox(height: AppSpacing.space4),
            AppFeedback(
              text: widget.textoReglaLetraNumero,
              status: _estado(_letraYNumero, _salioPrimero),
            ),
            const SizedBox(height: AppSpacing.space4),
            AppFeedback(
              text: 'Ambas contraseñas coinciden',
              status: coincidenEstado,
            ),
          ],
        ),
      ],
    );
  }
}
