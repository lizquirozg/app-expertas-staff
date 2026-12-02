import '../../kaizen/kaizen.dart';

/// Medidas del marco y del panel de App Expertas Staff.
///
/// No son parte de la app de las Expertas ni de Kaizen: solo arman la
/// vista de computadora (panel + marco de celular) y la de celular (barra
/// superior + hoja). Se basan en tokens de Kaizen cuando existe uno.
class StaffShellStyle {
  StaffShellStyle._();

  /// A partir de este ancho se muestra panel + marco de celular.
  static const double anchoComputadora = 960;

  static const double anchoPanel = 380;

  /// Ancho máximo de las opciones del selector inicial de perfil.
  static const double anchoSelector = 480;

  /// Grosor del marco del celular.
  static const double bisel = AppSpacing.space12;

  /// Radio exterior del marco y radio de la pantalla.
  static const double radioMarco = AppSpacing.space40 + AppSpacing.space12;
  static const double radioPantalla = AppSpacing.space40;

  /// Alto de la barra superior en celular.
  static const double altoBarraCelular = AppSpacing.space40;

  /// Alto máximo de la hoja en celular (proporción del alto de pantalla).
  static const double altoHoja = 0.85;

  /// Opacidad del fondo oscuro detrás de la hoja.
  static const double opacidadFondoHoja = 0.5;
}
