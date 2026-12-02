import 'package:get/get.dart';

import '../../data/dtos/experta_acceso_dto.dart';
import '../../data/reglas_escenarios.dart';
import '../routes/app_routes.dart';

/// Desde qué área entra la persona. Cambia lo que se ve en el panel:
/// - Tecnología y Productos: todo (escenarios, ajuste a mano, componentes).
/// - Operación: versión y escenarios guardados, sin herramientas técnicas.
enum PerfilStaff { tecnologiaProductos, operacion }

/// Estado de App Expertas Staff: versión, escenario elegido, variables y
/// lo que pasa durante la sesión simulada (contraseña, intentos, bloqueos).
///
/// Todo vive en memoria: si se recarga la página, vuelve al escenario
/// inicial. No hay backend.
class StaffController extends GetxController {
  StaffController({required this.reglas, required this.experta});

  static StaffController get to => Get.find<StaffController>();

  final ReglasEscenarios reglas;
  final ExpertaAccesoDto experta;

  /// Versión de la app que se está viendo. Hoy solo existe la actual.
  static const String versionActual = '1.12.1';
  static const String etiquetaVersionActual =
      'Versión actual (v$versionActual)';

  /// Reglas de los flujos (tomadas de las tablas "Reglas y textos").
  static const int intentosPermitidos = 5;
  static const Duration duracionBloqueo = Duration(minutes: 20);

  final escenarioId = RxnString();
  final variables = <String, String>{}.obs;

  /// Hoja de ajustes en celular (abierta o cerrada).
  final hojaAbierta = false.obs;

  /// Perfil elegido en el selector inicial. Null = todavía no elige.
  /// Vive en memoria: al recargar la página se vuelve a preguntar.
  final perfil = Rxn<PerfilStaff>();

  /// Guarda el perfil y arranca el escenario desde su primera pantalla.
  void elegirPerfil(PerfilStaff p) {
    perfil.value = p;
    final visibles = escenariosVisibles;
    final actual = escenario;
    if (visibles.isNotEmpty && (actual == null || !visibles.contains(actual))) {
      // El escenario que estaba elegido no es de esta área: se usa el
      // primero de su lista.
      escenarioId.value = visibles.first.id;
      variables.assignAll(
        {...reglas.valoresPorDefecto, ...visibles.first.variables},
      );
    }
    reiniciar();
  }

  /// Escenarios guardados que ve el área elegida.
  List<EscenarioGuardado> get escenariosVisibles {
    final clave =
        perfil.value == PerfilStaff.operacion ? 'operacion' : 'tecnologia';
    return reglas.escenarios.where((e) => e.perfiles.contains(clave)).toList();
  }

  static String nombrePerfil(PerfilStaff p) => p == PerfilStaff.operacion
      ? 'Operación'
      : 'Tecnología y Productos';

  // ---- Sesión simulada ----
  final contrasena = ''.obs;
  final List<String> historialContrasenas = [];
  bool cuentaActiva = true;
  String celularEstado = 'primera_vez';
  bool fallaEnvioCodigo = false;

  /// Celular que escribió la Experta en el flujo en curso (10 dígitos).
  String celularCapturado = '';

  int intentosLogin = 0;
  DateTime? bloqueoLoginHasta;
  int intentosActivacion = 0;
  DateTime? bloqueoActivacionHasta;
  int intentosOlvide = 0;
  DateTime? bloqueoOlvideHasta;

  @override
  void onInit() {
    super.onInit();
    if (reglas.escenarios.isNotEmpty) {
      final primero = reglas.escenarios.first;
      escenarioId.value = primero.id;
      variables.assignAll({...reglas.valoresPorDefecto, ...primero.variables});
    } else {
      variables.assignAll(reglas.valoresPorDefecto);
    }
    _reiniciarSesion();
  }

  EscenarioGuardado? get escenario {
    final id = escenarioId.value;
    if (id == null) return null;
    for (final e in reglas.escenarios) {
      if (e.id == id) return e;
    }
    return null;
  }

  String get etiquetaEscenario => escenario?.nombre ?? 'Ajuste a mano';

  void elegirEscenario(EscenarioGuardado e) {
    escenarioId.value = e.id;
    variables.assignAll({...reglas.valoresPorDefecto, ...e.variables});
    reiniciar();
  }

