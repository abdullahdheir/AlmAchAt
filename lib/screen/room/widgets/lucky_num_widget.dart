// ignore_for_file: must_be_immutable

import 'package:alma_chat/screen/room/widgets/gradiant_text.dart';
import 'package:flutter/material.dart';

class LuckNumWidget extends StatelessWidget {
  int num;
  LuckNumWidget({super.key, required this.num});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.topCenter,
      child: Center(
        child: GradientText(
          num.toString(),
          style: const TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
          ),
          gradient: const LinearGradient(colors: [
            Color.fromARGB(255, 14, 99, 227),
            Color.fromARGB(255, 122, 0, 136)
          ]),
        ),
      ),
    );
  }
}
