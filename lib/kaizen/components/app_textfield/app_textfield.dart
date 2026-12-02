import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../constants/app_border.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_icons.dart';
import '../../constants/app_layout.dart';
import '../../constants/app_radius.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_typography.dart';
import '../../icons/app_phosphor_icons.dart';
import 'app_textfield_style.dart';

/// Text field de Kaizen. Sin etiqueta: el placeholder dice qué escribir.
///
/// - Error: borde rojo y texto de apoyo en rojo ([errorText]).
/// - Success: borde verde y palomita verde en lugar del ícono del campo.
/// - Disabled: [enabled] en false.
class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.rightIcon,
    this.onRightIconTap,
    this.rightIconLabel,
    this.supportText,
    this.errorText,
    this.showError = false,
    this.success = false,
    this.enabled = true,
    this.obscureText = false,
    this.keyboardType,
    this.inputFormatters,
    this.onChanged,
    this.onFocusChange,
    this.focusNode,
  });

  final TextEditingController controller;
  final String hint;
  final IconData? rightIcon;
  final VoidCallback? onRightIconTap;
  final String? rightIconLabel;
  final String? supportText;

  /// Texto de apoyo en rojo. Si es null pero [showError] es true, el campo
  /// se marca en error sin texto (el mensaje va en un Toast alert).
  final String? errorText;
  final bool showError;
  final bool success;
  final bool enabled;
  final bool obscureText;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final ValueChanged<bool>? onFocusChange;
  final FocusNode? focusNode;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late final FocusNode _focusNode = widget.focusNode ?? FocusNode();
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_handleFocus);
  }

  void _handleFocus() {
    if (_focused == _focusNode.hasFocus) return;
    setState(() => _focused = _focusNode.hasFocus);
    widget.onFocusChange?.call(_focused);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocus);
    if (widget.focusNode == null) _focusNode.dispose();
    super.dispose();
  }

  AppTextFieldState get _state {
    if (!widget.enabled) return AppTextFieldState.disabled;
    if (widget.errorText != null || widget.showError) {
      return AppTextFieldState.error;
    }
    if (widget.success) return AppTextFieldState.success;
    if (_focused) return AppTextFieldState.focused;
    return AppTextFieldState.normal;
  }

  @override
  Widget build(BuildContext context) {
    final state = _state;
    final textStyle = AppTypography.bodyMediumRegular
        .copyWith(color: AppTextFieldStyle.text(state));
    final support = widget.errorText ?? widget.supportText;

    Widget? icon;
    if (state == AppTextFieldState.success) {
      icon = const Icon(
        AppPhosphorIcons.checkCircle,
        size: AppIcons.sizeXs,
        color: AppColors.success600,
      );
    } else if (widget.rightIcon != null) {
      final iconWidget = Icon(
        widget.rightIcon,
        size: AppIcons.sizeXs,
        color: AppColors.txfIcon,
      );
      icon = widget.onRightIconTap == null || !widget.enabled
          ? iconWidget
          : Semantics(
              button: true,
              label: widget.rightIconLabel,
              child: InkWell(
                onTap: widget.onRightIconTap,
                customBorder: const CircleBorder(),
                child: iconWidget,
              ),
            );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          constraints:
              const BoxConstraints(minHeight: AppLayout.controlHeight),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.space16,
            vertical: AppSpacing.space12,
          ),
          decoration: BoxDecoration(
            color: AppTextFieldStyle.background(state),
            borderRadius: BorderRadius.circular(AppRadius.full),
            border: Border.all(
              color: AppTextFieldStyle.border(state),
              width: AppBorder.borderDefault,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: widget.controller,
                  focusNode: _focusNode,
                  enabled: widget.enabled,
                  obscureText: widget.obscureText,
                  obscuringCharacter: '*',
                  keyboardType: widget.keyboardType,
                  inputFormatters: widget.inputFormatters,
                  onChanged: widget.onChanged,
                  style: textStyle,
                  cursorColor: AppColors.primary400,
                  decoration: InputDecoration.collapsed(
                    hintText: widget.hint,
                    hintStyle: textStyle,
                  ),
                ),
              ),
              if (icon != null) ...[
                const SizedBox(width: AppSpacing.space8),
                icon,
              ],
            ],
          ),
        ),
        if (support != null) ...[
          const SizedBox(height: AppSpacing.space4),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: AppSpacing.space16),
            child: Text(
              support,
              style: AppTypography.captionRegular
                  .copyWith(color: AppTextFieldStyle.support(state)),
            ),
          ),
        ],
      ],
    );
  }
}
