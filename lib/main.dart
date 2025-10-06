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
      debugShowCheckedModeBanner: false ,
      home: Scaffold(
      //the color is being passed as an positional argument
        body: GradientContainer(Color.fromARGB(255, 224, 227, 231), Color(0xFF1976D2)),
      ),
    );
  }
}

 class GradientContainer extends StatelessWidget {
  const GradientContainer(this.color1, this.color2,{super.key});
  //using posiitonal paramters for taking the colors from the user so that it can be reused
  final Color color1;
  final Color color2;

    @override
    Widget build(context){
      return  Container(
          decoration: BoxDecoration(gradient: LinearGradient(colors:[color1, color2],begin: startalignment, end: endalignment)),
          child: Center(
            child: StyledText('Hello World'),
          ),
        );
    }
 }