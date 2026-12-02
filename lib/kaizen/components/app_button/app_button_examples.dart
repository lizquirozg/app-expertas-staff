import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../icons/app_phosphor_icons.dart';
import '../examples_scaffold.dart';
import 'app_button.dart';

class AppButtonExamples extends StatelessWidget {
  const AppButtonExamples({super.key});

  @override
  Widget build(BuildContext context) {
    void noop() {}
    return ExamplesScaffold(
      title: 'Button',
      children: [
        AppButton.primary('Continuar', onPressed: noop),
        const SizedBox(height: AppSpacing.space16),
        AppButton.primaryLight('Olvidé mi contraseña', onPressed: noop),
        const SizedBox(height: AppSpacing.space16),
        AppButton.secondary('Iniciar sesión', onPressed: noop),
        const SizedBox(height: AppSpacing.space16),
        AppButton.primary(
          'Iniciar sesión',
          onPressed: noop,
          rightIcon: AppPhosphorIcons.faceId,
        ),
        const SizedBox(height: AppSpacing.space16),
        const AppButton.primary('Disabled', onPressed: null),
      ],
    );
  }
}
