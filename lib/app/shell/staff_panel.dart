import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/reglas_escenarios.dart';
import '../../kaizen/kaizen.dart';
import '../routes/app_routes.dart';
import '../staff/staff_controller.dart';

/// Panel de App Expertas Staff (a la izquierda en computadora; en celular
/// sale en una hoja desde abajo). Tres pasos: versión, escenario guardado y
/// ajuste a mano.
///
/// Ojo: el panel vive fuera del navegador de la app, así que no usa
/// componentes que abran menús o ventanas (Dropdown, Tooltip, diálogos).
class StaffPanel extends StatefulWidget {
  const StaffPanel({super.key, this.scrollController});

  final ScrollController? scrollController;

  @override
  State<StaffPanel> createState() => _StaffPanelState();
}

class _StaffPanelState extends State<StaffPanel> {
  String? _motivoNoValida;

  StaffController get _staff => StaffController.to;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceSubtle,
      child: Obx(() {
        // Se lee para que el panel se actualice al cambiar.
        final seleccionado = _staff.escenarioId.value;
        final valores = Map<String, String>.from(_staff.variables);
        final perfil = _staff.perfil.value ?? PerfilStaff.tecnologiaProductos;
        final esTecnologia = perfil == PerfilStaff.tecnologiaProductos;
        return ListView(
          controller: widget.scrollController,
          padding: const EdgeInsets.all(AppSpacing.space24),
          children: [
            Text(
              'App Expertas Staff',
              style: AppTypography.titleMediumBold
                  .copyWith(color: AppColors.textBrand),
            ),
            const SizedBox(height: AppSpacing.space4),
            Text(
              _staff.reglas.segmento,
              style: AppTypography.bodyMediumRegular
                  .copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: AppSpacing.space8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Área: ${StaffController.nombrePerfil(perfil)}',
                    style: AppTypography.bodyMediumBold
                        .copyWith(color: AppColors.textPrimary),
                  ),
                ),
                AppLink(
                  label: 'Cambiar',
                  onTap: () {
                    setState(() => _motivoNoValida = null);
                    _staff.hojaAbierta.value = false;
                    _staff.perfil.value = null;
                  },
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.space16),
            const _TituloPaso(numero: 1, texto: 'Versión de la app'),
            const _Opcion(
              titulo: StaffController.etiquetaVersionActual,
              seleccionada: true,
            ),
            // Operación por ahora solo cambia de versión: entra como una
            // Experta que ya usa la app (con biométricos), sin escenarios.
            if (esTecnologia) ...[
              const SizedBox(height: AppSpacing.space24),
              const _TituloPaso(numero: 2, texto: 'Escenario guardado'),
              ..._escenarios(seleccionado),
              const SizedBox(height: AppSpacing.space16),
              _AjusteAMano(
                valores: valores,
                variables: _staff.reglas.variables,
                motivoNoValida: _motivoNoValida,
                onCambio: (id, valor) {
                  final motivo = _staff.cambiarVariable(id, valor);
                  setState(() => _motivoNoValida = motivo);
                },
              ),
            ],
            const SizedBox(height: AppSpacing.space24),
            const _TituloPaso(texto: 'Datos para probar'),
            _DatosDePrueba(datos: _staff.datosDePrueba),
            const SizedBox(height: AppSpacing.space24),
            AppButton.primary(
              'Volver a empezar',
              onPressed: () {
                setState(() => _motivoNoValida = null);
                _staff.reiniciar();
              },
            ),
            if (esTecnologia) ...[
              const SizedBox(height: AppSpacing.space8),
              Center(
                child: AppLink(
                  label: 'Ver componentes de Kaizen',
                  onTap: () {
                    _staff.hojaAbierta.value = false;
                    Get.toNamed(AppRoutes.componentes);
                  },
                ),
              ),
            ],
          ],
        );
      }),
    );
  }

  List<Widget> _escenarios(String? seleccionado) {
    final widgets = <Widget>[];
    String? flujoActual;
    for (final e in _staff.escenariosVisibles) {
      if (e.flujo != flujoActual) {
        flujoActual = e.flujo;
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(
              top: AppSpacing.space12,
              bottom: AppSpacing.space4,
            ),
            child: Text(
              e.flujo,
              style: AppTypography.captionBold
                  .copyWith(color: AppColors.textSubtle),
            ),
          ),
        );
      }
      widgets.add(
        _Opcion(
          titulo: e.nombre,
          detalle: e.descripcion,
          seleccionada: e.id == seleccionado,
          onTap: () {
            setState(() => _motivoNoValida = null);
            _staff.elegirEscenario(e);
          },
        ),
      );
    }
    return widgets;
  }
}

