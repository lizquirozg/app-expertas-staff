import 'package:flutter/material.dart';

import '../icons/app_phosphor_icons.dart';
import 'app_link.dart';
import 'examples_scaffold.dart';

class AppLinkExamples extends StatelessWidget {
  const AppLinkExamples({super.key});

  @override
  Widget build(BuildContext context) {
    void noop() {}
    return ExamplesScaffold(
      title: 'Link',
      children: [
        AppLink(label: 'Reenviar código', onTap: noop),
        AppLink(
          label: 'Iniciar sesión con biométricos',
          leftIcon: AppPhosphorIcons.faceId,
          onTap: noop,
        ),
        AppLink(
          label: 'Iniciar sesión con contraseña',
          leftIcon: AppPhosphorIcons.password,
          onTap: noop,
        ),
        const AppLink(label: 'Reenviar código'),
      ],
    );
  }
}
