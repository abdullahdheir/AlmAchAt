import 'package:flutter/material.dart';

Color gray = const Color.fromRGBO(89, 89, 89, 1);
Color blue = const Color.fromRGBO(136, 198, 254, 1);

TextStyle guestName = TextStyle(
  color: gray,
  fontSize: 19.7,
  fontWeight: FontWeight.w500,
);
TextStyle guestConfirmRemove = const TextStyle(
  color: Color.fromRGBO(104, 104, 104, 1),
  fontSize: 15,
  fontWeight: FontWeight.w400,
);
TextStyle timeTextContainer = const TextStyle(
  color: Color.fromRGBO(229, 238, 249, 1),
  fontSize: 12,
  fontWeight: FontWeight.w500,
);
TextStyle guestRemoveButton = const TextStyle(
  color: Color.fromRGBO(229, 238, 249, 1),
  fontSize: 12,
  fontWeight: FontWeight.w500,
);
TextStyle timeValue = const TextStyle(
  color: Color.fromRGBO(80, 80, 80, 1),
  fontSize: 15,
  fontWeight: FontWeight.w500,
);

LinearGradient borderWorkTrue = const LinearGradient(colors: [
  Color.fromRGBO(1, 165, 76, 1),
  Color.fromRGBO(4, 89, 43, 1),
], begin: Alignment.topCenter, end: Alignment.bottomCenter);
LinearGradient borderWorkFalse = const LinearGradient(colors: [
  Color.fromRGBO(218, 32, 32, 1),
  Color.fromRGBO(109, 8, 8, 1),
], begin: Alignment.topCenter, end: Alignment.bottomCenter);
LinearGradient musicLibraryGradient = const LinearGradient(
    colors: [Color(0xff3C0963), Color(0xff1C0C43)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter);

const gradientAppBar = LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: [
      Color.fromRGBO(199, 25, 101, 1.0),
      Color.fromRGBO(122, 31, 248, 1.0),
    ]);
