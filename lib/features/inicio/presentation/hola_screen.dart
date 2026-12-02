import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/staff/staff_controller.dart';
import '../../../kaizen/kaizen.dart';
import '../../compartido/presentation/widgets.dart';

/// Entra a la app: saludo con animación de acercamiento y pasa solo al
/// inicio. Duración, escala y curva de la animación: por definir con
/// desarrollo (se usan valores provisionales).
class HolaScreen extends StatefulWidget {
  const HolaScreen({super.key});

  @override
  State<HolaScreen> createState() => _HolaScreenState();
}

class _HolaScreenState extends State<HolaScreen>
    with SingleTickerProviderStateMixin {
  // Valores provisionales de la animación.
  static const Duration _animacion = Duration(milliseconds: 700);
  static const Duration _enPantalla = Duration(milliseconds: 1800);
  static const double _escalaInicial = 0.6;

  late final AnimationController _controller =
      AnimationController(vsync: this, duration: _animacion)..forward();
  late final Animation<double> _escala = Tween<double>(
    begin: _escalaInicial,
    end: 1,
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    StaffController.to.sesionIniciada();
    _timer = Timer(_enPantalla, () => Get.offAllNamed(AppRoutes.finDelFlujo));
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final nombre = StaffController.to.experta.nombre;
    return Scaffold(
      body: BrandBackground(
        child: Center(
          child: FadeTransition(
            opacity: _controller,
            child: ScaleTransition(
              scale: _escala,
              child: Text(
                '¡Hola, $nombre!',
                textAlign: TextAlign.center,
                style: AppTypography.titleLargeLight
                    .copyWith(color: AppColors.textInverse),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
