import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/settings/style.dart';
import 'package:alma_chat/widgets/curved_container.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';



Widget chargeFailedPopUp() {
  return CurvedContainer(
    height: Utils.iphoneSize(306, height: false),
    width: Utils.iphoneSize(306, height: false),
    bgColor: const Color.fromRGBO(229, 238, 249, 1),
    image: 'assets/homecats/coins-charge-sys.png',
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
            'no more coins'.tr),
        const SizedBox(
          height: 5,
        ),
        Container(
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
            'you can charge again'.tr,
          ),
        )
        // Text(style: greenTextSmall, 're correct error'.tr),
      ],
    ),
  );
}
