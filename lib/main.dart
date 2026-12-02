import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app/staff/staff_controller.dart';
import 'app/staff_app.dart';
import 'data/mock_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Datos ficticios y reglas de los escenarios (lib/mock_data).
  final repositorio = MockRepository();
  final reglas = await repositorio.cargarReglas();
  final experta = await repositorio.cargarExperta();
  Get.put(StaffController(reglas: reglas, experta: experta), permanent: true);

  runApp(const StaffApp());
}
