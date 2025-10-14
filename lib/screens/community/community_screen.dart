// lib/screens/community/community_screen.dart
import 'package:flutter/material.dart';

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Comunidad'),
        backgroundColor: Colors.green,
      ),
      body: const Center(
        child: Text(
          'Contenido de la Comunidad',
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}