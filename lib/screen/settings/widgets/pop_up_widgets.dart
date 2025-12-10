import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Service/util.dart';
import '../../../widgets/curved_container.dart';
import '../style.dart';

Widget wrongNumber() {
  return CurvedContainer(
    height: Utils.iphoneSize(306, height: false),
    width: Utils.iphoneSize(306, height: false),
    bgColor: const Color.fromRGBO(229, 238, 249, 1),
    image: 'assets/homecats/wrong-number.png',
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Text(style: blueTextBig, 'هذا لا يبدو جيداً'),
        Text(style: blueTextSmall, "This doesn't look good"),
        const Divider(indent: 50, endIndent: 50, thickness: 1),
        Text(
            textAlign: TextAlign.center,
            style: pinkText,
            'error in number'.tr),
        const SizedBox(
          height: 5,
        ),
        Text(style: greenTextSmall, 're correct error'.tr),
      ],
    ),
  );
}
  Widget wrongVerification() {
    return CurvedContainer(
      height: Utils.iphoneSize(366, height: false),
      width: Utils.iphoneSize(306, height: false),
      bgColor: const Color.fromRGBO(243, 243, 243, 1),
      image: 'assets/homecats/sorry-dear.png',
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(style: blueTextBig, 'نأسف عزيزي'),
          Text(style: blueTextSmall, 'sorry dear'),
          const Divider(indent: 50, endIndent: 50, thickness: 1),
          Text(
              textAlign: TextAlign.center,
              style: pinkText,
              'error in verify'.tr),
          // const SizedBox(
          //   height: 5,
          // ),
          Image.asset('assets/homecats/error-verify.png'),
          Image.asset('assets/homecats/privacy.gif'),
          Text(style: greenTextBig , 'keep privacy'.tr),
          Text(style: grayText, 're verify'.tr),
        ],
      ),
    );
  }

  Widget verificationSuccess() {
    return CurvedContainer(
      height: Utils.iphoneSize(290, height: false),
      width: Utils.iphoneSize(307, height: false),
      bgColor: const Color.fromRGBO(243, 243, 243, 1),
      image: 'assets/homecats/well-done-dear.png',
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(style: blueTextBig, 'أحسنت عزيزي'),
          Text(style: blueTextSmall, 'Well done dear'),
          const Divider(indent: 50, endIndent: 50, thickness: 1),
          Image.asset('assets/homecats/error-verify.png'),
          Text(
              textAlign: TextAlign.center,
              style: greenTextBig ,
            'completed verify'.tr),
          // Text(style: grayText, 're verify'.tr),
        ],
      ),
    );
  }


