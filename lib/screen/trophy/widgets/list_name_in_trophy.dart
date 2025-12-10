import 'package:flutter/material.dart';

import '../../../Service/util.dart';

class ListNameInTrophy extends StatelessWidget {
  final Color color;
  final String text;

  const ListNameInTrophy({required this.text, required this.color, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      height: Utils.iphoneSize(43, height: false),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(11),
          boxShadow: const [
            BoxShadow(
                color: Color.fromRGBO(0, 0, 0, 0.09),
                blurRadius: 5,
                offset: Offset(2, 2)),
          ]),
      child: Center(
        child: Text(
            style: const TextStyle(
              color: Colors.white,
              fontSize: 19,
            ),
            text),
      ),
    );
  }
}
