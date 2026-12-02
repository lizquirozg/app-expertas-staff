/// Medidas fijas de la anatomía de pantallas y componentes de Kaizen 4.0.
class AppLayout {
  AppLayout._();

  /// Pantalla base de diseño (igual que producción).
  static const double screenWidth = 390;
  static const double screenHeight = 844;

  /// Alto del Top bar del Sheets.
  static const double topBarHeight = 92;

  /// Alto de botones y campos de texto.
  static const double controlHeight = 48;

  /// Casilla del Code input.
  static const double codeDigitSize = 50;

  /// Alto del renglón de celular (Device row).
  static const double deviceRowHeight = 60;

  /// Alto del componente Steps.
  static const double stepsHeight = 48;

  /// Ancho del logo de Salevale en las pantallas.
  static const double logoWidth = 165;

  /// Espacio arriba del logo en bienvenida y login. En Figma es
  /// pt-[100px] sin variable: pendiente de token.
  static const double onboardingTopPadding = 100;

  /// Ancho del texto del título de bienvenida.
  static const double welcomeTitleWidth = 302;
}
