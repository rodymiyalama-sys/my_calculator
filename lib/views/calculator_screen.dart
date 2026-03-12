import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {

  // -----------------------------
  // ÉTAT DE LA CALCULATRICE
  // -----------------------------
  String display = "0";
  double firstNumber = 0;
  String operation = "";

  // -----------------------------
  // GESTION DES BOUTONS
  // -----------------------------
  void onButtonPressed(String value) {
    setState(() {

      if (value == "C") {
        display = "0";
        firstNumber = 0;
        operation = "";
        return;
      }

      if ("+-×÷".contains(value)) {
        firstNumber = double.parse(display);
        operation = value;
        display = "0";
        return;
      }

      if (value == "=") {
        double secondNumber = double.parse(display);

        switch (operation) {
          case "+": display = (firstNumber + secondNumber).toString(); break;
          case "-": display = (firstNumber - secondNumber).toString(); break;
          case "×": display = (firstNumber * secondNumber).toString(); break;
          case "÷": display = (secondNumber == 0)
              ? "Erreur"
              : (firstNumber / secondNumber).toString();
        }
        return;
      }

      // Chiffres
      display = display == "0" ? value : display + value;
    });
  }

  // -----------------------------
  // BOUTON RÉUTILISABLE
  // -----------------------------
  Widget calcButton(String text, {Color color = Colors.grey}) {
    return GestureDetector(
      onTap: () => onButtonPressed(text),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: const TextStyle(fontSize: 26, color: Colors.white),
        ),
      ),
    );
  }

  // -----------------------------
  // INTERFACE
  // -----------------------------
  @override
  Widget build(BuildContext context) {

    final buttons = [
      "7", "8", "9", "÷",
      "4", "5", "6", "×",
      "1", "2", "3", "-",
      "C", "0", "=", "+"
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [

            // ÉCRAN (prend tout l'espace disponible)
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.all(24),
                child: Text(
                  display,
                  style: const TextStyle(
                    fontSize: 64,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            // BOUTONS (grille propre)
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: buttons.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemBuilder: (context, index) {
                    final text = buttons[index];
                    final isOperator = "+-×÷=".contains(text);

                    return calcButton(
                      text,
                      color: isOperator ? Colors.orange : Colors.grey.shade700,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}