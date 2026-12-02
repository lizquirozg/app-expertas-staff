import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../icons/app_phosphor_icons.dart';
import '../examples_scaffold.dart';
import 'app_textfield.dart';

class AppTextFieldExamples extends StatefulWidget {
  const AppTextFieldExamples({super.key});

  @override
  State<AppTextFieldExamples> createState() => _AppTextFieldExamplesState();
}

class _AppTextFieldExamplesState extends State<AppTextFieldExamples> {
  final _empty = TextEditingController();
  final _success = TextEditingController(text: '6671 12 31 56');
  final _error = TextEditingController(text: '6671 23 4');
  final _disabled = TextEditingController();

  @override
  void dispose() {
    _empty.dispose();
    _success.dispose();
    _error.dispose();
    _disabled.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExamplesScaffold(
      title: 'Text field',
      children: [
        AppTextField(
          controller: _empty,
          hint: 'Ingresa el número de celular',
          rightIcon: AppPhosphorIcons.deviceMobile,
          supportText: 'Número de celular de 10 dígitos',
        ),
        const SizedBox(height: AppSpacing.space16),
        AppTextField(
          controller: _success,
          hint: 'Ingresa el número de celular',
          rightIcon: AppPhosphorIcons.deviceMobile,
          success: true,
        ),
        const SizedBox(height: AppSpacing.space16),
        AppTextField(
          controller: _error,
          hint: 'Ingresa el número de celular',
          rightIcon: AppPhosphorIcons.deviceMobile,
          errorText: 'El número debe tener 10 dígitos.',
        ),
        const SizedBox(height: AppSpacing.space16),
        AppTextField(
          controller: _disabled,
          hint: 'Contraseña',
          rightIcon: AppPhosphorIcons.eye,
          enabled: false,
        ),
      ],
    );
  }
}
