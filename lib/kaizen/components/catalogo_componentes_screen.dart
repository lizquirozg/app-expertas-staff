import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../constants/app_typography.dart';
import 'app_button/app_button_examples.dart';
import 'app_code_input/app_code_input_examples.dart';
import 'app_device_row/app_device_row_examples.dart';
import 'app_divider_section_examples.dart';
import 'app_feedback_examples.dart';
import 'app_link_examples.dart';
import 'app_sheets/app_sheets_examples.dart';
import 'app_steps_examples.dart';
import 'app_textfield/app_textfield_examples.dart';
import 'app_toast_alert/app_toast_alert_examples.dart';
import 'app_top_bar_examples.dart';
import 'examples_scaffold.dart';

/// Lista de las pantallas `_examples` de los componentes de Kaizen.
class CatalogoComponentesScreen extends StatelessWidget {
  const CatalogoComponentesScreen({super.key});

  static final Map<String, WidgetBuilder> _examples = {
    'Button': (_) => const AppButtonExamples(),
    'Code input': (_) => const AppCodeInputExamples(),
    'Device row': (_) => const AppDeviceRowExamples(),
    'Divider section': (_) => const AppDividerSectionExamples(),
    'Feedback': (_) => const AppFeedbackExamples(),
    'Frame (antes Sheets)': (_) => const AppSheetsExamples(),
    'Link': (_) => const AppLinkExamples(),
    'Steps': (_) => const AppStepsExamples(),
    'Text field': (_) => const AppTextFieldExamples(),
    'Toast alert': (_) => const AppToastAlertExamples(),
    'Top bar': (_) => const AppTopBarExamples(),
  };

  @override
  Widget build(BuildContext context) {
    return ExamplesScaffold(
      title: 'Componentes Kaizen',
      children: [
        for (final entry in _examples.entries)
          InkWell(
            onTap: () => Navigator.of(context)
                .push(MaterialPageRoute<void>(builder: entry.value)),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.space12),
              child: Text(
                entry.key,
                style: AppTypography.bodyLargeRegular
                    .copyWith(color: AppColors.textBrand),
              ),
            ),
          ),
      ],
    );
  }
}
