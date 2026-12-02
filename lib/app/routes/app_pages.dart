import 'package:get/get.dart';

import '../../features/cambio_dispositivo/presentation/otro_celular_screen.dart';
import '../../features/cambio_dispositivo/presentation/todo_listo_screen.dart';
import '../../features/compartido/presentation/confirma_identidad_screen.dart';
import '../../features/compartido/presentation/contrasena_screen.dart';
import '../../features/compartido/presentation/verificacion_screen.dart';
import '../../features/inicio/presentation/bienvenida_screen.dart';
import '../../features/inicio/presentation/fin_del_flujo_screen.dart';
import '../../features/inicio/presentation/hola_screen.dart';
import '../../features/inicio/presentation/splash_screen.dart';
import '../../features/login/presentation/login_screen.dart';
import '../../features/olvide_contrasena/presentation/contrasena_actualizada_screen.dart';
import '../../features/olvide_contrasena/presentation/olvide_celular_screen.dart';
import '../../features/primer_acceso/presentation/app_activa_screen.dart';
import '../../features/primer_acceso/presentation/celular_screen.dart';
import '../../kaizen/components/catalogo_componentes_screen.dart';
import 'app_routes.dart';

/// Pantallas de cada ruta. La navegación la deciden las pantallas (front
/// lo hace en controladores de GetX; aquí son pantallas simples).
class AppPages {
  AppPages._();

  /// Duración del contador para reenviar el código, según la tabla de
  /// reglas de cada flujo (por definir en el Master).
  static const int _reenvioPrimerAcceso = 25;
  static const int _reenvioOlvide = 30;
  static const int _reenvioCambio = 25;

  static void _aBienvenida() => Get.offAllNamed(AppRoutes.bienvenida);
  static void _aLogin() => Get.offAllNamed(AppRoutes.login);
  static void _regresar() => Get.back<void>();

  static final List<GetPage<dynamic>> pages = [
    // Inicio
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.bienvenida, page: () => const BienvenidaScreen()),
    GetPage(name: AppRoutes.hola, page: () => const HolaScreen()),
    GetPage(name: AppRoutes.finDelFlujo, page: () => const FinDelFlujoScreen()),

    // A · Primer acceso
    GetPage(
      name: AppRoutes.primerAccesoCelular,
      page: () => const PrimerAccesoCelularScreen(),
    ),
    GetPage(
      name: AppRoutes.primerAccesoVerificacion,
      page: () => VerificacionScreen(
        pasoActual: 2,
        segundosReenvio: _reenvioPrimerAcceso,
        onRegresar: _regresar,
        onCerrar: _aBienvenida,
        onVerificado: () => Get.toNamed(AppRoutes.primerAccesoConfirma),
      ),
    ),
    GetPage(
      name: AppRoutes.primerAccesoConfirma,
      page: () => ConfirmaIdentidadScreen(
        modo: ModoIdentidad.primerAcceso,
        onRegresar: _regresar,
        onCerrar: _aBienvenida,
        onBloqueo: _aBienvenida,
        onCorrecto: () => Get.toNamed(AppRoutes.primerAccesoContrasena),
      ),
    ),
    GetPage(
      name: AppRoutes.primerAccesoContrasena,
      page: () => ContrasenaScreen(
        pasoActual: 4,
        titulo: 'Crea tu contraseña',
        textoReglaLetraNumero: 'Al menos una letra y un número.',
        textoBoton: 'Crear contraseña',
        onRegresar: _regresar,
        onCerrar: _aBienvenida,
        onGuardada: () => Get.offAllNamed(AppRoutes.primerAccesoActiva),
      ),
    ),
    GetPage(
      name: AppRoutes.primerAccesoActiva,
      page: () => const AppActivaScreen(),
    ),

    // D · Login y validaciones
    GetPage(name: AppRoutes.login, page: () => const LoginScreen()),

    // E · Olvidé mi contraseña
    GetPage(
      name: AppRoutes.olvideCelular,
      page: () => const OlvideCelularScreen(),
    ),
    GetPage(
      name: AppRoutes.olvideVerificacion,
      page: () => VerificacionScreen(
        segundosReenvio: _reenvioOlvide,
        avisoCodigoEnviado: true,
        onRegresar: _regresar,
        onCerrar: _aLogin,
        onVerificado: () => Get.toNamed(AppRoutes.olvideConfirma),
      ),
    ),
    GetPage(
      name: AppRoutes.olvideConfirma,
      page: () => ConfirmaIdentidadScreen(
        modo: ModoIdentidad.olvideContrasena,
        onRegresar: _regresar,
        onCerrar: _aLogin,
        onBloqueo: _aLogin,
        onCorrecto: () => Get.toNamed(AppRoutes.olvideNueva),
      ),
    ),
    GetPage(
      name: AppRoutes.olvideNueva,
      page: () => ContrasenaScreen(
        titulo: 'Actualizar contraseña',
        textoReglaLetraNumero: 'Al menos un número y una letra',
        textoBoton: 'Actualizar contraseña',
        onRegresar: _regresar,
        onCerrar: _aLogin,
        onGuardada: () => Get.offAllNamed(AppRoutes.olvideActualizada),
      ),
    ),
    GetPage(
      name: AppRoutes.olvideActualizada,
      page: () => const ContrasenaActualizadaScreen(),
    ),

    // F · Cambio de dispositivo
    GetPage(name: AppRoutes.cambioAviso, page: () => const OtroCelularScreen()),
    GetPage(
      name: AppRoutes.cambioVerificacion,
      page: () => VerificacionScreen(
        segundosReenvio: _reenvioCambio,
        onRegresar: _regresar,
        onCerrar: _aLogin,
        onVerificado: () => Get.toNamed(AppRoutes.cambioConfirma),
      ),
    ),
    GetPage(
      name: AppRoutes.cambioConfirma,
      page: () => ConfirmaIdentidadScreen(
        modo: ModoIdentidad.cambioDispositivo,
        onRegresar: _regresar,
        onCerrar: _aLogin,
        onBloqueo: _aLogin,
        onCorrecto: () => Get.offAllNamed(AppRoutes.cambioListo),
      ),
    ),
    GetPage(name: AppRoutes.cambioListo, page: () => const TodoListoScreen()),

    // App Expertas Staff
    GetPage(
      name: AppRoutes.componentes,
      page: () => const CatalogoComponentesScreen(),
    ),
  ];
}
