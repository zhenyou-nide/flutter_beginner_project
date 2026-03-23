import 'package:flutter/material.dart';
import 'package:tunes_player_app/views/tune_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: TuneView());
  }
}
