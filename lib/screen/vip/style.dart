import 'package:flutter/material.dart';

Color grayBG = const Color.fromRGBO(47, 47, 47, 1);
Color black = const Color.fromRGBO(36, 36, 36, 1);

LinearGradient cardVipDetails = const LinearGradient(
  colors: [
    Color.fromRGBO(249, 181, 112, 1),
    Color.fromRGBO(240, 202, 159, 1),
    Color.fromRGBO(255, 233, 208, 1),
    Color.fromRGBO(248, 211, 172, 1),
    Color.fromRGBO(236, 185, 128, 1),
  ],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

TextStyle categoriesName = TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.w500,
  color: black,
);
TextStyle userName = const TextStyle(
  fontSize: 12.7,
  fontWeight: FontWeight.w500,
  color: Colors.black,
);
