import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_layout.dart';
import '../constants/app_radius.dart';
import '../constants/app_spacing.dart';

/// Steps de Kaizen: indicador de avance para procesos de 3 o 4 pasos.
class AppSteps extends StatelessWidget {
  const AppSteps({super.key, required this.current, this.total = 4})
      : assert(total == 3 || total == 4),
        assert(current >= 1 && current <= total);

  final int current;
  final int total;

  static const double _dot = AppSpacing.space16;
  static const double _bar = AppSpacing.space4;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];
    for (var i = 1; i <= total; i++) {
      children.add(_Dot(active: i <= current));
      if (i < total) {
        children.add(Expanded(child: _Bar(active: i < current)));
      }
    }
    return Semantics(
      label: 'Paso $current de $total',
      child: SizedBox(
        height: AppLayout.stepsHeight,
        child: Row(children: children),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.active});
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSteps._dot,
      height: AppSteps._dot,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? AppColors.primary400 : AppColors.light800,
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({required this.active});
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSteps._bar,
      decoration: BoxDecoration(
        color: active ? AppColors.primary400 : AppColors.light800,
        borderRadius: BorderRadius.circular(AppRadius.radius4),
      ),
    );
  }
}
