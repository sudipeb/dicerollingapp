import 'package:flutter/material.dart';
const startalignment = Alignment.topLeft;
const endalignment = Alignment.bottomRight;
// for using the colors directly for better consistency
class ColorConstants {
  static const Color backgroundColor = Color(0xFFFFFFFF);
  static  Gradient navBarGradient = LinearGradient(
    colors: [Color.fromARGB(255, 224, 227, 231), Color(0xFF1976D2)],
    begin: startalignment, // specify the position from which the gradient color starts
    end: endalignment, //specify the position from which the  gradient color ends
  );
}

class AssetsConstants{
  // for hiding the original path and image location
   static const String _baseImagePath = "assets/images";
   static const String _baseIconPath ="assets/icons";
   // for specifying the image
    static const String backgroundImage ="$_baseIconPath/logo.png";
    static const String firstDice ="$_baseImagePath/dice1.png";
    static const String secondDice ="$_baseImagePath/dice2.png";
    static const String thirdDice ="$_baseImagePath/dice3.png";
    static const String fourthDice ="$_baseImagePath/dice4.png";
    static const String fifthDice ="$_baseImagePath/dice5.png";
    static const String sixthDice="$_baseImagePath/dice6.png";

}

