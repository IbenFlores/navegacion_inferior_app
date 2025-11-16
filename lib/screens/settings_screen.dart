import 'package:flutter/material.dart';
import 'package:navegacion_inferior_app/constants/app_strings.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(AppStrings.tabSettings, style: TextStyle(fontSize: 24)),
    );
  }
}
