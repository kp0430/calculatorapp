import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator App',
      home: const CalculatorHome(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalculatorHome extends StatefulWidget {
  const CalculatorHome({super.key});
  @override
  State<CalculatorHome> createState() => _CalculatorHomeState();
}

class _CalculatorHomeState extends State<CalculatorHome> { 
  String displayText = "0";
  String firstOperand = ""; 
  String operator = ""; 
  String secondOperand = "";

  void buttonPressed(String value) {
    setState(() {
      // Reset to default when pressing C
      if (value == "C") {
         displayText = "0";
         firstOperand = ""; 
         operator = ""; 
         secondOperand = "";
      }
      else if (value == "+" || value == "-" || value == "/" || value =="*") {
          if(firstOperand.isEmpty) {
            firstOperand = displayText;
          }
          operator = value;
          displayText = "0";
      }
      else if (value == "=") {
        if(!firstOperand.isEmpty && !operator.isEmpty) {
          secondOperand = displayText;
          double num1 = double.parse(firstOperand);
          double num2 = double.parse(secondOperand);
          double result = 0;

          switch(operator) {
            case "+":
            result = num1 + num2;
            break;
            case "-":
            result = num1 - num2;
            break;
            case "*":
            result = num1 * num2;
            break;
            case "/":
            result = num1 / num2; //dart automatically handles! less work. nice.
          }
          displayText = result.toString();
          firstOperand = "";
          operator = "";
          secondOperand = "";
        }
      }
      else{
        if(displayText == "0") {
          displayText = value;
        }
        else{
          displayText +=value;
        }
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculator")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.all(20),
            child: Text(
              displayText,
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Divider(thickness: 2),
          Column(
            children: [
              buildButtonRow(["7", "8", "9", "/"]),
              buildButtonRow(["4", "5", "6", "*"]),
              buildButtonRow(["1", "2", "3", "-"]),
              buildButtonRow(["0", "C", "=", "+"]),
            ],
          ),
        ],
      ),
    );
  }
  Widget buildButtonRow(List<String> buttons) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: buttons.map((btnText) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.all(4.0),
            child: ElevatedButton(
              onPressed: () => buttonPressed(btnText),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(20),
              ),
              child: Text(
                btnText,
                style: const TextStyle(fontSize: 24),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}