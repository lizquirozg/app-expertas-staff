import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../kaizen/kaizen.dart';
import '../staff/staff_controller.dart';
import 'phone_frame.dart';
import 'selector_perfil.dart';
import 'staff_panel.dart';
import 'staff_shell_style.dart';

/// Envuelve la app con lo propio de App Expertas Staff. Una sola
/// compilación que se adapta al ancho de pantalla:
///
/// - Computadora: panel a la izquierda y la app en un marco de celular.
/// - Celular: la app a pantalla completa, con una barra delgada arriba que
///   dice qué se está viendo; al tocarla sube una hoja con el panel.
class StaffShell extends StatelessWidget {
  const StaffShell({super.key, required this.child});

  /// El navegador de la app (las pantallas de las Expertas).
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final staff = StaffController.to;
    return Stack(
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth >= StaffShellStyle.anchoComputadora) {
              return _VistaComputadora(child: child);
            }
            return _VistaCelular(alto: constraints.maxHeight, child: child);
          },
        ),
        // Selector inicial: cubre todo hasta que la persona elige su área.
        Obx(
          () => staff.perfil.value == null
              ? const Positioned.fill(child: SelectorPerfil())
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}

class _VistaComputadora extends StatelessWidget {
  const _VistaComputadora({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.surfaceMuted,
      child: Row(
        children: [
          const SizedBox(
            width: StaffShellStyle.anchoPanel,
            child: StaffPanel(),
          ),
          Expanded(child: Center(child: PhoneFrame(child: child))),
        ],
      ),
    );
  }
}

class _VistaCelular extends StatelessWidget {
  const _VistaCelular({required this.child, required this.alto});

  final Widget child;
  final double alto;

  @override
  Widget build(BuildContext context) {
    final staff = StaffController.to;
    return Obx(() {
      final abierta = staff.hojaAbierta.value;
      return Stack(
        children: [
          Column(
            children: [
              _BarraSuperior(
                texto: staff.perfil.value == PerfilStaff.operacion
                    ? StaffController.etiquetaVersionActual
                    : '${StaffController.etiquetaVersionActual} · '
                        '${staff.etiquetaEscenario}',
                abierta: abierta,
                onTap: () => staff.hojaAbierta.value = !abierta,
              ),
              Expanded(child: child),
            ],
          ),
          if (abierta) ...[
            Positioned.fill(
              top: StaffShellStyle.altoBarraCelular,
              child: GestureDetector(
                onTap: () => staff.hojaAbierta.value = false,
                child: ColoredBox(
                  color: AppColors.dark800
                      .withValues(alpha: StaffShellStyle.opacidadFondoHoja),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: alto * StaffShellStyle.altoHoja,
              child: const ClipRRect(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(AppRadius.radius12),
                ),
                child: StaffPanel(),
              ),
            ),
          ],
        ],
      );
    });
  }
}

class _BarraSuperior extends StatelessWidget {
  const _BarraSuperior({
    required this.texto,
    required this.abierta,
    required this.onTap,
  });

  final String texto;
  final bool abierta;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primary800,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: StaffShellStyle.altoBarraCelular,
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: AppSpacing.space16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    texto,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.captionBold
                        .copyWith(color: AppColors.textInverse),
                  ),
                ),
                Icon(
                  abierta ? AppPhosphorIcons.x : AppPhosphorIcons.caretDown,
                  size: AppIcons.size2xs,
                  color: AppColors.textInverse,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
