// lib/screens/main/main_screen.dart
import 'package:flutter/material.dart';

// 1. Importa tus constantes
import 'package:app1920/constantes.dart' as cons;

// Importa tus pantallas
import 'package:app1920/screens/home/home_screen.dart';
import 'package:app1920/screens/community/community_screen.dart';
import 'package:app1920/screens/minerva/minerva_screen.dart';
import 'package:app1920/screens/rest/rest_screen.dart';
import 'package:app1920/screens/account/account_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    CommunityScreen(),
    MinervaScreen(),
    RestScreen(),   // <-- Índice 3
    AccountScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // --- LÓGICA DINÁMICA ---
    // 2. Decide los colores basados en la pestaña seleccionada
    bool isRestScreenActive = _selectedIndex == 3;

    final Color navBarColor = isRestScreenActive ? cons.azulOscuroNav : cons.blanco;
    final Color selectedItemColor = isRestScreenActive ? cons.blanco : cons.azPrim;
    final Color unselectedItemColor = isRestScreenActive ? cons.gris : Colors.grey;

    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        // 3. Los items ya NO pueden ser 'const' porque uno de ellos cambia
        items: <BottomNavigationBarItem>[
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: 'Home',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Community',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.auto_awesome),
            label: 'Minerva',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.nightlight_round),
            label: 'Rest',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: 'Account',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,

        // 5. Usa las variables de color dinámicas
        backgroundColor: navBarColor,
        selectedItemColor: selectedItemColor,
        unselectedItemColor: unselectedItemColor,

        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}