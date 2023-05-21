import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../screen/settings/style.dart';
import '../screen/splash/controller/splash_controller.dart';
import 'curved_container.dart';

Widget internetNotAvailable() {
  AppController controller = Get.find<AppController>();
  return WillPopScope(
    onWillPop: () async {
      return false;
    },
    child: CurvedContainer(
      height: Utils.iphoneSize(306, height: false),
      width: Utils.iphoneSize(306, height: false),
      bgColor: const Color.fromRGBO(229, 238, 249, 1),
      image: 'assets/homecats/internet-connection.png',
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(style: blueTextBig, 'لا بأس عزيزي'),
          Text(style: blueTextSmall, "It's okay dear"),
          const SizedBox(
            height: 5,
          ),
          Text(
              textAlign: TextAlign.center,
              style: pinkText.copyWith(fontSize: 15),
              'please check your internet connection'.tr),
          const SizedBox(
            height: 5,
          ),
          GestureDetector(
            onTap: () {
              if (controller.connectionStatus.value == 1) {
                if (controller.allCountries.isEmpty ||
                    controller.allRoomTypes.isEmpty) {
                  controller.refresh();
                  // Get.delete<SplashController>(force: true);
                  // Get.offAllNamed(AppRoute.SPLASH);
                  Utils.back();
                } else {
                  Utils.back();
                }
              } else {
                ScaffoldMessenger.of(Get.context!).showSnackBar(
                  SnackBar(
                    content: Text('no internet connection'.tr),
                    duration: const Duration(seconds: 1),
                  ),
                );
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color.fromRGBO(250, 93, 131, 1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Color.fromRGBO(229, 238, 249, 1),
                ),
                'retry'.tr,
              ),
            ),
          )
          // Text(style: greenTextSmall, 're correct error'.tr),
        ],
      ),
    ),
  );
}
