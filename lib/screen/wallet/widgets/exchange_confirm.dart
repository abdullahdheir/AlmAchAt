import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/settings/style.dart';
import 'package:alma_chat/widgets/curved_container.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget exchangeConfirm({required Function exchangeDiamonds}) {
  double height = Utils.iphoneSize(307, height: false);
  double width = Utils.iphoneSize(290, height: false);
  return Center(
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      // MyImage(
      //   path: room?.image,
      //   height: Utils.iphoneSize(98, height: false),
      //   width: Utils.iphoneSize(98, height: false),
      // ),
      Container(
        padding: const EdgeInsets.all(4),
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color.fromRGBO(98, 181, 255, 0.3),
        ),
        child: Container(
          height: Utils.iphoneSize(83, height: false),
          width: Utils.iphoneSize(83, height: false),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
              image: AssetImage('assets/homecats/walletProfile.png'),
            ),
          ),
        ),
      ),
      ClipPath(
        clipper: ArcClipper(),
        child: Container(
          height: height,
          width: width,
          decoration: const BoxDecoration(
            color: Color.fromRGBO(246, 246, 246, 0.97),
            borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(60.0),
                bottomRight: Radius.circular(60.0)),
          ),
          child: Container(
            padding: EdgeInsets.only(
              top: height / 7.65,
              bottom: height / 14,
              left: width / 20.4,
              right: width / 20.4,
            ),
            child: Material(
                color: Colors.transparent,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                        style: blueTextBig.copyWith(color: Colors.red),
                        'عزيزي المستخدم'),
                    Text(
                        style: blueTextBig.copyWith(
                            color: Colors.red, fontSize: 15),
                        'Dear user'),
                    const Divider(indent: 50, endIndent: 50, thickness: 1),
                    SizedBox(
                      height: Utils.iphoneSize(10, height: true),
                    ),
                    Text(
                        style: blueTextBig.copyWith(
                            color: const Color.fromRGBO(55, 55, 55, 1),
                            fontSize: 15),
                        'confirm exchange'.tr),
                    SizedBox(
                      height: Utils.iphoneSize(10, height: true),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _elevatedButton(Get.context!, false, null),
                        _elevatedButton(Get.context!, true, exchangeDiamonds),
                      ],
                    ),
                    SizedBox(
                      height: Utils.iphoneSize(10, height: true),
                    ),
                  ],
                )),
          ),
        ),
      )
    ]),
  );
}

_elevatedButton(BuildContext context, bool ifYes, exchangeDiamonds) {
  return Container(
    height: Utils.iphoneSize(28, height: true),
    width: Utils.iphoneSize(95, height: false),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      shape: BoxShape.rectangle,
      gradient: ifYes ? yesGrad : noGrad,
    ),
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
      ),
      onPressed: () async {
        ifYes
            ? {
                exchangeDiamonds(),
                Get.back(),
              }
            : Get.back();
      },
      child: Text(
        ifYes ? 'ok'.tr : 'close'.tr,
        style: text_style_medium.copyWith(fontSize: 11),
      ),
    ),
  );
}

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
