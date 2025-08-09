import 'package:flutter/material.dart';
import 'package:my_app/startscreen.dart';


void main() {
  runApp(const MyApplication());
}

class MyApplication extends StatelessWidget {
  const MyApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Main Screen",
      debugShowCheckedModeBanner: false,
      home: const StartScreen(),
    );
  }
}
