import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import 'app_divider_section.dart';
import 'examples_scaffold.dart';

class AppDividerSectionExamples extends StatelessWidget {
  const AppDividerSectionExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return const ExamplesScaffold(
      title: 'Divider section',
      children: [
        ColoredBox(
          color: AppColors.primary600,
          child: AppDividerSection(title: '¿Acabas de afiliarte?'),
        ),
      ],
    );
  }
}
