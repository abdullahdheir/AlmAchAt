import 'package:flutter/material.dart';

Color whiteSearchBar = const Color.fromRGBO(237, 237, 237, 1);
Color greenBorder = const Color.fromRGBO(102, 223, 202, 1);
Color green = const Color.fromRGBO(74, 173, 148, 1);
Color greenTwo = const Color.fromRGBO(39, 186, 171, 1);
Color gray = const Color.fromRGBO(154, 149, 149, 1);

LinearGradient searchAgencyContainerBG = const LinearGradient(
  colors: [
    Color.fromRGBO(58, 218, 179, 1),
    Color.fromRGBO(140, 227, 201, 0),
  ],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
);
LinearGradient searchAgencyButton = const LinearGradient(
  colors: [
    Color.fromRGBO(136, 233, 146, 1),
    Color.fromRGBO(43, 177, 212, 1),
  ],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);
LinearGradient joinAgencyContainerBG = const LinearGradient(
  colors: [
    Color.fromRGBO(140, 227, 201, 1),
    Color.fromRGBO(93, 218, 248, 1),
    Color.fromRGBO(70, 174, 247, 1),
  ],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);
LinearGradient bestAgencyContainerBG = const LinearGradient(
  colors: [
    Color.fromRGBO(42, 245, 152, 1),
    Color.fromRGBO(0, 158, 253, 1),
  ],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);
LinearGradient joinAgencyButtonBG = const LinearGradient(
  colors: [
    Color.fromRGBO(138, 249, 180, 1),
    Color.fromRGBO(86, 191, 242, 1),
  ],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);
LinearGradient reqJoinAgencyContainerBG = const LinearGradient(
  colors: [
    Color.fromRGBO(141, 218, 213, 1),
    Color.fromRGBO(0, 205, 172, 1),
  ],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);
LinearGradient reqButtonRightBG = const LinearGradient(
  colors: [
    Color.fromRGBO(143, 223, 156, 1),
    Color.fromRGBO(0, 205, 172, 1),
  ],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);
LinearGradient reqButtonLeftBG = const LinearGradient(
  colors: [
    Color.fromRGBO(0, 205, 172, 1),
    Color.fromRGBO(143, 223, 156, 1),
  ],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);
LinearGradient agencyDetailsCoverContainer = const LinearGradient(
  colors: [
    Color.fromRGBO(0, 0, 0, 1),
    Color.fromRGBO(30, 30, 30, 0),
  ],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
);
LinearGradient cartAgencyContainerBG = const LinearGradient(
  colors: [
    Color.fromRGBO(230, 253, 249, 1),
    Color.fromRGBO(230, 253, 249, 0),
  ],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
);

TextStyle joinAgencyTextArabic = const TextStyle(
  color: Colors.white,
  fontSize: 22,
  fontWeight: FontWeight.w500,
);
TextStyle authorizedAgencyText = const TextStyle(
  color: Colors.white,
  fontSize: 8,
  fontWeight: FontWeight.w500,
);
TextStyle blackAgencyNameText = const TextStyle(
  color: Color.fromRGBO(80, 80, 80, 1),
  fontSize: 12,
  fontWeight: FontWeight.w700,
);
TextStyle joinAgencyTextEnglish = const TextStyle(
  color: Colors.white,
  fontSize: 18,
  fontWeight: FontWeight.w300,
);
TextStyle idSearchText = const TextStyle(
  color: Color.fromRGBO(58, 185, 203, 1),
  fontSize: 10,
  fontWeight: FontWeight.w500,
);
TextStyle idJoinText = const TextStyle(
  color: Color.fromRGBO(218, 29, 29, 1),
  fontSize: 27,
  fontWeight: FontWeight.w700,
);
TextStyle agencyNumberText = TextStyle(
  color: greenTwo,
  fontSize: 11,
  fontWeight: FontWeight.w600,
);
TextStyle buttonText = const TextStyle(
  color: Color.fromRGBO(254, 254, 254, 1),
  fontSize: 15,
  fontWeight: FontWeight.w500,
);
TextStyle numberReqJoin = const TextStyle(
  color: Color.fromRGBO(133, 133, 133, 1),
  fontSize: 21,
  fontWeight: FontWeight.w500,
);
TextStyle shareTextAgencyDetails = const TextStyle(
  color: Color.fromRGBO(241, 254, 251, 1),
  fontSize: 10,
  fontWeight: FontWeight.w400,
);
TextStyle agencyNameDetails = const TextStyle(
  color: Color.fromRGBO(80, 80, 80, 1),
  fontSize: 23,
  fontWeight: FontWeight.w500,
);
TextStyle agencyDescription = const TextStyle(
  color: Color.fromRGBO(168, 168, 168, 1),
  fontSize: 11,
  fontWeight: FontWeight.w500,
);
