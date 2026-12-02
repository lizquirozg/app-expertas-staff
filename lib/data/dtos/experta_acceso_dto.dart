/// Datos de la Experta para los flujos de acceso.
///
/// Escrito a mano como los DTOs de front: propiedades en español que leen
/// llaves del API en inglés, con valores vacíos por defecto. Las llaves de
/// `access` y `devices` son una propuesta: no hay API de referencia todavía.
class ExpertaAccesoDto {
  ExpertaAccesoDto({
    this.numeroExperta = '',
    this.nombre = '',
    this.apellidos = '',
    this.fechaNacimiento = '',
    this.celular = '',
    this.contrasena = '',
    this.contrasenasAnteriores = const [],
    this.codigoVerificacion = '',
    this.celularRegistrado = const DispositivoDto(),
    this.celularActual = const DispositivoDto(),
  });

  final String numeroExperta;
  final String nombre;
  final String apellidos;

  /// DD/MM/AAAA
  final String fechaNacimiento;

  /// 10 dígitos, sin espacios.
  final String celular;
  final String contrasena;
  final List<String> contrasenasAnteriores;
  final String codigoVerificacion;
  final DispositivoDto celularRegistrado;
  final DispositivoDto celularActual;

  /// Lee la respuesta completa del API: `{ status, msn, result }`.
  factory ExpertaAccesoDto.fromResponse(Map<String, dynamic> json) {
    final result = json['result'];
    if (result is! Map<String, dynamic>) return ExpertaAccesoDto();
    return ExpertaAccesoDto.fromJson(result);
  }

  factory ExpertaAccesoDto.fromJson(Map<String, dynamic> json) {
    final distributor = _map(json['distributor']);
    final access = _map(json['access']);
    final devices = _map(json['devices']);
    return ExpertaAccesoDto(
      numeroExperta: _string(distributor['number']),
      nombre: _string(distributor['name']),
      apellidos: _string(distributor['lastName']),
      fechaNacimiento: _string(distributor['birthDate']),
      celular: _string(distributor['cellphone']),
      contrasena: _string(access['password']),
      contrasenasAnteriores: (access['passwordHistory'] is List)
          ? (access['passwordHistory'] as List).map(_string).toList()
          : const [],
      codigoVerificacion: _string(access['verificationCode']),
      celularRegistrado: DispositivoDto.fromJson(_map(devices['registered'])),
      celularActual: DispositivoDto.fromJson(_map(devices['current'])),
    );
  }

  // Equivalentes temporales de StringHelper / DefaultHelper de front.
  static Map<String, dynamic> _map(Object? value) =>
      value is Map<String, dynamic> ? value : const {};

  static String _string(Object? value) => value == null ? '' : '$value';
}

class DispositivoDto {
  const DispositivoDto({
    this.modelo = '',
    this.ultimoAcceso = '',
    this.ciudad = '',
  });

  final String modelo;
  final String ultimoAcceso;
  final String ciudad;

  factory DispositivoDto.fromJson(Map<String, dynamic> json) => DispositivoDto(
        modelo: json['model'] == null ? '' : '${json['model']}',
        ultimoAcceso: json['lastAccess'] == null ? '' : '${json['lastAccess']}',
        ciudad: json['city'] == null ? '' : '${json['city']}',
      );
}
