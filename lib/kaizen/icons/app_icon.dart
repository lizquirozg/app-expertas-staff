import 'package:flutter/widgets.dart';

/// Ícono de Kaizen. Puede venir de dos lugares:
/// - Phosphor (fuente de íconos): [AppIconSource.phosphor].
/// - Íconos propios de Salevale (categoría "Salevale" en Figma), que no
///   existen en Phosphor: [AppIconSource.asset], como imagen que se pinta
///   del color que se le pida.
class AppIconSource {
  const AppIconSource.phosphor(IconData this.iconData) : asset = null;
  const AppIconSource.asset(String this.asset) : iconData = null;

  final IconData? iconData;
  final String? asset;
}

/// Íconos propios de Salevale (exportados de Figma, en assets/icons).
class AppSalevaleIcons {
  AppSalevaleIcons._();

  /// face-id (Figma, categoría Salevale).
  static const AppIconSource faceId =
      AppIconSource.asset('assets/icons/face_id.png');
}

/// Pinta un [AppIconSource] con el tamaño y color indicados.
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.source, {
    super.key,
    required this.size,
    required this.color,
  });

  final AppIconSource source;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final iconData = source.iconData;
    if (iconData != null) {
      return Icon(iconData, size: size, color: color);
    }
    return Image.asset(
      source.asset!,
      width: size,
      height: size,
      color: color,
      colorBlendMode: BlendMode.srcIn,
      excludeFromSemantics: true,
    );
  }
}
