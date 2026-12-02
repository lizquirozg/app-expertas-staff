import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_spacing.dart';
import '../app_top_bar.dart';

/// Fondo del contenido (Frame › Background en Figma).
/// White = surface-default; Gray = surface-subtle.
enum AppSheetsBackground { white, gray }

/// Frame de Kaizen, tipo Sheet (regreso y cerrar, sin título).
///
/// En Figma este componente se llamaba "Sheets" y desde el 2-dic-2026 se
/// llama "Frame" (tipos Home, Page y Sheet). Aquí se conserva el nombre
/// AppSheets porque solo está construido el tipo Sheet; Home y Page se
/// agregan cuando una pantalla los necesite.
///
/// Plantilla de pantalla: Top bar arriba, Slot con el contenido en medio
/// (con scroll si no cabe) y Actions abajo con uno o dos botones.
class AppSheets extends StatelessWidget {
  const AppSheets({
    super.key,
    required this.children,
    this.actions = const [],
    this.onBack,
    this.onClose,
    this.slotGap = AppSpacing.space40,
    this.centerContent = false,
    this.topToast,
    this.background = AppSheetsBackground.white,
  });

  /// Fondo de la pantalla. En Gray, el Top bar también es gris y la zona
  /// Actions no lleva fondo propio.
  final AppSheetsBackground background;

  /// Contenido del Slot.
  final List<Widget> children;

  /// Botones de la zona Actions (Action 1 y Action 2).
  final List<Widget> actions;

  final VoidCallback? onBack;
  final VoidCallback? onClose;

  /// Separación entre los elementos del Slot.
  final double slotGap;

  /// Centra el contenido verticalmente (pantallas de éxito).
  final bool centerContent;

  /// Aviso flotante arriba de la pantalla (Toast alert sobre el contenido).
  final Widget? topToast;

  @override
  Widget build(BuildContext context) {
    final slotChildren = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      if (i > 0) slotChildren.add(SizedBox(height: slotGap));
      slotChildren.add(children[i]);
    }

    return Scaffold(
      backgroundColor: background == AppSheetsBackground.gray
          ? AppColors.surfaceSubtle
          : AppColors.surfaceDefault,
      body: Stack(
        children: [
          Column(
            children: [
              AppTopBar(onBack: onBack, onClose: onClose),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) => SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.paddingDefault,
                    ),
                    child: ConstrainedBox(
                      constraints:
                          BoxConstraints(minHeight: constraints.maxHeight),
                      child: Column(
                        mainAxisAlignment: centerContent
                            ? MainAxisAlignment.center
                            : MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: slotChildren,
                      ),
                    ),
                  ),
                ),
              ),
              if (actions.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.paddingDefault),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (var i = 0; i < actions.length; i++) ...[
                        if (i > 0) const SizedBox(height: AppSpacing.space16),
                        actions[i],
                      ],
                    ],
                  ),
                ),
            ],
          ),
          if (topToast != null)
            Positioned(
              left: AppSpacing.paddingDefault,
              right: AppSpacing.paddingDefault,
              top: AppSpacing.space24,
              child: topToast!,
            ),
        ],
      ),
    );
  }
}
