import 'package:flutter/material.dart';
import 'package:navegacion_inferior_app/constants/app_strings.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(AppStrings.tabUsers, style: TextStyle(fontSize: 24)),
    );
  }
}