class _TituloPaso extends StatelessWidget {
  const _TituloPaso({this.numero, required this.texto});

  final int? numero;
  final String texto;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.space8),
      child: Text(
        numero == null ? texto : '$numero · $texto',
        style: AppTypography.bodyLargeBold.copyWith(color: AppColors.textPrimary),
      ),
    );
  }
}

class _Opcion extends StatelessWidget {
  const _Opcion({
    required this.titulo,
    required this.seleccionada,
    this.detalle,
    this.onTap,
  });

  final String titulo;
  final String? detalle;
  final bool seleccionada;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.space8),
      child: Material(
        color: seleccionada ? AppColors.info50 : AppColors.surfaceDefault,
        borderRadius: BorderRadius.circular(AppRadius.radius12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.radius12),
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.space12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.radius12),
              border: Border.all(
                color: seleccionada
                    ? AppColors.primary400
                    : AppColors.borderColorDefault,
                width: AppBorder.borderDefault,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: AppIcons.sizeXs,
                  child: seleccionada
                      ? const Icon(
                          AppPhosphorIcons.checkCircle,
                          size: AppIcons.sizeXs,
                          color: AppColors.primary400,
                        )
                      : null,
                ),
                const SizedBox(width: AppSpacing.space8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        titulo,
                        style: AppTypography.bodyMediumBold
                            .copyWith(color: AppColors.textPrimary),
                      ),
                      if (detalle != null && detalle!.isNotEmpty)
                        Text(
                          detalle!,
                          style: AppTypography.captionRegular
                              .copyWith(color: AppColors.textSecondary),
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

class _AjusteAMano extends StatelessWidget {
  const _AjusteAMano({
    required this.valores,
    required this.variables,
    required this.onCambio,
    this.motivoNoValida,
  });

  final Map<String, String> valores;
  final List<VariableEscenario> variables;
  final void Function(String id, String valor) onCambio;
  final String? motivoNoValida;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: AppColors.surfaceSubtle),
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        childrenPadding: EdgeInsets.zero,
        title: Text(
          '3 · Ajustar a mano (opcional)',
          style:
              AppTypography.bodyLargeBold.copyWith(color: AppColors.textPrimary),
        ),
        children: [
          for (final v in variables) ...[
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(
                  top: AppSpacing.space8,
                  bottom: AppSpacing.space4,
                ),
                child: Text(
                  v.nombre,
                  style: AppTypography.captionBold
                      .copyWith(color: AppColors.textSubtle),
                ),
              ),
            ),
            for (final opcion in v.valores)
              _Opcion(
                titulo: opcion.nombre,
                seleccionada: valores[v.id] == opcion.id,
                onTap: () => onCambio(v.id, opcion.id),
              ),
          ],
          if (motivoNoValida != null)
            AppToastAlert(
              type: AppToastAlertType.warning,
              title: 'Esa combinación no existe',
              message: motivoNoValida!,
            ),
        ],
      ),
    );
  }
}

class _DatosDePrueba extends StatelessWidget {
  const _DatosDePrueba({required this.datos});

  final List<MapEntry<String, String>> datos;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.space12),
      decoration: BoxDecoration(
        color: AppColors.surfaceDefault,
        borderRadius: BorderRadius.circular(AppRadius.radius12),
        border: Border.all(
          color: AppColors.borderColorDefault,
          width: AppBorder.borderDefault,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final d in datos)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.space4),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      d.key,
                      style: AppTypography.bodyMediumRegular
                          .copyWith(color: AppColors.textSecondary),
                    ),
                  ),
                  Text(
                    d.value,
                    style: AppTypography.bodyMediumBold
                        .copyWith(color: AppColors.textPrimary),
                  ),
                ],
              ),
            ),
          const SizedBox(height: AppSpacing.space4),
          Text(
            'Cualquier otro dato sirve para probar los errores. Un celular de '
            '10 dígitos que empiece del 2 al 9 y no sea el de arriba sale como '
            '"no registrado" en Primer acceso.',
            style: AppTypography.captionRegular
                .copyWith(color: AppColors.textSubtle),
          ),
        ],
      ),
    );
  }
}
