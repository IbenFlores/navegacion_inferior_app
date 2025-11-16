import 'package:flutter/material.dart';
import 'package:navegacion_inferior_app/constants/app_strings.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  // Actividad 3: Controlador para el TextField
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Actividad 4: Función para guardar y regresar
  void _saveAndPop() {
    if (_controller.text.isNotEmpty) {
      // Se regresa el texto del controlador
      Navigator.pop(context, _controller.text);
    } else {
      // Opcional: mostrar un error si está vacío
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.editProfileTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Actividad 3: TextField para capturar el nombre
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: AppStrings.nameLabel,
              ),
              autofocus: true,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveAndPop,
              child: const Text(AppStrings.saveButton),
            ),
          ],
        ),
      ),
    );
  }
}
