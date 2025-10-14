import 'dart:math';
import 'package:flutter/material.dart';
import 'package:app1920/constantes.dart' as cons;

// 1. IMPORTA TU CLASE PARA HACER LA LLAMADA A LA API
// Asegúrate de que la ruta al archivo sea correcta.
// Por ejemplo, si está en lib/utils/get_api.dart
import 'package:app1920/utils/get_api.dart';

class Principal extends StatefulWidget {
  const Principal({super.key});

  @override
  State<Principal> createState() => _PrincipalState();
}

class _PrincipalState extends State<Principal> {
  // 2. AÑADIMOS VARIABLES DE ESTADO PARA LA API
  bool _isLoading = false;      // Para saber si estamos esperando una respuesta
  String? _routeInfo;           // Para guardar el resultado (ej. "10 km, 15 min")
  String? _errorMessage;        // Para guardar un mensaje de error si algo falla

  // 3. CREAMOS LA FUNCIÓN QUE LLAMA A LA API
  Future<void> _fetchRoute() async {
    // Ponemos la UI en modo "cargando"
    setState(() {
      _isLoading = true;
      _routeInfo = null;
      _errorMessage = null;
    });

    try {
      // Instanciamos el helper con coordenadas de ejemplo
      NetworkHelper networkHelper = NetworkHelper(
        startLat: 48.8584, startLng: 2.2945, // Torre Eiffel
        endLat: 48.8738, endLng: 2.2950,     // Arco del Triunfo
      );

      // Hacemos la llamada y esperamos la respuesta
      var data = await networkHelper.getData();

      if (data != null) {
        // Procesamos la respuesta para obtener los datos que nos interesan
        final summary = data['features'][0]['properties']['summary'];
        final double distance = summary['distance'];
        final double duration = summary['duration'];

        final String distanceKm = (distance / 1000).toStringAsFixed(2);
        final String durationMin = (duration / 60).toStringAsFixed(0);

        // Guardamos el resultado en nuestra variable de estado
        setState(() {
          _routeInfo = 'Distancia: $distanceKm km\nDuración: $durationMin min';
        });
      } else {
        setState(() {
          _errorMessage = 'Error: No se recibieron datos.';
        });
      }
    } catch (e) {
      // Si ocurre un error (ej. sin internet), lo guardamos
      setState(() {
        _errorMessage = 'Ocurrió una excepción: $e';
      });
    } finally {
      // Al final, sea cual sea el resultado, dejamos de cargar
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Fila 1: Haremos que la primera caja sea nuestro botón de API
          Expanded(
            flex: 2,
            child: Row(
              children: [
                // CAJA INTERACTIVA CON LA API
                _buildApiBox(),
                _buildColorBox(color: cons.azul3),
                _buildColorBox(color: cons.azul1),
                _buildColorBox(color: cons.gris),
              ],
            ),
          ),
          // Fila 2
          Expanded(
            flex: 2,
            child: Row(
              children: [
                _buildColorBox(color: cons.azul1),
                _buildColorBox(color: cons.azul2),
                _buildColorBox(color: cons.negro),
                _buildColorBox(color: cons.azul1),
              ],
            ),
          ),
          // Aquí puedes seguir añadiendo el resto de tus filas...
        ],
      ),
    );
  }

  /// Widget que construye la caja que interactúa con la API.
  Widget _buildApiBox() {
    return Expanded(
      flex: 3,
      child: InkWell(
        onTap: _isLoading ? null : _fetchRoute, // Deshabilita el botón mientras carga
        child: Container(
          color: cons.azul1, // Un color base para esta caja
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: _buildApiBoxContent(), // El contenido cambiará según el estado
          ),
        ),
      ),
    );
  }

  /// Decide qué mostrar dentro de la caja de la API.
  Widget _buildApiBoxContent() {
    if (_isLoading) {
      return const CircularProgressIndicator(color: Colors.white);
    }
    if (_errorMessage != null) {
      return Text(
        _errorMessage!,
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
      );
    }
    if (_routeInfo != null) {
      return Text(
        _routeInfo!,
        textAlign: TextAlign.center,
        style: const TextStyle(
            color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
      );
    }
    // Estado inicial
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.route, color: Colors.white, size: 30),
        SizedBox(height: 8),
        Text(
          'Toca para\ncalcular ruta',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white),
        ),
      ],
    );
  }

  /// Un widget reutilizable para las cajas de colores simples.
  Widget _buildColorBox({required Color color}) {
    return Expanded(
      flex: 3,
      child: Container(color: color),
    );
  }

  /// Tu función de color aleatorio (ya no se usa aquí, pero se puede conservar).
  Color randomColor() {
    final Random random = Random();
    return Color(0xFF000000 + random.nextInt(0xFFFFFF));
  }
}