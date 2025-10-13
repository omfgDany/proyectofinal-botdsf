import 'package:flutter/material.dart';

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  // 1. VARIABLE DE ESTADO: El "cerebro" que recuerda qué pestaña está activa.
  // Empieza en 0, que corresponde al primer ítem (Home).
  int _selectedIndex = 0;

  // 2. LISTA DE PANTALLAS: Una lista de los widgets que queremos mostrar.
  // El orden aquí debe coincidir con el orden de los iconos en la barra.
  static const List<Widget> _widgetOptions = <Widget>[
    PaginaHome(), // Índice 0
    PaginaBuscar(), // Índice 1
    PaginaAgregar(), // Índice 2
    PaginaNotificaciones(), // Índice 3
    PaginaPerfil(), // Índice 4
  ];

  // 3. MÉTODO DE ACTUALIZACIÓN: Esta función se llama cuando el usuario toca un ícono.
  void _onItemTapped(int index) {
    // setState() es la función clave que le dice a Flutter que el estado ha cambiado
    // y que necesita volver a dibujar la pantalla.
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // 4. CUERPO DINÁMICO: El cuerpo de la pantalla ahora muestra el widget
      // de nuestra lista que corresponde al índice seleccionado.
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      // 5. LA BARRA DE NAVEGACIÓN INFERIOR
      bottomNavigationBar: BottomNavigationBar(
        // Los ítems de la barra (iconos y textos).
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Buscar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box_outlined),
            label: 'Agregar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Alertas',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
        // --- LA PARTE MÁS IMPORTANTE ---
        currentIndex: _selectedIndex, // Le dice a la barra cuál ítem resaltar.
        onTap: _onItemTapped, // Le dice qué función ejecutar cuando se toca un ítem.

        // --- ESTILO ---
        selectedItemColor: Colors.deepPurple, // Color del ítem activo.
        unselectedItemColor: Colors.grey, // Color de los ítems inactivos.
        showUnselectedLabels: true, // Muestra los labels de los ítems inactivos.
        type: BottomNavigationBarType.fixed, // Asegura que todos los ítems sean visibles y no se muevan.
      ),
    );
  }
}

// (Tu clase PantallaPrincipal se queda igual que en el último código que me pasaste)
// ...

// REEMPLAZA ESTA CLASE EN TU ARCHIVO
class PaginaHome extends StatelessWidget {
  const PaginaHome({super.key});

  @override
  Widget build(BuildContext context) {
    // El ListView que antes estaba en PantallaPrincipal ahora está aquí.
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        // Y llamamos a los métodos que construyen la UI desde aquí.
        _buildPrimeraFila(),
        const SizedBox(height: 16),
        _buildSegundaFila(),
        const SizedBox(height: 24),
        _buildTerceraFilaCursos(),
      ],
    );
  }

  // --- MÉTODOS DE CONSTRUCCIÓN DE UI MOVIDOS AQUÍ ---

  /// Construye la primera fila con dos contenedores de colores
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
            child: const Center(
              child: Text('Elemento 1', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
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
            child: const Center(
              child: Text('Elemento 2', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ),
        ),
      ],
    );
  }

  /// Construye la segunda fila con un contenedor ancho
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

  /// Construye la tercera sección con el encabezado y la lista de cursos
  Widget _buildTerceraFilaCursos() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Cursos',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: () {
                print('Botón "Más" presionado!');
              },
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
              // Si tienes la versión con imágenes, asegúrate de que este método
              // también esté aquí o que su lógica esté directamente aquí.
              // Por simplicidad, usaré la versión anterior.
              return _buildTarjetaCurso(index);
            },
          ),
        ),
      ],
    );
  }

  // Asegúrate de que este método también esté dentro de PaginaHome
  Widget _buildTarjetaCurso(int index) {
    // ... aquí va tu lógica para la tarjeta (con Stack, InkWell, imágenes, etc.)
    // Voy a poner una versión simple para el ejemplo.
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(right: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => print('Tocado el curso ${index + 1}'),
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          width: 130,
          child: Center(
            child: Text('Curso ${index + 1}'),
          ),
        ),
      ),
    );
  }
}

// Las otras clases (PaginaBuscar, PaginaAgregar, etc.) se quedan igual.
// ...


class PaginaBuscar extends StatelessWidget {
  const PaginaBuscar({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Icon(Icons.search, size: 150, color: Colors.blue));
  }
}

class PaginaAgregar extends StatelessWidget {
  const PaginaAgregar({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Icon(Icons.add_box, size: 150, color: Colors.green));
  }
}

class PaginaNotificaciones extends StatelessWidget {
  const PaginaNotificaciones({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Icon(Icons.notifications, size: 150, color: Colors.orange));
  }
}

class PaginaPerfil extends StatelessWidget {
  const PaginaPerfil({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Icon(Icons.person, size: 150, color: Colors.purple));
  }
}