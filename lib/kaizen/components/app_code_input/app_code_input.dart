import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../constants/app_border.dart';
import '../../constants/app_layout.dart';
import '../../constants/app_radius.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_typography.dart';
import 'app_code_input_style.dart';

/// Code input de Kaizen: 6 casillas para el código de verificación.
///
/// Un campo invisible encima de las casillas recibe lo que escribe la
/// Experta (solo números) y las casillas muestran cada dígito.
///
/// Estados (Figma, 2-dic-2026):
/// - Empty: casillas grises sin borde.
/// - Focus: casillas con borde azul mientras el campo tiene el foco.
/// - Filled: los 6 dígitos escritos, casillas con borde azul.
/// - Error: dígitos escritos, casillas sin borde y mensaje en rojo debajo.
class AppCodeInput extends StatefulWidget {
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
  State<AppCodeInput> createState() => _AppCodeInputState();
}

class _AppCodeInputState extends State<AppCodeInput> {
  FocusNode? _ownFocus;
  FocusNode get _focus => widget.focusNode ?? (_ownFocus ??= FocusNode());

  @override
  void initState() {
    super.initState();
    _focus.addListener(_onFocus);
  }

  @override
  void didUpdateWidget(AppCodeInput old) {
    super.didUpdateWidget(old);
    if (old.focusNode != widget.focusNode) {
      (old.focusNode ?? _ownFocus)?.removeListener(_onFocus);
      _focus.addListener(_onFocus);
    }
  }

  @override
  void dispose() {
    _focus.removeListener(_onFocus);
    _ownFocus?.dispose();
    super.dispose();
  }

  void _onFocus() => setState(() {});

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
                valueListenable: widget.controller,
                builder: (context, value, _) {
                  final text = value.text;
                  final hasError = widget.errorText != null;
                  final filled = text.length == len;
                  final outlined = !hasError && (_focus.hasFocus || filled);
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(len, (i) {
                      return _Digit(
                        digit: i < text.length ? text[i] : '',
                        outlined: outlined,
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
                      controller: widget.controller,
                      focusNode: _focus,
                      onChanged: widget.onChanged,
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
        if (widget.errorText != null) ...[
          const SizedBox(height: AppSpacing.space8),
          // En Figma el mensaje va alineado a la izquierda, con el ancho
          // de las casillas.
          SizedBox(
            width: width,
            child: Text(
              widget.errorText!,
              style: AppTypography.bodyMediumRegular
                  .copyWith(color: AppCodeInputStyle.errorText),
            ),
          ),
        ],
      ],
    );
  }
}

class _Digit extends StatelessWidget {
  const _Digit({required this.digit, required this.outlined});
  final String digit;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppLayout.codeDigitSize,
      height: AppLayout.codeDigitSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppCodeInputStyle.digitBackground,
        borderRadius: BorderRadius.circular(AppRadius.radius12),
        border: outlined
            ? Border.all(
                color: AppCodeInputStyle.digitBorderFocus,
                width: AppBorder.borderDefault,
              )
            : null,
      ),
      child: Text(
        digit,
        style: AppTypography.titleMediumBold
            .copyWith(color: AppCodeInputStyle.digitText),
      ),
    );
  }
}
