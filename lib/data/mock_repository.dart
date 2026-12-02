import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import 'dtos/experta_acceso_dto.dart';
import 'reglas_escenarios.dart';

/// Lee los datos ficticios de `lib/mock_data`. Sin backend ni APIs.
class MockRepository {
  static const _reglas = 'lib/mock_data/reglas_accesos.json';
  static const _experta = 'lib/mock_data/experta_accesos.json';

  Future<ReglasEscenarios> cargarReglas() async {
    final raw = await rootBundle.loadString(_reglas);
    return ReglasEscenarios.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  /// Regresa la Experta tal como la entregaría el API (`status/msn/result`).
  Future<ExpertaAccesoDto> cargarExperta() async {
    final raw = await rootBundle.loadString(_experta);
    return ExpertaAccesoDto.fromResponse(
      jsonDecode(raw) as Map<String, dynamic>,
    );
  }
}
