import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../constants/app_layout.dart';
import '../../constants/app_radius.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_typography.dart';
import 'app_code_input_style.dart';

/// Code input de Kaizen: 6 casillas para el código de verificación.
///
/// Un campo invisible encima de las casillas recibe lo que escribe la
/// Experta (solo números) y las casillas muestran cada dígito.
class AppCodeInput extends StatelessWidget {
  const AppCodeInput({
    super.key,
    required this.controller,
    this.onChanged,
    this.errorText,
    this.focusNode,
  });

  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final String? errorText;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    const len = AppCodeInputStyle.length;
    const width =
        AppLayout.codeDigitSize * len + AppCodeInputStyle.gap * (len - 1);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: width,
          height: AppLayout.codeDigitSize,
          child: Stack(
            children: [
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: controller,
                builder: (context, value, _) {
                  final text = value.text;
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(len, (i) {
                      return _Digit(
                        digit: i < text.length ? text[i] : '',
                      );
                    }),
                  );
                },
              ),
              Positioned.fill(
                child: Opacity(
                  opacity: 0,
                  child: Semantics(
                    label: 'Código de 6 dígitos',
                    child: TextField(
                      controller: controller,
                      focusNode: focusNode,
                      onChanged: onChanged,
                      keyboardType: TextInputType.number,
                      maxLength: len,
                      showCursor: false,
                      enableInteractiveSelection: false,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(len),
                      ],
                      decoration: const InputDecoration(
                        counterText: '',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (errorText != null) ...[
          const SizedBox(height: AppSpacing.space8),
          Text(
            errorText!,
            textAlign: TextAlign.center,
            style: AppTypography.bodyMediumRegular
                .copyWith(color: AppCodeInputStyle.errorText),
          ),
        ],
      ],
    );
  }
}

class _Digit extends StatelessWidget {
  const _Digit({required this.digit});
  final String digit;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppLayout.codeDigitSize,
      height: AppLayout.codeDigitSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppCodeInputStyle.digitBackground,
        borderRadius: BorderRadius.circular(AppRadius.radius12),
      ),
      child: Text(
        digit,
        style: AppTypography.subtitleRegular
            .copyWith(color: AppCodeInputStyle.digitText),
      ),
    );
  }
}
