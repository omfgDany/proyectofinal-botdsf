import 'package:app1920/utils/database.dart';
import 'package:flutter/material.dart';

class SQLite extends StatefulWidget {
  const SQLite({super.key});

  @override
  State<SQLite> createState() => _SQLiteState();
}

// La instancia del helper se puede mantener aquí
final dbHelper = DatabaseHelper();

class _SQLiteState extends State<SQLite> {
  // 1. MEJORA: Lista para guardar los datos de la BD y mostrarlos en la UI
  List<Map<String, dynamic>> _allUsers = [];

  // initState se llama una vez cuando el widget se crea.
  // Es el lugar perfecto para cargar los datos iniciales.
  @override
  void initState() {
    super.initState();
    _select(); // Carga todos los usuarios cuando la pantalla se abre
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestión de Usuarios (SQLite)'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            // 2. MEJORA: Botón de agregar con mejor texto
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text('Agregar Nuevo Usuario'),
              onPressed: () => _showUserDialog(), // Llama al diálogo para insertar
            ),
            const SizedBox(height: 16),

            // 3. MEJORA: Lista que muestra los datos de la base de datos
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
      return const Center(child: Text('No hay usuarios. ¡Agrega uno!'));
    }

    return ListView.builder(
      itemCount: _allUsers.length,
      itemBuilder: (context, index) {
        final user = _allUsers[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 4),
          child: ListTile(
            leading: CircleAvatar(child: Text(user[DatabaseHelper.columnId].toString())),
            title: Text(user[DatabaseHelper.columnName]),
            subtitle: Text('Edad: ${user[DatabaseHelper.columnAge]}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.orange),
                  onPressed: () => _showUserDialog(user: user), // Pasa el usuario para editar
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => _delete(user[DatabaseHelper.columnId]), // Pasa el ID para borrar
                ),
              ],
            ),
          ),
        );
      },
    );
  }


  // --- MÉTODOS CRUD MEJORADOS ---

  /// Muestra un diálogo para INSERTAR o ACTUALIZAR un usuario.
  /// Si [user] no es nulo, estamos en modo edición.
  void _showUserDialog({Map<String, dynamic>? user}) async {
    final nameController = TextEditingController();
    final ageController = TextEditingController();

    // Si es una edición, rellena los campos con los datos actuales
    if (user != null) {
      nameController.text = user[DatabaseHelper.columnName];
      ageController.text = user[DatabaseHelper.columnAge].toString();
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(user == null ? 'Insertar Nuevo Usuario' : 'Editar Usuario'),
          content: Column(
            mainAxisSize: MainAxisSize.min, // Evita errores de overflow
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Nombre'),
                autofocus: true,
              ),
              TextField(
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
                // 4. MEJORA: Usar tryParse para evitar que la app crashee si el texto no es un número
                final int? age = int.tryParse(ageController.text);

                if (name.isNotEmpty && age != null) {
                  if (user == null) {
                    // --- MODO INSERTAR ---
                    Map<String, dynamic> row = {
                      DatabaseHelper.columnName: name,
                      DatabaseHelper.columnAge: age,
                    };
                    final id = await dbHelper.insert(row);
                    debugPrint('Fila insertada con id: $id');
                  } else {
                    // --- MODO ACTUALIZAR ---
                    Map<String, dynamic> row = {
                      DatabaseHelper.columnId: user[DatabaseHelper.columnId],
                      DatabaseHelper.columnName: name,
                      DatabaseHelper.columnAge: age,
                    };
                    final rowsAffected = await dbHelper.update(row);
                    debugPrint('Se actualizaron $rowsAffected fila(s)');
                  }

                  // Cierra el diálogo y actualiza la lista en la pantalla
                  if (mounted) Navigator.of(context).pop();
                  _select();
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
    ); // 1. ERROR CORREGIDO: Faltaba un punto y coma aquí
  }

  /// Lee todos los usuarios de la BD y actualiza la UI
  void _select() async {
    final allRows = await dbHelper.queryAllRows();
    debugPrint('query all rows:');
    for (final row in allRows) {
      debugPrint(row.toString());
    }
    // 2. MEJORA: Usa setState para redibujar la pantalla con los nuevos datos
    setState(() {
      _allUsers = allRows;
    });
  }

  /// Elimina un usuario por su ID
  void _delete(int id) async { // 3. ERROR CORREGIDO: El método ahora recibe el ID
    // 4. MEJORA: Lógica de borrado correcta y segura
    final rowsDeleted = await dbHelper.delete(id);
    debugPrint('Se eliminaron $rowsDeleted fila(s): fila $id');
    _select(); // Actualiza la lista para reflejar la eliminación
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Usuario con ID $id eliminado.'))
    );
  }
}