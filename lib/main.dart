import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      home: const Calculator(title: 'Calculator'),
    );
  }
}

class Calculator extends StatefulWidget {
  final String title;
  const Calculator({required this.title, super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String input = "";
  String result = "";

  void buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == "C") {
        // clear
        input = "";
        result = "";
      } else if (buttonText == "x") {
        // backspace
        if (input.isNotEmpty) {
          input = input.substring(0, input.length - 1);
        }
      } else if (buttonText == "=") {
        try {
          result = calculate(input);
          String r = result;
          input = r;
          result = "";
        } catch (e) {
          result = "Error";
        }
      } else {
        input += buttonText;
      }
    });
  }

  String calculate(String input) {
    try {
      List<String> tokens = input.split(
        RegExp(r'(?<=[0-9])(?=[+\-*/%])|(?<=[+\-*/%])'),
      );

      double total = double.parse(tokens[0]);
      for (int i = 1; i < tokens.length; i += 2) {
        String op = tokens[i];
        double num = double.parse(tokens[i + 1]);
        switch (op) {
          case '+':
            total += num;
            break;
          case '-':
            total -= num;
            break;
          case '*':
            total *= num;
            break;
          case '/':
            total /= num;
            break;
          case '%':
            total %= num;
            break;
        }
      }
      return total.toString();
    } catch (e) {
      return "Error";
    }
  }

  Widget buildButton(String buttonText) {
    return Expanded(
      child: SizedBox(
        height: 70.0,
        child: Padding(
          padding: const EdgeInsets.all(2.0),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.zero,
                side: const BorderSide(color: Colors.black),
              ),
            ),
            onPressed: () => buttonPressed(buttonText),
            child: Text(
              buttonText,
              style: const TextStyle(
                fontSize: 25.0,
                fontWeight: FontWeight.normal,
                color: Colors.black,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Column(
        children: <Widget>[
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(
              vertical: 40.0,
              horizontal: 20.0,
            ),
            child: Text(
              input.isEmpty ? "0" : input,
              style: const TextStyle(
                fontSize: 50.0,
                fontWeight: FontWeight.normal,
              ),
            ),
          ),
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(
              vertical: 30.0,
              horizontal: 30.0,
            ),
          ),
          const Divider(color: Colors.black, thickness: 2),
          Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    buildButton("C"),
                    buildButton("%"),
                    buildButton("/"),
                  ],
                ),

                Row(
                  children: [
                    buildButton("7"),
                    buildButton("8"),
                    buildButton("9"),
                    buildButton("*"),
                  ],
                ),
                Row(
                  children: [
                    buildButton("4"),
                    buildButton("5"),
                    buildButton("6"),
                    buildButton("-"),
                  ],
                ),
                Row(
                  children: [
                    buildButton("1"),
                    buildButton("2"),
                    buildButton("3"),
                    buildButton("+"),
                  ],
                ),
                Row(
                  children: [
                    buildButton("0"),
                    buildButton("."),
                    buildButton("="),
                    buildButton("x"),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
