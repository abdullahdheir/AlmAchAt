import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/screen/settings/style.dart';
import 'package:alma_chat/widgets/curved_container.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

Widget exitAppDialog(bool backPressed) {
  double height = Utils.iphoneSize(307, height: false);
  double width = Utils.iphoneSize(290, height: false);
  return Center(
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: borderGrade,
        ),
        child: Container(
          // height: Utils.iphoneSize(83, height: false),
          width: Utils.iphoneSize(83, height: false),
          constraints: const BoxConstraints(
            maxHeight: 83,
          ),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
              image: const MyImage(
                path: null,
              ).myImageProvider(),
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
            boxShadow: [
              BoxShadow(
                color: Color.fromRGBO(98, 181, 255, 1),
                blurRadius: 4,
                offset: Offset(0, 3),
              ),
            ],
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
                        fontSize: 15,
                      ),
                      'confirm exit app'.tr,
                    ),
                    SizedBox(
                      height: Utils.iphoneSize(10, height: true),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _elevatedButton(Get.context!, false),
                        _elevatedButton(Get.context!, true),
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

_elevatedButton(BuildContext context, bool ifYes) {
  return Container(
    // height: Utils.iphoneSize(50, height: true),
    // width: Utils.iphoneSize(95, height: false),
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
        if (!ifYes) {
          Get.back();
          return;
        }
        try {
          bool isRegisterdController = Get.isRegistered<RoomChatController>();
          if (!isRegisterdController) {
            SystemNavigator.pop();
            return;
          }
          RoomChatController? roomChatController =
              Get.find<RoomChatController>();
          if (roomChatController.initialized) {
            await roomChatController.leave();
          }
          SystemNavigator.pop();
        } on Exception catch (_, stacktrace) {
          
        }
      },
      child: Text(
        ifYes ? 'yes exit'.tr : 'stay here'.tr,
        style: text_style_medium.copyWith(fontSize: 11),
      ),
    ),
  );
}
