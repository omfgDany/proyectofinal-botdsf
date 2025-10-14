// lib/screens/rest/rest_screen.dart
import 'package:flutter/material.dart';

// 1. Importa tus constantes
import 'package:app1920/constantes.dart' as cons;

class RestScreen extends StatelessWidget {
  const RestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 2. Aplica el color de fondo oscuro a toda la pantalla
      backgroundColor: cons.azulOscuroFondo,
      appBar: AppBar(
        // 3. Dale un color de fondo a la AppBar que combine
        backgroundColor: cons.azulOscuroNav,
        // Y asegura que el título sea blanco para que se pueda leer
        foregroundColor: cons.blanco,
        title: const Text('Descanso'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.nightlight_round,
              size: 80,
              // 4. Usa colores claros para el contenido
              color: Colors.white70,
            ),
            SizedBox(height: 16),
            Text(
              'Modo Descanso Activado',
              style: TextStyle(fontSize: 22, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
