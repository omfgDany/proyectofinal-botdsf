// lib/screens/account/account_screen.dart
import 'package:flutter/material.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Usaremos un color de fondo diferente para que coincida con la lógica
    // de tu main_screen.dart
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text('Mi Cuenta'),
        backgroundColor: Colors.grey[400],
      ),
      body: const Center(
        child: Text(
          'Información del Perfil y Cuenta',
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}