import 'package:flutter/material.dart';



LinearGradient sendCoinsContainerGrad = const LinearGradient(
  colors: [
    Color.fromRGBO(91, 186, 255, 1),
    Color.fromRGBO(184, 225, 255, 1),
    Color.fromRGBO(204, 234, 255, 1),
    Color.fromRGBO(232, 245, 255, 1),
  ],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
);
LinearGradient sendCoinsNameGrad = const LinearGradient(
  colors: [
    Color.fromRGBO(0, 255, 224, 0.46),
    Color.fromRGBO(0, 125, 204, 0.6),
    Color.fromRGBO(0, 115, 198, 1),
  ],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
);

TextStyle confirmText = const TextStyle(
  color: Color.fromRGBO(0, 67, 115, 1),
  fontSize: 10,
  fontWeight: FontWeight.w700,
);
TextStyle sendCoinsTextName = const TextStyle(
  color: Colors.white,
  fontSize: 12,
  fontWeight: FontWeight.w700,
);
TextStyle sendCoinsText = const TextStyle(
  color: Color.fromRGBO(93, 93, 93, 1),
  fontSize: 22,
  fontWeight: FontWeight.w700,
);
TextStyle sendCoinsTextContainer = const TextStyle(
  color: Colors.white,
  fontSize: 20,
  fontWeight: FontWeight.w700,
);

