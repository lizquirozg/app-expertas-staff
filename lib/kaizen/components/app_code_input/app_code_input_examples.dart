import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../examples_scaffold.dart';
import 'app_code_input.dart';

class AppCodeInputExamples extends StatefulWidget {
  const AppCodeInputExamples({super.key});

  @override
  State<AppCodeInputExamples> createState() => _AppCodeInputExamplesState();
}

class _AppCodeInputExamplesState extends State<AppCodeInputExamples> {
  final _empty = TextEditingController();
  final _filled = TextEditingController(text: '123456');
  final _error = TextEditingController(text: '134436');

  @override
  void dispose() {
    _empty.dispose();
    _filled.dispose();
    _error.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExamplesScaffold(
      title: 'Code input',
      children: [
        // Empty (toca las casillas para ver Focus)
        AppCodeInput(controller: _empty),
        const SizedBox(height: AppSpacing.space24),
        // Filled
        AppCodeInput(controller: _filled),
        const SizedBox(height: AppSpacing.space24),
        // Error
        AppCodeInput(
          controller: _error,
          errorText:
              'El código no coincide. Inténtalo nuevamente o reenvía uno nuevo.',
        ),
      ],
    );
  }
}
