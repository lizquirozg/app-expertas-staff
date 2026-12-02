import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_spacing.dart';
import '../app_top_bar.dart';

/// Sheets de Kaizen, tipo Modal (regreso y cerrar, sin título).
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
  });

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
      backgroundColor: AppColors.surfaceDefault,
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
