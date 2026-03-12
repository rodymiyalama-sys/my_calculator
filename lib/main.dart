import 'package:flutter/material.dart';

// Import de l'écran principal
import 'views/calculator_screen.dart';

void main() {
  runApp(const MyApp());
}

// Widget racine de l'application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen(), // Connexion avec l’interface
    );
  }
}