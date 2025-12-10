import 'package:flutter/material.dart';

Color greyShadow = const Color.fromRGBO(131, 131, 131, 0.25);
Color orangeLightContainer = const Color.fromRGBO(255, 241, 187, 1);

Color orangeLightDollarBuy = const Color.fromRGBO(254, 255, 200, 1);
Color orangeLightText = const Color.fromRGBO(255, 251, 208, 1);
Color orangeContainer = const Color.fromRGBO(248, 226, 144, 1);
Color orangeLightContainerBuy = const Color.fromRGBO(255, 237, 189, 1);
Color brownText = const Color.fromRGBO(182, 103, 1, 1);
Color brownLightContainer = const Color.fromRGBO(228, 151, 61, 1);
Color brownLightTextBuy = const Color.fromRGBO(218, 153, 2, 1);
Color purpleText = const Color.fromRGBO(112, 12, 159, 1);
Color purpleDarkText = const Color.fromRGBO(93, 0, 140, 1);
Color purpleLightContainer = const Color.fromRGBO(236, 215, 252, 1);

Color purpleLightButton = const Color.fromRGBO(248, 235, 255, 1);

TextStyle coinsText = TextStyle(
  color: brownText,
  fontSize: 20,
  fontWeight: FontWeight.w700,
);
TextStyle diamondsText = TextStyle(
  color: purpleText,
  fontSize: 22,
  fontWeight: FontWeight.w700,
);
TextStyle diamondsExchangeText = const TextStyle(
  color: Colors.white,
  fontSize: 18,
  fontWeight: FontWeight.w700,
);
TextStyle googlePayTextArabic = const TextStyle(
  color: Color.fromRGBO(83, 83, 83, 1),
  fontSize: 13,
  fontWeight: FontWeight.w700,
);
TextStyle googlePayTextEnglish = const TextStyle(
  color: Color.fromRGBO(156, 156, 156, 1),
  fontSize: 10.2,
  fontWeight: FontWeight.w700,
);
TextStyle dollarBuyText = TextStyle(
  color: orangeLightDollarBuy,
);
TextStyle diamondsExchangeButtonText = TextStyle(
  color: purpleLightButton,
  fontSize: 14,
  fontWeight: FontWeight.w700,
);
TextStyle diamondsNumberText = TextStyle(
  color: purpleDarkText,
  fontSize: 12,
  fontWeight: FontWeight.w700,
);
TextStyle coinsCountText = TextStyle(
  color: orangeLightText,
  fontSize: 12,
  fontWeight: FontWeight.w500,
);
TextStyle coinsCountTextBottomSheet = TextStyle(
  color: brownLightTextBuy,
  fontSize: 29,
  fontWeight: FontWeight.w700,
);

LinearGradient diamondsExchangeGard = const LinearGradient(
  colors: [
    Color.fromRGBO(255, 138, 0, 1),
    Color.fromRGBO(128, 1, 190, 1),
  ],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);

LinearGradient diamondsExchangeButtonGard = const LinearGradient(
  colors: [
    Color.fromRGBO(128, 1, 190, 1),
    Color.fromRGBO(255, 138, 0, 1),
  ],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);
LinearGradient coinsYouOwned = const LinearGradient(
  colors: [
    Color.fromRGBO(253, 235, 113, 1),
    Color.fromRGBO(248, 179, 0, 1),
  ],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);
LinearGradient buyCoins = const LinearGradient(
  colors: [
    Color.fromRGBO(250, 215, 161, 1),
    Color.fromRGBO(255, 133, 45, 1),
  ],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);
LinearGradient bottomSheetBuyGrad = const LinearGradient(
  colors: [
    Color.fromRGBO(253, 235, 113, 1),
    Color.fromRGBO(248, 149, 0, 1),
  ],
  begin: Alignment.topLeft,
  end: Alignment.bottomCenter,
);
