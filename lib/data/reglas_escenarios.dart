/// Modelo del archivo de reglas (`lib/mock_data/reglas_accesos.json`).
///
/// Las variables, sus valores, las combinaciones que no existen y los
/// escenarios guardados viven en el JSON. Si cambia una regla, se cambia ahí.
class ReglasEscenarios {
  ReglasEscenarios({
    required this.segmento,
    required this.variables,
    required this.combinacionesNoValidas,
    required this.escenarios,
  });

  final String segmento;
  final List<VariableEscenario> variables;
  final List<Map<String, String>> combinacionesNoValidas;
  final List<EscenarioGuardado> escenarios;

  factory ReglasEscenarios.fromJson(Map<String, dynamic> json) {
    List<dynamic> list(Object? v) => v is List ? v : const [];
    return ReglasEscenarios(
      segmento: '${json['segmento'] ?? ''}',
      variables: list(json['variables'])
          .whereType<Map<String, dynamic>>()
          .map(VariableEscenario.fromJson)
          .toList(),
      combinacionesNoValidas: list(json['combinacionesNoValidas'])
          .whereType<Map<String, dynamic>>()
          .map((m) => m.map((k, v) => MapEntry(k, '$v')))
          .toList(),
      escenarios: list(json['escenarios'])
          .whereType<Map<String, dynamic>>()
          .map(EscenarioGuardado.fromJson)
          .toList(),
    );
  }

  Map<String, String> get valoresPorDefecto => {
        for (final v in variables) v.id: v.valorPorDefecto,
      };

  /// Si la combinación no existe, regresa el motivo; si existe, null.
  String? motivoNoValida(Map<String, String> valores) {
    for (final regla in combinacionesNoValidas) {
      var coincide = true;
      regla.forEach((clave, valor) {
        if (clave == 'motivo') return;
        if (valores[clave] != valor) coincide = false;
      });
      if (coincide) return regla['motivo'] ?? 'Combinación no válida.';
    }
    return null;
  }
}

class VariableEscenario {
  VariableEscenario({
    required this.id,
    required this.nombre,
    required this.valorPorDefecto,
    required this.valores,
  });

  final String id;
  final String nombre;
  final String valorPorDefecto;
  final List<ValorVariable> valores;

  factory VariableEscenario.fromJson(Map<String, dynamic> json) {
    final valores = (json['valores'] is List ? json['valores'] as List : [])
        .whereType<Map<String, dynamic>>()
        .map((v) => ValorVariable(id: '${v['id']}', nombre: '${v['nombre']}'))
        .toList();
    return VariableEscenario(
      id: '${json['id']}',
      nombre: '${json['nombre']}',
      valorPorDefecto: '${json['default']}',
      valores: valores,
    );
  }
}

class ValorVariable {
  const ValorVariable({required this.id, required this.nombre});
  final String id;
  final String nombre;
}

class EscenarioGuardado {
  EscenarioGuardado({
    required this.id,
    required this.flujo,
    required this.nombre,
    required this.descripcion,
    required this.inicio,
    required this.variables,
    required this.perfiles,
  });

  final String id;
  final String flujo;
  final String nombre;
  final String descripcion;
  final String inicio;
  final Map<String, String> variables;

  /// Áreas que ven este escenario en el panel: "tecnologia", "operacion".
  final List<String> perfiles;

  factory EscenarioGuardado.fromJson(Map<String, dynamic> json) {
    final vars = json['variables'];
    final perfiles = json['perfiles'];
    return EscenarioGuardado(
      id: '${json['id']}',
      flujo: '${json['flujo']}',
      nombre: '${json['nombre']}',
      descripcion: '${json['descripcion'] ?? ''}',
      inicio: '${json['inicio'] ?? '/'}',
      variables: vars is Map<String, dynamic>
          ? vars.map((k, v) => MapEntry(k, '$v'))
          : const {},
      perfiles: perfiles is List
          ? perfiles.map((p) => '$p').toList()
          : const ['tecnologia'],
    );
  }
}
