import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Birthday Card APP',
      home: Scaffold(
        backgroundColor: Colors.pinkAccent,
        body: Center(child: Image.asset('images/birthday_card.png')),
      ),
    );
  }
}
