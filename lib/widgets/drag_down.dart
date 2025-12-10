import 'package:alma_chat/Service/Router/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget dragButton(drag) {
  return GestureDetector(
    onTap: () {
      if (drag == 2) {
        Get.toNamed(AppRoute.PROFILE_DETAILS);
      } else {
        Get.back();
      }
    },

    child: RotatedBox(
      quarterTurns: drag,
      child: Center(
        child: Image.asset(
            // color: Colors.black,
            width: Get.width / 4,
            height: 50,
            fit: BoxFit.cover,
            'assets/homecats/ScreenDown.gif'),
      ),
    ),
    // ),
  );
}
