import 'package:flutter/material.dart';

import 'app_top_bar.dart';
import 'examples_scaffold.dart';

class AppTopBarExamples extends StatelessWidget {
  const AppTopBarExamples({super.key});

  @override
  Widget build(BuildContext context) {
    void noop() {}
    return ExamplesScaffold(
      title: 'Top bar',
      children: [
        AppTopBar(onBack: noop, onClose: noop),
        AppTopBar(onBack: noop),
        const AppTopBar(),
      ],
    );
  }
}
