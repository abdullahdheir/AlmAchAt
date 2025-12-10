import 'package:flutter/material.dart';

Color purpleButton = const Color.fromRGBO(67, 33, 110, 1);
Color purpleWhiteButton = const Color.fromRGBO(82, 60, 146, 1);
Color greyBorder = const Color.fromRGBO(163, 163, 163, 1);
Color amberButton = const Color.fromRGBO(253, 200, 85, 1);

TextStyle textStyleXBig = const TextStyle(
  color: Colors.white,
  fontSize: 43,
  fontWeight: FontWeight.w400,
  height: 1,
  fontFamily: 'Aviny',
);

TextStyle textStyleSmall = const TextStyle(
  color: Colors.white,
  fontSize: 14,
  fontWeight: FontWeight.w500,
);

TextStyle textStyleXSmall = const TextStyle(
  color: Colors.white,
  fontSize: 12,
  fontWeight: FontWeight.w400,
);

TextStyle textStyleSmallBlack = const TextStyle(
  color: Colors.black,
  fontSize: 17,
  fontWeight: FontWeight.w500,
);

LinearGradient congratsBuyGrad = LinearGradient(
  colors: [
    purpleWhiteButton,
    purpleButton,
  ],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
);
