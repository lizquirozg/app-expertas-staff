import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../constants/app_typography.dart';
import 'app_top_bar.dart';

/// Marco común de las pantallas `_examples` de cada componente.
class ExamplesScaffold extends StatelessWidget {
  const ExamplesScaffold({
    super.key,
    required this.title,
    required this.children,
    this.background = AppColors.surfaceDefault,
  });

  final String title;
  final List<Widget> children;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: Column(
        children: [
          AppTopBar(onBack: () => Navigator.of(context).maybePop()),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.paddingDefault,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                title,
                style: AppTypography.titleMediumBold
                    .copyWith(color: AppColors.textBrand),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.paddingDefault),
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}
