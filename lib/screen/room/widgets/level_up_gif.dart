import 'package:flutter/material.dart';

class LevelUpGif extends StatelessWidget {
  const LevelUpGif({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
        top: 50,
        left: 0,
        right: 0,
        child: Container(
          height: 300,
          // width: 150,
          margin: const EdgeInsets.symmetric(horizontal: 30),
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('assets/rooms/level_up.gif'),
                  fit: BoxFit.fill)),
        ));
  }
}
