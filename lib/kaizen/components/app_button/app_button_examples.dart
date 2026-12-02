import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../icons/app_icon.dart';
import '../../icons/app_phosphor_icons.dart';
import '../examples_scaffold.dart';
import 'app_button.dart';

class AppButtonExamples extends StatelessWidget {
  const AppButtonExamples({super.key});

  @override
  Widget build(BuildContext context) {
    void noop() {}
    const gap = SizedBox(height: AppSpacing.space16);
    return ExamplesScaffold(
      title: 'Button',
      children: [
        // Tipos (tamaño Default)
        AppButton.primary('Continuar', onPressed: noop),
        gap,
        AppButton.primaryLight('Olvidé mi contraseña', onPressed: noop),
        gap,
        AppButton.border('Ver detalle', onPressed: noop),
        gap,
        AppButton.success('Iniciar sesión', onPressed: noop),
        gap,
        AppButton.critic('Cancelar vale', onPressed: noop),
        gap,
        AppButton.ghost(
          'Iniciar sesión con biométricos',
          onPressed: noop,
          leftIcon: AppSalevaleIcons.faceId,
        ),
        gap,
        AppButton.ghost(
          'Iniciar sesión con contraseña',
          onPressed: noop,
          leftIcon: const AppIconSource.phosphor(AppPhosphorIcons.password),
        ),
        gap,
        // Disabled
        const AppButton.primary('Disabled', onPressed: null),
        gap,
        const AppButton.ghost(
          'Iniciar sesión con biométricos',
          onPressed: null,
          leftIcon: AppSalevaleIcons.faceId,
        ),
        gap,
        // Loading
        AppButton.primary('Continuar', onPressed: noop, loading: true),
        gap,
        AppButton.border('Ver detalle', onPressed: noop, loading: true),
        gap,
        // Tamaños
        Align(
          alignment: Alignment.centerLeft,
          child: AppButton.primary(
            'Small',
            onPressed: noop,
            size: AppButtonSize.small,
            fullWidth: false,
          ),
        ),
        gap,
        AppButton.primary('Default', onPressed: noop),
        gap,
        AppButton.primary(
          'Large',
          onPressed: noop,
          size: AppButtonSize.large,
          rightIcon: const AppIconSource.phosphor(AppPhosphorIcons.caretRight),
        ),
      ],
    );
  }
}
