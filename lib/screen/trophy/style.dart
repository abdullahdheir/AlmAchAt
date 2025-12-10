import 'package:flutter/material.dart';




Color whiteBorder = const Color.fromRGBO(220, 220, 220, 1);

LinearGradient appBarBG = const LinearGradient(colors: [
  Color.fromRGBO(255, 255, 255, 0.5),
  Color.fromRGBO(224, 224, 224, 0.5),
], begin: Alignment.topLeft, end: Alignment.bottomRight);

TextStyle mainButtonText = const TextStyle(
  color: Color.fromRGBO(255, 255, 255, 1),
  fontSize: 14,
  fontWeight: FontWeight.w500,
);
TextStyle rankNumber = const TextStyle(
  color: Color.fromRGBO(255, 255, 255, 1),
  fontSize: 50,
  fontWeight: FontWeight.w700,
);
LinearGradient trophyCard = const LinearGradient(colors: [
  Color.fromRGBO(255, 255, 255, 0.2),
  Color.fromRGBO(224, 224, 224, 0.2),
], begin: Alignment.topLeft, end: Alignment.bottomRight);
