// lib/main.dart

import 'package:app1920/principal.dart'; // 1. IMPORTAMOS LA PANTALLA PRINCIPAL
import 'package:app1920/sqlite.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

// Es probable que tu dbHelper esté definido en sqlite.dart, así que lo importamos
// y nos aseguramos de que sea accesible globalmente.

Future<void> main() async {
  // Asegura que los bindings de Flutter estén listos antes de ejecutar código nativo.
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa la base de datos antes de que la app comience.
  await dbHelper.init();

  // Esta línea no es necesaria aquí a menos que uses 'dir' para algo más.
  // final dir = await getApplicationDocumentsDirectory();

  runApp(const MyApp());
}

// RECOMENDACIÓN: MyApp puede ser un StatelessWidget, ya que no gestiona
// ningún estado que cambie con el tiempo. Es un poco más eficiente.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false, // Opcional: para quitar el banner de "DEBUG"
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // 2. ESTABLECEMOS Principal COMO LA PANTALLA DE INICIO
      home: const Principal(),
    );
  }
}