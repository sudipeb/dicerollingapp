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

class AppConstants{
  // for hiding the original path and image location
   static const String _baseImagePath = "assets/images";
   static const String _baseIconPath ="assets/icons";
   // for specifying the image
    static const String backgroundImage ="$_baseIconPath/logo.png";
    static const String loginImage ="$_baseImagePath/loginprovider.png";
}

