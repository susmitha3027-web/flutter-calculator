import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String displayText = "0";

double firstNumber = 0;
String operator = "";
bool isNewInput = false;


  void onButtonPressed(String value) {
  setState(() {
    // CLEAR
    if (value == "C") {
      displayText = "0";
      firstNumber = 0;
      operator = "";
      isNewInput = false;
      return;
    }

    // OPERATOR
    if (value == "+" || value == "-" || value == "×" || value == "÷") {
      firstNumber = double.parse(displayText);
      operator = value;
      isNewInput = true;
      return;
    }

    // EQUALS
    if (value == "=") {
      double secondNumber = double.parse(displayText);
      double result = 0;

      if (operator == "+") result = firstNumber + secondNumber;
      if (operator == "-") result = firstNumber - secondNumber;
      if (operator == "×") result = firstNumber * secondNumber;
      if (operator == "÷") result = firstNumber / secondNumber;

      displayText = result.toString();
      isNewInput = true;
      return;
    }

    // NUMBER INPUT
    if (isNewInput) {
      displayText = value;
      isNewInput = false;
    } else {
      displayText = displayText == "0" ? value : displayText + value;
    }
  });
}



  Widget calcButton(String text, {Color color = Colors.grey}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: const EdgeInsets.all(20),
          ),
          onPressed: () => onButtonPressed(text),
          child: Text(
            text,
            style: const TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculator"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Display
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(20),
              child: Text(
                displayText,
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // Buttons
          Expanded(
            flex: 2,
            child: Column(
              children: [
                Row(children: [
                  calcButton("7"),
                  calcButton("8"),
                  calcButton("9"),
                  calcButton("÷", color: Colors.orange),
                ]),
                Row(children: [
                  calcButton("4"),
                  calcButton("5"),
                  calcButton("6"),
                  calcButton("×", color: Colors.orange),
                ]),
                Row(children: [
                  calcButton("1"),
                  calcButton("2"),
                  calcButton("3"),
                  calcButton("-", color: Colors.orange),
                ]),
                Row(children: [
                  calcButton("C", color: Colors.red),
                  calcButton("0"),
                  calcButton("=" , color: Colors.green),
                  calcButton("+", color: Colors.orange),
                ]),
                
                
              ],
            ),
          ),
        ],
      ),
    );
  }
}
