import 'package:flutter/material.dart';
import 'package:tunes_player_app/models/tune_model.dart';

class TuneItem extends StatelessWidget {
  const TuneItem({super.key, required this.tune});

  final TuneModel tune;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () => {tune.playSound()},
        child: Container(
          color: tune.color,
          height: 100,
          // child: Text(tune.sound),
          // padding: EdgeInsets.all(20),
        ),
      ),
    );
  }
}
