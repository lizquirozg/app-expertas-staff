import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';
import 'app_feedback.dart';
import 'examples_scaffold.dart';

class AppFeedbackExamples extends StatelessWidget {
  const AppFeedbackExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return const ExamplesScaffold(
      title: 'Feedback',
      children: [
        AppFeedback(
          text: 'Al menos 12 caracteres',
          status: AppFeedbackStatus.pending,
        ),
        SizedBox(height: AppSpacing.space8),
        AppFeedback(
          text: 'Al menos una letra y un número.',
          status: AppFeedbackStatus.success,
        ),
        SizedBox(height: AppSpacing.space8),
        AppFeedback(
          text: 'Ambas contraseñas coinciden',
          status: AppFeedbackStatus.error,
        ),
      ],
    );
  }
}
