import 'package:flutter/material.dart';
import 'package:navegacion_inferior_app/constants/app_strings.dart';
import 'package:navegacion_inferior_app/screens/edit_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Estado para guardar el nombre capturado
  String _nombreUsuario = AppStrings.profileDefaultName;

  // Actividad 2: Navegar a la pantalla de "Editar perfil"
  void _navigateToEditProfile() async {
    // Usamos 'await' para esperar el resultado que Navigator.pop envíe
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const EditProfileScreen()),
    );

    // Actividad 4 y 5: Actualizar el estado si recibimos datos
    if (result != null && result is String && result.isNotEmpty) {
      setState(() {
        _nombreUsuario = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            _nombreUsuario,
            style: const TextStyle(fontSize: 22),
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
          const SizedBox(height: 20),
          // Actividad 2: Botón para navegar
          ElevatedButton(
            onPressed: _navigateToEditProfile,
            child: const Text(AppStrings.editProfileButton),
          ),
        ],
      ),
    );
  }
}
