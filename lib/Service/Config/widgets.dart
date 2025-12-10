import 'package:flutter/material.dart';

TextStyle text_style_xbig = const TextStyle(
    color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold);
TextStyle btn_text_style = const TextStyle(
    color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold);
TextStyle text_style_big = const TextStyle(
    color: Colors.white, fontSize: 16, fontWeight: FontWeight.normal);
TextStyle text_style_small = const TextStyle(
    color: Colors.white, fontSize: 14, fontWeight: FontWeight.normal);

TextStyle text_style_vsmall = const TextStyle(
    color: Colors.white, fontSize: 12, fontWeight: FontWeight.normal);

TextStyle text_style_medium = const TextStyle(
    color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700);

TextStyle text_style_medium_not_weighted = const TextStyle(
    color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500);

TextStyle text_style_medium_black = const TextStyle(
    color: Colors.black, fontSize: 14, fontWeight: FontWeight.w700);

TextStyle text_style_page_title = const TextStyle(
    color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold);

TextStyle text_style_page_title_black = const TextStyle(
    color: Colors.black38, fontSize: 30, fontWeight: FontWeight.bold);

TextStyle text_style_page_title_smale = const TextStyle(
    color: Colors.black38, fontSize: 20, fontWeight: FontWeight.bold);

TextStyle text_style_page_title_smale_not_weighted = const TextStyle(
    color: Colors.black38, fontSize: 20, fontWeight: FontWeight.w400);

TextStyle text_style_vsmall_black = const TextStyle(
    color: Colors.black, fontSize: 12, fontWeight: FontWeight.w500);

TextStyle text_style_vvsmall = const TextStyle(
    color: Colors.white, fontSize: 9, fontWeight: FontWeight.w500);

TextStyle text_style_vsmale_wieght = const TextStyle(
  color: Colors.white,
  fontSize: 16,
  fontWeight: FontWeight.w500,
);

TextStyle text_style_profile_name = const TextStyle(
  color: Colors.white,
  fontSize: 16,
  fontWeight: FontWeight.w700,
);

TextStyle text_style_profile_details = const TextStyle(
  color: Colors.white,
  fontSize: 15,
  fontWeight: FontWeight.w400,
);

TextStyle text_style_profile_sperator = const TextStyle(
  color: Color.fromRGBO(163, 163, 163, 1),
  fontSize: 14,
  fontWeight: FontWeight.w400,
);

TextStyle text_style_page_content_grey = const TextStyle(
    color: Color(0XFFC4C4C4), fontSize: 20, fontWeight: FontWeight.w100);

BoxShadow boxShadowPopUp = BoxShadow(
  color: Colors.red.withOpacity(0.4),
  // color: Colors.red.withOpacity(1),
  spreadRadius: 6,
  blurRadius: 15,
  // offset: Offset(-3, -1), // changes position of shadow
);

LinearGradient diamondsContainer = const LinearGradient(colors: [
  Color.fromRGBO(246, 210, 66, 1),
  Color.fromRGBO(251, 118, 231, 1),
  Color.fromRGBO(255, 229, 251, 1),
], begin: Alignment.topLeft, end: Alignment.bottomRight);

LinearGradient coinsContainer = const LinearGradient(colors: [
  Color.fromRGBO(13, 123, 24, 1),
  // Color.fromRGBO(231, 255, 229, 1),
  Color.fromRGBO(183, 254, 177, 1),
], begin: Alignment.topLeft, end: Alignment.bottomRight);

LinearGradient specialGuestBar = const LinearGradient(
  colors: [
    Color.fromRGBO(230, 185, 128, 1),
    Color.fromRGBO(234, 205, 163, 1),
  ],
  begin: Alignment.topRight,
  end: Alignment.bottomLeft,
);
LinearGradient roomIJoinedBar = const LinearGradient(
  colors: [
    Color.fromRGBO(161, 140, 209, 1),
    Color.fromRGBO(251, 194, 235, 1),
  ],
  begin: Alignment.topRight,
  end: Alignment.bottomLeft,
);
LinearGradient giftReceivedBar = const LinearGradient(
  colors: [
    Color.fromRGBO(255, 154, 158, 1),
    Color.fromRGBO(250, 208, 196, 1),
  ],
  begin: Alignment.topRight,
  end: Alignment.bottomLeft,
);

LinearGradient followCardBGImage = const LinearGradient(
  colors: [
    Color.fromRGBO(53, 55, 145, 1),
    Color.fromRGBO(16, 37, 206, 0.2),
  ],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
);

LinearGradient borderGradInRoom = const LinearGradient(colors: [
  Color.fromRGBO(212, 189, 242, 1),
  Color.fromRGBO(242, 185, 234, 1),
], begin: Alignment.topCenter, end: Alignment.bottomCenter);

LinearGradient yesGrad = const LinearGradient(colors: [
  Color.fromRGBO(11, 163, 96, 1),
  Color.fromRGBO(60, 186, 146, 1),
], begin: Alignment.centerLeft, end: Alignment.centerRight);

LinearGradient noGrad = const LinearGradient(colors: [
  Color.fromRGBO(164, 69, 178, 1),
  Color.fromRGBO(212, 24, 114, 1),
  Color.fromRGBO(255, 0, 102, 1),
], begin: Alignment.centerLeft, end: Alignment.centerRight);

LinearGradient borderGrade = const LinearGradient(colors: [
  Color.fromRGBO(212, 189, 242, 1),
  Color.fromRGBO(242, 185, 234, 1),
], begin: Alignment.topCenter, end: Alignment.bottomCenter);
