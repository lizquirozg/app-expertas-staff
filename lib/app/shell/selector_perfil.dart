import 'package:flutter/material.dart';

import '../../features/compartido/presentation/widgets.dart';
import '../../kaizen/kaizen.dart';
import '../staff/staff_controller.dart';
import 'staff_shell_style.dart';

/// Pantalla inicial de App Expertas Staff: la persona elige desde qué área
/// entra. No es parte de la app de las Expertas.
class SelectorPerfil extends StatelessWidget {
  const SelectorPerfil({super.key});

  @override
  Widget build(BuildContext context) {
    final staff = StaffController.to;
    return Material(
      child: BrandBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.space24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: StaffShellStyle.anchoSelector,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Center(child: LogoSalevale(dark: true)),
                    const SizedBox(height: AppSpacing.space24),
                    Text(
                      'App Expertas Staff',
                      textAlign: TextAlign.center,
                      style: AppTypography.titleLargeLight
                          .copyWith(color: AppColors.textInverse),
                    ),
                    const SizedBox(height: AppSpacing.space8),
                    Text(
                      '¿Desde qué área entras?',
                      textAlign: TextAlign.center,
                      style: AppTypography.subtitleRegular
                          .copyWith(color: AppColors.textInverse),
                    ),
                    const SizedBox(height: AppSpacing.space40),
                    _OpcionPerfil(
                      titulo: StaffController.nombrePerfil(
                        PerfilStaff.tecnologiaProductos,
                      ),
                      detalle: 'Escenarios, ajuste a mano de variables, datos '
                          'para probar y componentes de Kaizen.',
                      onTap: () =>
                          staff.elegirPerfil(PerfilStaff.tecnologiaProductos),
                    ),
                    const SizedBox(height: AppSpacing.space16),
                    _OpcionPerfil(
                      titulo: StaffController.nombrePerfil(
                        PerfilStaff.operacion,
                      ),
                      detalle: 'Versiones de la app y escenarios para conocer '
                          'los flujos y guiar a las Expertas.',
                      onTap: () => staff.elegirPerfil(PerfilStaff.operacion),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OpcionPerfil extends StatelessWidget {
  const _OpcionPerfil({
    required this.titulo,
    required this.detalle,
    required this.onTap,
  });

  final String titulo;
  final String detalle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: titulo,
      child: Material(
        color: AppColors.surfaceDefault,
        borderRadius: BorderRadius.circular(AppRadius.radius12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.radius12),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.space20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        titulo,
                        style: AppTypography.bodyLargeBold
                            .copyWith(color: AppColors.textBrand),
                      ),
                      const SizedBox(height: AppSpacing.space4),
                      Text(
                        detalle,
                        style: AppTypography.bodyMediumRegular
                            .copyWith(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.space12),
                const RotatedBox(
                  quarterTurns: 2,
                  child: Icon(
                    AppPhosphorIcons.caretLeft,
                    size: AppIcons.sizeXs,
                    color: AppColors.primary400,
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
