import 'package:flutter/material.dart';
import 'package:rolldice/constants/app_constants.dart';
import 'package:rolldice/styled_text.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        //the color is being passed as an positional argument
        body: GradientContainer(
          Color.fromARGB(255, 224, 227, 231),
          Color(0xFF1976D2),
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class GradientContainer extends StatefulWidget {
  const GradientContainer(this.color1, this.color2, {super.key});
  //using positonal paramters for taking the colors from the user so that it can be reused
  final Color color1;
  final Color color2;

  @override
  State<GradientContainer> createState() => _GradientContainerState();
}

class _GradientContainerState extends State<GradientContainer> {
  var activedice = AssetsConstants.firstDice;

  void rolldice() {
    //onpressed logic here
    var activedice = AssetsConstants.fourthDice;
    print("changing the image");
  }

  @override
  Widget build(context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [widget.color1, widget.color2],
          begin: startalignment,
          end: endalignment,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(AssetsConstants.firstDice),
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
        ),
      ),
    );
  }
}
