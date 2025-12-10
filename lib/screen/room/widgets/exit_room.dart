import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/room.dart';
import '../../../Service/Config/widgets.dart';
import '../../../Service/util.dart';
import '../../../widgets/curved_container.dart';
import '../../settings/style.dart';

Widget exitRoom(Room? room, bool backPressed) {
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
          height: Utils.iphoneSize(83, height: false),
          width: Utils.iphoneSize(83, height: false),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
              image: MyImage(
                path: room?.image,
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
                            fontSize: 15),
                        'confirm exit room'.tr),
                    SizedBox(
                      height: Utils.iphoneSize(10, height: true),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        if (!backPressed) ...[
                          _elevatedButton(Get.context!, false),
                          _elevatedButton(Get.context!, true),
                        ] else ...[
                          _backPressedElevatedButton(false),
                          _backPressedElevatedButton(true)
                        ]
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

_backPressedElevatedButton(bool ifYes) {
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
        RoomChatController roomChatController = Get.find<RoomChatController>();
        ifYes
            ? {
                await roomChatController.minimizeRoom(),
                Get.back(),
              }
            : {
                await roomChatController.leave(),
                Get.back(),
              };
      },
      child: Text(
        ifYes ? 'minimize'.tr : 'yes exit'.tr,
        style: text_style_medium.copyWith(fontSize: 11),
      ),
    ),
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
        RoomChatController roomChatController = Get.find<RoomChatController>();
        ifYes
            ? {
                await roomChatController.leave(),
                Get.back(),
              }
            : Get.back();
      },
      child: Text(
        ifYes ? 'yes exit'.tr : 'stay here'.tr,
        style: text_style_medium.copyWith(fontSize: 11),
      ),
    ),
  );
}
