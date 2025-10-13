// Importa tus paquetes existentes...
import 'package:flutter/material.dart';

// 1. AÑADE LA IMPORTACIÓN DE TU NUEVA PANTALLA
import 'principal.dart';

// El resto de tus importaciones y la función main() se quedan igual
// ...

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Puedes comentar o eliminar las inicializaciones de la base de datos si no las necesitas
  // await dbHelper.init(); 
  // final dir = await getApplicationDocumentsDirectory();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // 2. CAMBIA ESTA LÍNEA
      home: const PantallaPrincipal(), // Antes era: home: SQLite()
    );
  }
}