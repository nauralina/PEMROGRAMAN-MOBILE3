import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'provider.dart'; // Import file provider

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CalculatorProvider(),
      child: MaterialApp(
        title: 'Kalkulator - Provider',
        theme: ThemeData(
          primarySwatch: Colors.pink,
          useMaterial3: true,
        ),
        home: const CalculatorScreen(),
      ),
    );
  }
}

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({Key? key}) : super(key: key);

  Widget buildButton(
    BuildContext context,
    String text,
    Color color, {
    bool isOperator = false,
  }) {
    final calculator = Provider.of<CalculatorProvider>(context, listen: false);

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          onPressed: () {
            if (text == 'C') {
              calculator.onClearPressed();
            } else if (text == '=') {
              calculator.onEqualsPressed();
            } else if (isOperator) {
              calculator.onOperatorPressed(text);
            } else {
              calculator.onNumberPressed(text);
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: const EdgeInsets.all(24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(fontSize: 24, color: Colors.white),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        title: const Text('Kalkulator - Naura070'),
        centerTitle: true,
        backgroundColor: Colors.pink[300],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(24),
              alignment: Alignment.bottomRight,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.pink.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Consumer<CalculatorProvider>(
                builder: (context, calculator, child) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // Display expression (5 × 5)
                      Text(
                        calculator.fullExpression,
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.pink[300],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Display result
                      Text(
                        calculator.display,
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.pink[700],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          Column(
            children: [
              Row(
                children: [
                  buildButton(context, '7', Colors.pink[200]!),
                  buildButton(context, '8', Colors.pink[200]!),
                  buildButton(context, '9', Colors.pink[200]!),
                  buildButton(context, '÷', Colors.pink[400]!, isOperator: true),
                ],
              ),
              Row(
                children: [
                  buildButton(context, '4', Colors.pink[200]!),
                  buildButton(context, '5', Colors.pink[200]!),
                  buildButton(context, '6', Colors.pink[200]!),
                  buildButton(context, '×', Colors.pink[400]!, isOperator: true),
                ],
              ),
              Row(
                children: [
                  buildButton(context, '1', Colors.pink[200]!),
                  buildButton(context, '2', Colors.pink[200]!),
                  buildButton(context, '3', Colors.pink[200]!),
                  buildButton(context, '-', Colors.pink[400]!, isOperator: true),
                ],
              ),
              Row(
                children: [
                  buildButton(context, 'C', Colors.red[300]!),
                  buildButton(context, '0', Colors.pink[200]!),
                  buildButton(context, '=', Colors.green[300]!),
                  buildButton(context, '+', Colors.pink[400]!, isOperator: true),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}