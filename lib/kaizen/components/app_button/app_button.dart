import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../constants/app_border.dart';
import '../../constants/app_radius.dart';
import '../../icons/app_icon.dart';
import 'app_button_style.dart';

export 'app_button_style.dart' show AppButtonType, AppButtonSize;

/// Button de Kaizen 4.0.
///
/// - Tipos: Primary, Primary light, Border, Success, Critic y Ghost.
/// - Tamaños: Small (32), Default (48) y Large (56). Por defecto, Default.
/// - Si [onPressed] es null, el botón se muestra en estado Disabled.
/// - [loading]: el texto y el ícono se cambian por el loader, el botón
///   conserva su ancho y no responde a toques. Ghost no tiene Loading.
/// - Lleva ícono a la izquierda O a la derecha, nunca los dos.
/// - [fullWidth] (por defecto sí): ocupa todo el ancho disponible, como en
///   la zona Actions de las pantallas.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.type = AppButtonType.primary,
    this.size = AppButtonSize.defaultSize,
    this.loading = false,
    this.fullWidth = true,
    this.leftIcon,
    this.rightIcon,
  })  : assert(
          leftIcon == null || rightIcon == null,
          'Un botón lleva ícono a la izquierda o a la derecha, no los dos.',
        ),
        assert(
          !loading || type != AppButtonType.ghost,
          'Ghost no tiene estado Loading.',
        );

  const AppButton.primary(
    this.label, {
    super.key,
    required this.onPressed,
    this.size = AppButtonSize.defaultSize,
    this.loading = false,
    this.fullWidth = true,
    this.leftIcon,
    this.rightIcon,
  })  : type = AppButtonType.primary,
        assert(leftIcon == null || rightIcon == null);

  const AppButton.primaryLight(
    this.label, {
    super.key,
    required this.onPressed,
    this.size = AppButtonSize.defaultSize,
    this.loading = false,
    this.fullWidth = true,
    this.leftIcon,
    this.rightIcon,
  })  : type = AppButtonType.primaryLight,
        assert(leftIcon == null || rightIcon == null);

  const AppButton.border(
    this.label, {
    super.key,
    required this.onPressed,
    this.size = AppButtonSize.defaultSize,
    this.loading = false,
    this.fullWidth = true,
    this.leftIcon,
    this.rightIcon,
  })  : type = AppButtonType.border,
        assert(leftIcon == null || rightIcon == null);

  const AppButton.success(
    this.label, {
    super.key,
    required this.onPressed,
    this.size = AppButtonSize.defaultSize,
    this.loading = false,
    this.fullWidth = true,
    this.leftIcon,
    this.rightIcon,
  })  : type = AppButtonType.success,
        assert(leftIcon == null || rightIcon == null);

  const AppButton.critic(
    this.label, {
    super.key,
    required this.onPressed,
    this.size = AppButtonSize.defaultSize,
    this.loading = false,
    this.fullWidth = true,
    this.leftIcon,
    this.rightIcon,
  })  : type = AppButtonType.critic,
        assert(leftIcon == null || rightIcon == null);

  const AppButton.ghost(
    this.label, {
    super.key,
    required this.onPressed,
    this.size = AppButtonSize.defaultSize,
    this.fullWidth = true,
    this.leftIcon,
    this.rightIcon,
  })  : type = AppButtonType.ghost,
        loading = false,
        assert(leftIcon == null || rightIcon == null);

  final String label;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final AppButtonSize size;
  final bool loading;
  final bool fullWidth;
  final AppIconSource? leftIcon;
  final AppIconSource? rightIcon;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    // En Figma, Disabled no tiene Loading.
    final showLoader = loading && enabled;
    final textColor = AppButtonStyle.text(type, enabled: enabled);
    final iconColor = AppButtonStyle.icon(type, enabled: enabled);
    final fill = AppButtonStyle.fill(type, enabled: enabled);
    final borderColor = AppButtonStyle.borderColor(type, enabled: enabled);
    final iconSize = AppButtonStyle.iconSize(size);
    final gap = AppButtonStyle.gap(size);
    final radius = BorderRadius.circular(AppRadius.full);

    Widget icono(AppIconSource source) =>
        AppIcon(source, size: iconSize, color: iconColor);

    // El contenido se oculta (no se quita) durante Loading para que el
    // botón conserve su ancho, como en Figma.
    final content = Row(
      mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (leftIcon != null) ...[
          icono(leftIcon!),
          SizedBox(width: gap),
        ],
        Flexible(
          child: Text(
            label,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: AppButtonStyle.textStyle(size).copyWith(color: textColor),
          ),
        ),
        if (rightIcon != null) ...[
          SizedBox(width: gap),
          icono(rightIcon!),
        ],
      ],
    );

    return Semantics(
      button: true,
      enabled: enabled && !showLoader,
      label: showLoader ? '$label, cargando' : label,
      excludeSemantics: true,
      child: Material(
        type: fill == null ? MaterialType.transparency : MaterialType.canvas,
        color: fill,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: borderColor == null
              ? BorderSide.none
              : BorderSide(color: borderColor, width: AppBorder.borderDefault),
        ),
        child: InkWell(
          onTap: showLoader ? null : onPressed,
          customBorder: RoundedRectangleBorder(borderRadius: radius),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppButtonStyle.paddingHorizontal(size),
              vertical: AppButtonStyle.paddingVertical(size),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Opacity(opacity: showLoader ? 0 : 1, child: content),
                if (showLoader)
                  _Loader(
                    size: AppButtonStyle.loaderSize(size),
                    stroke: AppButtonStyle.loaderStroke(size),
                    color: textColor,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Loader del Button: aro de 270° que gira.
class _Loader extends StatefulWidget {
  const _Loader({
    required this.size,
    required this.stroke,
    required this.color,
  });

  final double size;
  final double stroke;
  final Color color;

  @override
  State<_Loader> createState() => _LoaderState();
}

class _LoaderState extends State<_Loader> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: CustomPaint(
        size: Size.square(widget.size),
        painter: _ArcPainter(color: widget.color, stroke: widget.stroke),
      ),
    );
  }
}

class _ArcPainter extends CustomPainter {
  _ArcPainter({required this.color, required this.stroke});

  final Color color;
  final double stroke;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(
      stroke / 2,
      stroke / 2,
      size.width - stroke,
      size.height - stroke,
    );
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    canvas.drawArc(rect, 0, math.pi * 1.5, false, paint);
  }

  @override
  bool shouldRepaint(_ArcPainter old) =>
      old.color != color || old.stroke != stroke;
}
