import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/staff/staff_controller.dart';
import '../../../kaizen/kaizen.dart';
import '../../compartido/presentation/formatters.dart';
import '../../compartido/presentation/widgets.dart';

/// D · Login y validaciones (HU 101060).
///
/// - Biométricos: solo si ya inició sesión antes en este celular.
/// - 5 intentos por ciclo. Intentos 1 a 3: aviso con los que quedan;
///   intento 4: último intento; intento 5: bloqueo de 20 minutos con campos,
///   botón y biométricos desactivados. "Olvidé mi contraseña" sigue activo.
/// - Si la Experta falló 5 veces "Confirma que eres tú" en Olvidé mi
///   contraseña, vuelve aquí con todo desactivado (incluido "Olvidé").
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _celular = TextEditingController();
  final _contrasena = TextEditingController();
  bool _verContrasena = false;
  bool _usarContrasena = false;
  String? _avisoTitulo;
  String? _avisoTexto;
  Timer? _reloj;

  StaffController get _staff => StaffController.to;

  bool get _conBiometricos => _staff.celularEstado == 'biometricos';

  @override
  void initState() {
    super.initState();
    // Refresca los minutos del bloqueo mientras la pantalla está abierta.
    _reloj = Timer.periodic(const Duration(seconds: 15), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _reloj?.cancel();
    _celular.dispose();
    _contrasena.dispose();
    super.dispose();
  }

  void _iniciarSesion() {
    final correcto = soloDigitos(_celular.text) == _staff.experta.celular &&
        _contrasena.text == _staff.contrasena.value;
    if (correcto) {
      _entrar();
      return;
    }
    final intentos = ++_staff.intentosLogin;
    final quedan = StaffController.intentosPermitidos - intentos;
    setState(() {
      if (quedan <= 0) {
        _staff.bloqueoLoginHasta =
            DateTime.now().add(StaffController.duracionBloqueo);
        _staff.intentosLogin = 0;
        _avisoTitulo = null;
        _avisoTexto = null;
        _celular.clear();
        _contrasena.clear();
      } else if (quedan == 1) {
        _avisoTitulo = 'El número o la contraseña no son correctos';
        _avisoTexto = 'Te queda 1 intento. Si te equivocas otra vez, tendrás '
            'que esperar 20 minutos.';
      } else {
        _avisoTitulo = 'El número o la contraseña no son correctos';
        _avisoTexto = 'Te quedan $quedan intentos. Si se terminan, tendrás '
            'que esperar 20 minutos.';
      }
    });
  }

  /// En el prototipo los biométricos siempre salen bien.
  void _entrarConBiometricos() => _entrar();

  void _entrar() {
    if (_staff.celularEstado == 'nuevo') {
      Get.toNamed(AppRoutes.cambioAviso);
      return;
    }
    Get.offAllNamed(AppRoutes.hola);
  }

  @override
  Widget build(BuildContext context) {
    final minutosLogin =
        StaffController.minutosRestantes(_staff.bloqueoLoginHasta);
    final minutosOlvide =
        StaffController.minutosRestantes(_staff.bloqueoOlvideHasta);
    final loginBloqueado = minutosLogin > 0;
    final olvideBloqueado = minutosOlvide > 0;
    final bloqueado = loginBloqueado || olvideBloqueado;
    final modoBiometricos = _conBiometricos && !_usarContrasena && !bloqueado;

    Widget? aviso;
    if (loginBloqueado) {
      aviso = AppToastAlert(
        type: AppToastAlertType.error,
        title: 'Superaste los intentos permitidos',
        message: 'Por tu seguridad, podrás intentar de nuevo en '
            '$minutosLogin minutos.',
      );
    } else if (olvideBloqueado) {
      aviso = AppToastAlert(
        type: AppToastAlertType.error,
        title: 'Superaste los intentos permitidos para cambiar contraseña.',
        message: 'Por tu seguridad, podrás intentar de nuevo en '
            '$minutosOlvide minutos.',
      );
    } else if (_avisoTexto != null) {
      aviso = AppToastAlert(
        type: AppToastAlertType.warning,
        title: _avisoTitulo,
        message: _avisoTexto!,
      );
    }

    return Scaffold(
      backgroundColor: AppColors.surfaceDefault,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.paddingDefault),
          child: Column(
            children: [
              // Settings
              const Align(
                alignment: Alignment.topRight,
                child: BotonMenuTresPuntos(color: AppColors.primary400),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(
                    top: AppLayout.onboardingTopPadding,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const _Encabezado(),
                      if (modoBiometricos) ...[
                        // Content: 40 entre el encabezado y Actions.
                        const SizedBox(height: AppSpacing.space40),
                        _AccionesBiometricos(
                          onBiometricos: _entrarConBiometricos,
                          onContrasena: () =>
                              setState(() => _usarContrasena = true),
                        ),
                      ] else ...[
                        _formulario(aviso: aviso, camposActivos: !bloqueado),
                        _accionesFormulario(
                          camposActivos: !bloqueado,
                          olvideActivo: !olvideBloqueado,
                          biometricosActivos: !bloqueado,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              if (_staff.celularEstado == 'primera_vez')
                Semantics(
                  label: 'Conocer más de Salevale',
                  child: Column(
                    children: [
                      Text(
                        'Conocer más de Salevale',
                        style: AppTypography.bodyLargeRegular
                            .copyWith(color: AppColors.textPrimary),
                      ),
                      const Icon(
                        AppPhosphorIcons.caretDown,
                        size: AppIcons.size2xs,
                        color: AppColors.textPrimary,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// Form: campos (y aviso, si hay) con 16 entre ellos y 20 arriba y abajo.
  Widget _formulario({required Widget? aviso, required bool camposActivos}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.space20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextField(
            controller: _celular,
            hint: 'Ingresa el número de celular',
            rightIcon: AppPhosphorIcons.deviceMobile,
            keyboardType: TextInputType.phone,
            inputFormatters: [CelularInputFormatter()],
            enabled: camposActivos,
          ),
          const SizedBox(height: AppSpacing.space16),
          AppTextField(
            controller: _contrasena,
            hint: 'Contraseña',
            obscureText: !_verContrasena,
            enabled: camposActivos,
            rightIcon: _verContrasena
                ? AppPhosphorIcons.eyeSlash
                : AppPhosphorIcons.eye,
            rightIconLabel:
                _verContrasena ? 'Ocultar contraseña' : 'Mostrar contraseña',
            onRightIconTap: () =>
                setState(() => _verContrasena = !_verContrasena),
          ),
          if (aviso != null) ...[
            const SizedBox(height: AppSpacing.space16),
            aviso,
          ],
        ],
      ),
    );
  }

  /// Actions: grupo de botones (12 entre ellos), 24 al botón Ghost de
  /// biométricos y 20 a la versión.
  Widget _accionesFormulario({
    required bool camposActivos,
    required bool olvideActivo,
    required bool biometricosActivos,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppButton.primary(
          'Iniciar sesión',
          onPressed: camposActivos ? _iniciarSesion : null,
        ),
        const SizedBox(height: AppSpacing.space12),
        AppButton.primaryLight(
          'Olvidé mi contraseña',
          onPressed: olvideActivo
              ? () => Get.toNamed(AppRoutes.olvideCelular)
              : null,
        ),
        if (_conBiometricos) ...[
          const SizedBox(height: AppSpacing.space24),
          AppButton.ghost(
            'Iniciar sesión con biométricos',
            leftIcon: AppSalevaleIcons.faceId,
            onPressed: biometricosActivos
                ? () => setState(() => _usarContrasena = false)
                : null,
          ),
        ],
        const SizedBox(height: AppSpacing.space20),
        const TextoVersion(
          version: StaffController.versionActual,
          color: AppColors.textSubtle,
        ),
      ],
    );
  }
}

/// Onboarding: logo y título, 16 entre ellos y 20 de margen.
class _Encabezado extends StatelessWidget {
  const _Encabezado();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.space20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const LogoSalevale(dark: false),
          const SizedBox(height: AppSpacing.space16),
          Semantics(
            header: true,
            child: Text(
              'Iniciar sesión',
              style: AppTypography.titleLargeLight
                  .copyWith(color: AppColors.textBrand),
            ),
          ),
        ],
      ),
    );
  }
}

/// Variante "Login con biométricos": botón Primary sin ícono y botón Ghost
/// con el ícono Password (24 entre ellos), luego 20 a la versión.
class _AccionesBiometricos extends StatelessWidget {
  const _AccionesBiometricos({
    required this.onBiometricos,
    required this.onContrasena,
  });

  final VoidCallback onBiometricos;
  final VoidCallback onContrasena;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppButton.primary('Iniciar sesión', onPressed: onBiometricos),
        const SizedBox(height: AppSpacing.space24),
        AppButton.ghost(
          'Iniciar sesión con contraseña',
          leftIcon: const AppIconSource.phosphor(AppPhosphorIcons.password),
          onPressed: onContrasena,
        ),
        const SizedBox(height: AppSpacing.space20),
        const TextoVersion(
          version: StaffController.versionActual,
          color: AppColors.textSubtle,
        ),
      ],
    );
  }
}
