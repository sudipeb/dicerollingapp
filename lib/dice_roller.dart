import 'package:flutter/material.dart';
import 'package:rolldice/constants/app_constants.dart';
import 'dart:math';

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() => _DiceRollerState();
}

class _DiceRollerState extends State<DiceRoller> {
  var activedice = 1;

  void rolldice() {
    //onpressed logic here
    setState(() {
      activedice = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset('assets/images/dice$activedice.png'),
        SizedBox(height: 10),
        TextButton(
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
            textStyle: TextStyle(fontSize: 28),
          ),
          onPressed: rolldice,
          child: const Text("Roll the Dice"),
        ),
      ],
    );
  }
}
