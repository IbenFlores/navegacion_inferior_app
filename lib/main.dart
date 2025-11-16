import 'package:flutter/material.dart';

// Importamos la clase de strings
import 'package:navegacion_inferior_app/constants/app_strings.dart';

// Importamos las 4 pantallas
import 'package:navegacion_inferior_app/screens/home_screen.dart';
import 'package:navegacion_inferior_app/screens/users_screen.dart';
import 'package:navegacion_inferior_app/screens/settings_screen.dart';
import 'package:navegacion_inferior_app/screens/profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Navegación App',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const MyHomePage(),
    );
  }
}

// Este es el Widget principal que maneja la navegación
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Variable de estado para el índice seleccionado
  int _selectedIndex = 0;

  // Lista de widgets para mostrar
  // Ahora usamos nuestras pantallas importadas
  static const List<Widget> _pages = <Widget>[
    HomeScreen(),
    UsersScreen(),
    SettingsScreen(),
    ProfileScreen(), // Actividad 1: Agregada
  ];

  // Función para cambiar el índice
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.appTitle)),
      // El body cambia según el índice seleccionado
      body: Center(child: _pages.elementAt(_selectedIndex)),
      // Esta es la barra de navegación inferior
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: AppStrings.tabHome,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: AppStrings.tabUsers,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: AppStrings.tabSettings,
          ),
          // Actividad 1: Agregado el cuarto tab
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: AppStrings.tabProfile,
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        // Añadido para que se vean bien 4+ items
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
      ),
    );
  }
}
