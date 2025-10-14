// lib/main.dart
import 'package:flutter/material.dart';
// Importa la pantalla que controla la navegación principal
import 'package:app1920/screens/main/main_screen.dart'; // Asegúrate que la ruta sea correcta

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi Aplicación',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple, // Color principal para la app
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      debugShowCheckedModeBanner: false, // Opcional: para quitar la cinta de "Debug"
      // La pantalla de inicio de tu aplicación ahora es MainScreen,
      // que contiene la barra de navegación y gestiona las otras pantallas.
      home: const MainScreen(),
    );
  }
}