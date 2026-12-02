/// Rutas de la app. En web se ven después del # en la URL
/// (por ejemplo, `/#/primer-acceso/celular`).
class AppRoutes {
  AppRoutes._();

  // Inicio
  static const splash = '/';
  static const bienvenida = '/bienvenida';
  static const hola = '/hola';
  static const finDelFlujo = '/fin';

  // A · Primer acceso
  static const primerAccesoCelular = '/primer-acceso/celular';
  static const primerAccesoVerificacion = '/primer-acceso/verificacion';
  static const primerAccesoConfirma = '/primer-acceso/confirma-que-eres-tu';
  static const primerAccesoContrasena = '/primer-acceso/crea-tu-contrasena';
  static const primerAccesoActiva = '/primer-acceso/app-activa';

  // D · Login y validaciones
  static const login = '/login';

  // E · Olvidé mi contraseña
  static const olvideCelular = '/olvide-contrasena/celular';
  static const olvideVerificacion = '/olvide-contrasena/verificacion';
  static const olvideConfirma = '/olvide-contrasena/confirma-que-eres-tu';
  static const olvideNueva = '/olvide-contrasena/nueva-contrasena';
  static const olvideActualizada = '/olvide-contrasena/actualizada';

  // F · Cambio de dispositivo
  static const cambioAviso = '/cambio-de-celular/aviso';
  static const cambioVerificacion = '/cambio-de-celular/verificacion';
  static const cambioConfirma = '/cambio-de-celular/confirma-que-eres-tu';
  static const cambioListo = '/cambio-de-celular/todo-listo';

  // App Expertas Staff
  static const componentes = '/componentes';
}
