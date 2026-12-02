import 'package:flutter/material.dart';

import 'app_steps.dart';
import 'examples_scaffold.dart';

class AppStepsExamples extends StatelessWidget {
  const AppStepsExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return const ExamplesScaffold(
      title: 'Steps',
      children: [
        AppSteps(current: 1),
        AppSteps(current: 2),
        AppSteps(current: 3),
        AppSteps(current: 4),
        AppSteps(current: 2, total: 3),
      ],
    );
  }
}
