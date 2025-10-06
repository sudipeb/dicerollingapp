import 'package:flutter/material.dart';

class StyledText extends StatelessWidget {
  const StyledText(this.text, {super.key}); //the obtained value can be set once
  final String text; //constant value can be assigned to the final one
  @override
  Widget build(context) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.orange[900],
        fontSize: 28,
      ),
    );
  }
}
