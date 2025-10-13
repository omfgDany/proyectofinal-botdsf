import 'package:app1920/utils/database.dart';
import 'package:flutter/material.dart';
// El archivo singleton.dart ya no es necesario con este enfoque
// import 'package:app1920/utils/singleton.dart';

class SQLite extends StatefulWidget {
  const SQLite({super.key});

  @override
  State<SQLite> createState() => _SQLiteState();
}

// Mantenemos tu instancia de dbHelper tal como la tenías
final dbHelper = DatabaseHelper();

class _SQLiteState extends State<SQLite> {
  // Lista para almacenar los usuarios que se mostrarán en la pantalla
  List<Map<String, dynamic>> _allUsers = [];

  // Este método se ejecuta automáticamente cuando la pantalla se crea
  @override
  void initState() {
    super.initState();
    _query(); // Llama a _query() para cargar los datos al iniciar
  }

  // Mueve el método build() al principio para mayor claridad
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Usuarios Guardados'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Tu botón original para agregar datos
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              onPressed: () {
                _showInsertDialog(context);
              },
              label: const Text('Agregar Usuario'),
            ),
            const SizedBox(height: 20),

            // Título para la lista de usuarios
            Text(
              'Usuarios en la Base de Datos',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),

            // Widget que muestra la lista de usuarios
            Expanded(
              child: _buildUserList(),
            ),
          ],
        ),
      ),
    );
  }

  // Widget para construir la lista visual de usuarios
  Widget _buildUserList() {
    if (_allUsers.isEmpty) {
      return const Center(
        child: Text(
          'No hay usuarios guardados.\n¡Agrega uno!',
          textAlign: TextAlign.center,
        ),
      );
    }

    // ListView.builder es eficiente para mostrar listas largas
    return ListView.builder(
      itemCount: _allUsers.length,
      itemBuilder: (context, index) {
        final user = _allUsers[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 5),
          child: ListTile(
            leading: CircleAvatar(
              child: Text(user[DatabaseHelper.columnId].toString()),
            ),
            title: Text(user[DatabaseHelper.columnName]),
            subtitle: Text('Edad: ${user[DatabaseHelper.columnAge]}'),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              tooltip: 'Eliminar',
              onPressed: () {
                _delete(user[DatabaseHelper.columnId]);
              },
            ),
          ),
        );
      },
    );
  }


  // --- MÉTODOS CRUD (Crear, Leer, Actualizar, Borrar) ---
  // Todos los métodos ahora están al mismo nivel en la clase

  /// Muestra un diálogo para insertar un nuevo usuario
  void _showInsertDialog(BuildContext context) {
    // Renombramos el método para mayor claridad y lo movemos fuera de build
    final nameController = TextEditingController();
    final ageController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Insertar Nuevo Usuario'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Nombre'),
                autofocus: true,
              ),
              TextFormField(
                controller: ageController,
                decoration: const InputDecoration(labelText: 'Edad'),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () async {
                final String name = nameController.text;
                // Usamos tryParse para evitar que la app se rompa
                final int? age = int.tryParse(ageController.text);

                if (name.isNotEmpty && age != null) {
                  Map<String, dynamic> row = {
                    DatabaseHelper.columnName: name,
                    DatabaseHelper.columnAge: age,
                  };
                  final id = await dbHelper.insert(row);
                  debugPrint('Fila insertada con id: $id');
                  Navigator.of(context).pop();
                  _query(); // Actualiza la lista en la pantalla
                } else {
                  // Muestra un error si los datos son inválidos
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Por favor, ingresa datos válidos.')),
                  );
                }
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }

  /// Lee todos los usuarios de la base de datos y actualiza el estado
  void _query() async {
    final allRows = await dbHelper.queryAllRows();
    debugPrint('query all rows:');
    for (final row in allRows) {
      debugPrint(row.toString());
    }
    // Actualiza la variable _allUsers y le dice a Flutter que redibuje la pantalla
    setState(() {
      _allUsers = allRows;
    });
  }

  /// Elimina un usuario por su ID
  void _delete(int id) async {
    final rowsDeleted = await dbHelper.delete(id);
    debugPrint('Se eliminaron $rowsDeleted fila(s): fila $id');
    _query(); // Actualiza la lista para reflejar la eliminación
  }
}
