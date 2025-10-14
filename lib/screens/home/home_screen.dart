// lib/screens/home/home_screen.dart
import 'package:flutter/material.dart';

// La clase se renombra de PaginaHome a HomeScreen
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // El Scaffold es importante para que la pantalla tenga una estructura base
    // como un AppBar si lo necesitas en el futuro.
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bienvenido'),
        elevation: 0, // Sin sombra para un look más limpio
        backgroundColor: Colors.white,
        foregroundColor: Colors.black, // Color del texto y los iconos del AppBar
      ),
      // El ListView que antes estaba en principal.dart ahora está aquí.
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Y llamamos a los métodos que construyen la UI desde aquí.
          _buildPrimeraFila(),
          const SizedBox(height: 16),
          _buildSegundaFila(),
          const SizedBox(height: 24),
          _buildTerceraFilaCursos(),
        ],
      ),
    );
  }

  // --- MÉTODOS DE CONSTRUCCIÓN DE UI MOVIDOS AQUÍ ---
  // (Estos son exactamente los mismos que tenías en PaginaHome)

  Widget _buildPrimeraFila() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 150,
            decoration: BoxDecoration(
              color: Colors.lightBlue[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(child: Text('Elemento 1', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Container(
            height: 150,
            decoration: BoxDecoration(
              color: Colors.yellow[200],
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(child: Text('Elemento 2', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
          ),
        ),
      ],
    );
  }

  Widget _buildSegundaFila() {
    return Container(
      height: 100,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.deepPurple[800],
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Text(
          'Anuncios Importantes',
          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  Widget _buildTerceraFilaCursos() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Cursos', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            TextButton(
              onPressed: () => print('Botón "Más" presionado!'),
              child: const Text('Más'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 10,
            itemBuilder: (context, index) {
              return _buildTarjetaCurso(index);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTarjetaCurso(int index) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(right: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => print('Tocado el curso ${index + 1}'),
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          width: 130,
          child: Center(child: Text('Curso ${index + 1}')),
        ),
      ),
    );
  }
}