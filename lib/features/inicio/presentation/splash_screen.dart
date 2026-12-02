import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/staff/staff_controller.dart';
import '../../../kaizen/kaizen.dart';
import '../../compartido/presentation/widgets.dart';

/// 1 · Abre la app: muestra la marca y pasa sola a la siguiente pantalla.
///
/// Si ya inició sesión antes en este celular, va al login con biométricos;
/// si no, a la bienvenida.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  /// Tiempo en pantalla: por definir en el Master.
  static const Duration duracion = Duration(milliseconds: 1500);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(SplashScreen.duracion, () {
      final staff = StaffController.to;
      final conBiometricos =
          staff.cuentaActiva && staff.celularEstado == 'biometricos';
      Get.offAllNamed(conBiometricos ? AppRoutes.login : AppRoutes.bienvenida);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BrandBackground(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const LogoSalevale(dark: true),
              const SizedBox(height: AppSpacing.space8),
              Text(
                'La app que lo vale',
                textAlign: TextAlign.center,
                style: AppTypography.subtitleLight
                    .copyWith(color: AppColors.textInverse),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
