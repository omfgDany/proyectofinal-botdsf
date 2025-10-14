// lib/screens/minerva/minerva_screen.dart
import 'package:flutter/material.dart';

class MinervaScreen extends StatelessWidget {
  const MinervaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Minerva'),
        backgroundColor: Colors.purple,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.auto_awesome, // Un ícono representativo
              size: 80,
              color: Colors.purple,
            ),
            SizedBox(height: 16),
            Text(
              'Pantalla Principal de Minerva',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}