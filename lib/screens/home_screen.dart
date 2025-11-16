import 'package:flutter/material.dart';
import 'package:navegacion_inferior_app/constants/app_strings.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(AppStrings.tabHome, style: TextStyle(fontSize: 24)),
    );
  }
}
