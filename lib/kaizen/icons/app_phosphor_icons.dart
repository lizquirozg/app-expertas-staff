import 'package:flutter/widgets.dart';

/// Íconos Phosphor que usan las pantallas del Master 01.
///
/// Se usan los archivos de fuente oficiales de Phosphor (assets/fonts,
/// licencia MIT) para no depender de la API de un paquete que no se pudo
/// revisar desde este ambiente. Front usa `phosphoricons_flutter`; al pasar
/// el código, cada ícono se cambia por su equivalente de ese paquete.
class AppPhosphorIcons {
  AppPhosphorIcons._();

  static const String _regular = 'Phosphor';
  static const String _fill = 'PhosphorFill';

  static const IconData caretLeft = IconData(0xe138, fontFamily: _regular);
  static const IconData caretDown = IconData(0xe136, fontFamily: _regular);
  static const IconData x = IconData(0xe4f6, fontFamily: _regular);
  static const IconData calendarBlank =
      IconData(0xe10a, fontFamily: _regular);
  static const IconData eye = IconData(0xe220, fontFamily: _fill);
  static const IconData eyeSlash = IconData(0xe224, fontFamily: _fill);
  static const IconData deviceMobile = IconData(0xe1e0, fontFamily: _fill);
  static const IconData deviceMobileSlash =
      IconData(0xee46, fontFamily: _fill);
  static const IconData dotsThreeOutlineVertical =
      IconData(0xe206, fontFamily: _fill);
  static const IconData shieldCheck = IconData(0xe40c, fontFamily: _fill);
  static const IconData lock = IconData(0xe2fa, fontFamily: _fill);
  static const IconData warning = IconData(0xe4e0, fontFamily: _fill);
  static const IconData warningCircle = IconData(0xe4e2, fontFamily: _fill);
  static const IconData checkCircle = IconData(0xe184, fontFamily: _fill);
  static const IconData xCircle = IconData(0xe4f8, fontFamily: _fill);
  static const IconData info = IconData(0xe2ce, fontFamily: _fill);
  static const IconData password = IconData(0xe752, fontFamily: _fill);

  /// Kaizen usa un ícono propio "face-id" que no existe en Phosphor.
  /// Mientras se exporta, se usa ScanSmiley, el más parecido.
  static const IconData faceId = IconData(0xebb4, fontFamily: _regular);
}