  /// Cambia una variable a mano. Si la combinación no existe, no cambia
  /// nada y regresa el motivo para mostrarlo en el panel.
  String? cambiarVariable(String id, String valor) {
    final nuevas = Map<String, String>.from(variables)..[id] = valor;
    final motivo = reglas.motivoNoValida(nuevas);
    if (motivo != null) return motivo;
    escenarioId.value = null;
    variables.assignAll(nuevas);
    reiniciar();
    return null;
  }

  /// Vuelve a empezar el escenario actual desde su primera pantalla.
  void reiniciar() {
    _reiniciarSesion();
    hojaAbierta.value = false;
    Get.offAllNamed(escenario?.inicio ?? AppRoutes.splash);
  }

  void _reiniciarSesion() {
    cuentaActiva = variables['cuenta'] != 'sin_activar';
    celularEstado = variables['celular'] ?? 'primera_vez';
    fallaEnvioCodigo = variables['envio_codigo'] == 'falla';
    contrasena.value = experta.contrasena;
    historialContrasenas
      ..clear()
      ..addAll(experta.contrasenasAnteriores);
    celularCapturado = '';
    intentosLogin = 0;
    intentosActivacion = 0;
    intentosOlvide = 0;
    bloqueoActivacionHasta = null;
    bloqueoOlvideHasta = null;
    // "Le faltan 19 minutos", como en la pantalla de Figma.
    bloqueoLoginHasta = variables['bloqueo_login'] == 'bloqueada'
        ? DateTime.now().add(const Duration(minutes: 19))
        : null;
  }

  // ---- Reglas de la sesión ----

  /// Minutos que faltan de un bloqueo (redondeado hacia arriba); 0 si ya
  /// terminó o no hay bloqueo.
  static int minutosRestantes(DateTime? hasta) {
    if (hasta == null) return 0;
    final segundos = hasta.difference(DateTime.now()).inSeconds;
    if (segundos <= 0) return 0;
    return (segundos / 60).ceil();
  }

  bool get loginBloqueado => minutosRestantes(bloqueoLoginHasta) > 0;
  bool get activacionBloqueada => minutosRestantes(bloqueoActivacionHasta) > 0;
  bool get olvideBloqueado => minutosRestantes(bloqueoOlvideHasta) > 0;

  bool datosIdentidadCorrectos(String numero, String fecha) =>
      numero == experta.numeroExperta && fecha == experta.fechaNacimiento;

  bool codigoCorrecto(String codigo) => codigo == experta.codigoVerificacion;

  bool contrasenaIncluyeNombre(String valor) =>
      _sinAcentos(valor).contains(_sinAcentos(experta.nombre));

  bool contrasenaYaUsada(String valor) =>
      valor == contrasena.value || historialContrasenas.contains(valor);

  void guardarContrasena(String nueva) {
    if (contrasena.value.isNotEmpty) {
      historialContrasenas.add(contrasena.value);
    }
    contrasena.value = nueva;
  }

  /// Se llama cuando la Experta entra a la app. A partir del siguiente
  /// inicio de sesión ya ve biométricos en este celular.
  void sesionIniciada() {
    cuentaActiva = true;
    intentosLogin = 0;
    bloqueoLoginHasta = null;
    celularEstado = 'biometricos';
  }

  static String _sinAcentos(String s) {
    const de = 'áéíóúüñÁÉÍÓÚÜÑ';
    const a = 'aeiouunAEIOUUN';
    final buffer = StringBuffer();
    for (final ch in s.split('')) {
      final i = de.indexOf(ch);
      buffer.write(i >= 0 ? a[i] : ch);
    }
    return buffer.toString().toLowerCase();
  }

  /// Datos que se muestran en el panel para probar los flujos.
  List<MapEntry<String, String>> get datosDePrueba => [
        MapEntry('Celular', formatearCelular(experta.celular)),
        MapEntry('Contraseña', contrasena.value),
        MapEntry('Código del SMS', experta.codigoVerificacion),
        MapEntry('Número de Experta', experta.numeroExperta),
        MapEntry('Fecha de nacimiento', experta.fechaNacimiento),
      ];

  /// 6671123156 → 6671 12 31 56
  static String formatearCelular(String digitos) {
    final d = digitos.replaceAll(RegExp(r'\D'), '');
    final partes = <String>[];
    var i = 0;
    for (final largo in const [4, 2, 2, 2]) {
      if (i >= d.length) break;
      final fin = (i + largo) > d.length ? d.length : i + largo;
      partes.add(d.substring(i, fin));
      i = fin;
    }
    return partes.join(' ');
  }
}
