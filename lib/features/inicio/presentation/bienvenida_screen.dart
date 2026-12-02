import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/staff/staff_controller.dart';
import '../../../kaizen/kaizen.dart';
import '../../compartido/presentation/widgets.dart';

/// 2 · Bienvenida. Lleva al login o a Primer acceso.
///
/// Si la Experta falló 5 veces "Confirma que eres tú" en Primer acceso,
/// regresa aquí con el aviso de bloqueo y "Activar mi aplicación"
/// desactivado por 20 minutos.
class BienvenidaScreen extends StatelessWidget {
  const BienvenidaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final staff = StaffController.to;
    final minutos = StaffController.minutosRestantes(
      staff.bloqueoActivacionHasta,
    );
    final bloqueada = minutos > 0;

    return Scaffold(
      body: BrandBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.paddingDefault),
            child: Column(
              children: [
                const Align(
                  alignment: Alignment.topRight,
                  child: BotonMenuTresPuntos(color: AppColors.white),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.only(
                      top: AppLayout.onboardingTopPadding,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(AppSpacing.space20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const LogoSalevale(dark: true),
                              const SizedBox(height: AppSpacing.space16),
                              SizedBox(
                                width: AppLayout.welcomeTitleWidth,
                                child: Text(
                                  'Te damos la bienvenida a tu negocio.',
                                  style: AppTypography.titleLargeLight
                                      .copyWith(color: AppColors.textInverse),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.space16),
                              Text(
                                'Accede a una línea de crédito y obtén '
                                'ganancias dispersando vales a personas de tu '
                                'confianza.',
                                style: AppTypography.bodyMediumLight
                                    .copyWith(color: AppColors.textInverse),
                              ),
                            ],
                          ),
                        ),
                        // Content: Figma usa 19 sin variable; se usa
                        // space-20, el token más cercano.
                        const SizedBox(height: AppSpacing.space20),
                        if (bloqueada) ...[
                          AppToastAlert(
                            type: AppToastAlertType.error,
                            title: 'Superaste los intentos permitidos para '
                                'activar tu aplicación.',
                            message: 'Por tu seguridad, podrás intentar de '
                                'nuevo en $minutos minutos.',
                          ),
                          const SizedBox(height: AppSpacing.space20),
                        ],
                        AppButton.success(
                          'Iniciar sesión',
                          onPressed: () => Get.toNamed(AppRoutes.login),
                        ),
                        const SizedBox(height: AppSpacing.space20),
                        const AppDividerSection(title: '¿Acabas de afiliarte?'),
                        const SizedBox(height: AppSpacing.space20),
                        AppButton.primaryLight(
                          'Activar mi aplicación',
                          onPressed: bloqueada
                              ? null
                              : () =>
                                  Get.toNamed(AppRoutes.primerAccesoCelular),
                        ),
                        // Content: 19 en Figma (space-20, el más cercano).
                        const SizedBox(height: AppSpacing.space20),
                        const TextoVersion(
                          version: StaffController.versionActual,
                          color: AppColors.primary400,
                        ),
                      ],
                    ),
                  ),
                ),
                // "Quiero afiliarme" tiene su propia página en el Master
                // (todavía sin pantallas de Kaizen); hoy no navega.
                Semantics(
                  label: 'Quiero afiliarme',
                  child: Column(
                    children: [
                      Text(
                        'Quiero afiliarme',
                        style: AppTypography.bodyLargeLight
                            .copyWith(color: AppColors.textInverse),
                      ),
                      // Figma usa 5 sin variable; space-4 es el más cercano.
                      const SizedBox(height: AppSpacing.space4),
                      const Icon(
                        AppPhosphorIcons.caretDown,
                        size: AppIcons.size2xs,
                        color: AppColors.textInverse,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
