import 'package:app1920/listas.dart';
import 'package:app1920/login.dart';
import 'package:app1920/sqlite.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

import 'dependencia.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); //Inicializa los widgets

  await dbHelper.init(); // initialize the database

  final dir = await getApplicationDocumentsDirectory();

  runApp(const MyApp());
}
//Clase sin estado
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: SQLite()
    );
  }
}

