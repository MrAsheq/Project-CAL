import 'package:flutter/material.dart';
import 'dart:math';

import 'package:project_cal/widget/calculator_button.dart';

class ProjectCal extends StatefulWidget {
  const ProjectCal({super.key});

  @override
  State<ProjectCal> createState() => _ProjectCalState();
}

class _ProjectCalState extends State<ProjectCal> {
  /// Logic Building
  String _output = "0";
  String _input = '0';
  String _operator = "0";
  double num1 = 0;
  double num2 = 0;

  void buttonPress(String value) {
    setState(() {
      bool isOperator = value == '+' || value == '-' || value == '*' || value == '÷';
      // Clear all
      if(value == 'C'){
        _input = '0';
        _output = '0';
        _operator = '';
        num1 = 0;
        num2 = 0;
        return;
      }
      // Operators (+, -, *, ÷)
      else if(isOperator){
        num1 = double.tryParse(_input) ?? 0;
        _operator = value;
        _input = '0';
        return;
      }
      // Equals (=)
      else if(value == '='){
        num2 = double.tryParse(_input) ?? 0;
        double result = 0;
        switch(_operator){
          case '+':
            result = num1 + num2;
            break;
          case '-':
            result = num1 - num2;
            break;
          case '*':
            result = num1 * num2;
            break;
          case '÷':
            if(num2 != 0){
              result = num1 / num2;
            }else{
              _output = 'Error';
              return;
            }
            break;
          default:
            return;
        }
        // Result
        if(result == result.toInt()){
          _output = result.toInt().toString();
        }else{
          _output = result.toString();
        }
        _input = _output;
        _operator = '';
        return;
      }
      // Sign (±)
      else if(value == '±'){
        if(_input.startsWith('-')){
          _input = _input.substring(1);
        }else if(_input != '0'){
          _input = '-$_input';
        }
        _output = _input;
        return;
      }
      // Square (x²)
      else if(value == 'x²'){
        double num = double.tryParse(_input) ?? 0;
        _input = (num * num).toString();
        _output = _input;
        return;
      }
      // Square root (√x)
      else if(value == '√x'){
        double num = double.tryParse(_input) ?? 0;
        if(num >= 0){
          _input = sqrt(num).toString();
          _output = _input;
        }else{
          _output = 'Error';
        }
        return;
      }
      // Decimal conversion
      bool isDecimal = value == '.';
      // If starting new number
      if (_input == '0' && !isDecimal) {
        _input = value;
      }
      // Multiple DOTs
      else if (isDecimal && _input.contains('.')) {
        return;
      }
      else {
        _input += value;
      }
      _output = _input;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          "Project- CAL",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: EdgeInsets.all(30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  (_operator.isNotEmpty && _input.isNotEmpty)
                      ? Text(
                          "${num1 == num1.toInt() ? num1.toInt() : num1} $_operator $_input",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        )
                      : SizedBox(),
                  SizedBox(height: 20),
                  Text(
                    _output,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 60,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Row(
            children: [
              CalculatorButton(
                onClick: () => buttonPress('C'),
                text: 'C',
                backgroundColor: Colors.red,
                textColor: Colors.white,
              ),
              CalculatorButton(
                onClick: () => buttonPress('x²'),
                text: 'x²',
                textColor: Colors.red,
              ),
              CalculatorButton(
                onClick: () => buttonPress('√x'),
                text: '√x',
                textColor: Colors.red,
              ),
              CalculatorButton(
                onClick: () => buttonPress('÷'),
                text: '÷',
                textColor: Colors.red,
              ),
            ],
          ),
          Row(
            children: [
              CalculatorButton(onClick: () => buttonPress('7'), text: '7'),
              CalculatorButton(onClick: () => buttonPress('8'), text: '8'),
              CalculatorButton(onClick: () => buttonPress('9'), text: '9'),
              CalculatorButton(
                onClick: () => buttonPress('*'),
                text: '*',
                textColor: Colors.red,
              ),
            ],
          ),
          Row(
            children: [
              CalculatorButton(onClick: () => buttonPress('4'), text: '4'),
              CalculatorButton(onClick: () => buttonPress('5'), text: '5'),
              CalculatorButton(onClick: () => buttonPress('6'), text: '6'),
              CalculatorButton(
                onClick: () => buttonPress('-'),
                text: '-',
                textColor: Colors.red,
              ),
            ],
          ),
          Row(
            children: [
              CalculatorButton(onClick: () => buttonPress('1'), text: '1'),
              CalculatorButton(onClick: () => buttonPress('2'), text: '2'),
              CalculatorButton(onClick: () => buttonPress('3'), text: '3'),
              CalculatorButton(
                onClick: () => buttonPress('+'),
                text: '+',
                textColor: Colors.red,
              ),
            ],
          ),
          Row(
            children: [
              CalculatorButton(
                onClick: () => buttonPress('±'),
                text: '±',
                textColor: Colors.red,
              ),
              CalculatorButton(onClick: () => buttonPress('0'), text: '0'),
              CalculatorButton(onClick: () => buttonPress('.'), text: '.'),
              CalculatorButton(
                onClick: () => buttonPress('='),
                text: '=',
                textColor: Colors.white,
                backgroundColor: Colors.blue,
              ),
            ],
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}
