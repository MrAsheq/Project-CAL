import 'package:flutter/material.dart';

class CalculatorButton extends StatelessWidget {
  String text;
  Color? textColor;
  final VoidCallback onClick;
  Color? backgroundColor;

  CalculatorButton({
    super.key,
    required this.text,
    required this.onClick,
    this.textColor,
    this.backgroundColor
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            backgroundColor: backgroundColor ?? Colors.white,
          ),
          onPressed: onClick,
          child: Text(text,style: TextStyle(
              color: textColor ?? Colors.black,
              fontSize: 30
          ),),
        ),
      ),
    );
  }
}