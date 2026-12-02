import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../examples_scaffold.dart';
import 'app_device_row.dart';

class AppDeviceRowExamples extends StatelessWidget {
  const AppDeviceRowExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return const ExamplesScaffold(
      title: 'Device row',
      children: [
        AppDeviceRow(
          model: 'iPhone 17 Pro Max',
          detail: 'Hoy, 10:42 a. m. · Ciudad de México',
          chip: 'Este celular',
        ),
        SizedBox(height: AppSpacing.space12),
        AppDeviceRow(
          model: 'iPhone 13 Pro',
          detail: 'Este celular quedó desvinculado.',
          linked: false,
        ),
      ],
    );
  }
}
