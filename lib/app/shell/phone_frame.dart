import 'package:flutter/material.dart';

import '../../kaizen/kaizen.dart';
import 'staff_shell_style.dart';

/// Marco de celular (vista de computadora). La app adentro siempre mide
/// 390 × 844, como el diseño; si la ventana es más baja, se escala completa.
class PhoneFrame extends StatelessWidget {
  const PhoneFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    const bisel = StaffShellStyle.bisel;
    const size = Size(AppLayout.screenWidth, AppLayout.screenHeight);
    final mediaQuery = MediaQuery.of(context);

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.space24),
      child: FittedBox(
        fit: BoxFit.contain,
        child: Container(
          width: size.width + bisel * 2,
          height: size.height + bisel * 2,
          padding: const EdgeInsets.all(bisel),
          decoration: BoxDecoration(
            color: AppColors.dark800,
            borderRadius: BorderRadius.circular(StaffShellStyle.radioMarco),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(StaffShellStyle.radioPantalla),
            child: MediaQuery(
              data: mediaQuery.copyWith(
                size: size,
                padding: EdgeInsets.zero,
                viewPadding: EdgeInsets.zero,
                viewInsets: EdgeInsets.zero,
              ),
              child: SizedBox.fromSize(size: size, child: child),
            ),
          ),
        ),
      ),
    );
  }
}
