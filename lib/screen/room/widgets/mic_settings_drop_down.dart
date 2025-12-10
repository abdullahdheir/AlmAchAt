import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/screen/room/widgets/show_members.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import '../../../Service/Debug/print.dart';
import '../../../Service/util.dart';
import 'custom_menu_item.dart';

micSettingDropDown({
  required int index,
  required BuildContext context,
  required Offset? tapDownPosition,
  required RoomChatController controller,
}) {
  tapDownPosition ??= const Offset(0, 0);
  bool micLocked = controller.mics[index].isLockedFromOwner ?? false;
  bool myMic = false;
  if (controller.mics[index].userUid ==
      controller.appController.user?.uID.toString()) {
    myMic = true;
  }
  log('long press action Mic:$index');
  final adminOptions = [
    CustomMenuItem(
      key: ValueKey("zxcv"),
      onTap: () {
        // Utils.openSnackBar(title: 'select user to send invite');
        inviteMemberToMic(context, index);
        // Get.back();
      },
      image: const Icon(CupertinoIcons.mic),
      child: Text(
        'invite to mic'.tr,
        style: const TextStyle(fontSize: 14),
        textAlign: TextAlign.right,
      ),
    ),
  ];
  if (controller.mics[index].userUid == null) {
    adminOptions.add(
      CustomMenuItem(
        key:  ValueKey("bnm"),
        onTap: () {
          log('lock or open mic $index');
          if (controller.mics[index].userUid == null) {
            controller.appController.lockMic(
              type: micLocked ? 'open' : 'lock',
              roomUid: (controller.room.value?.uID)!,
              micIndex: index,
            );
            controller.mics[index].isLockedFromOwner = micLocked;
            Get.back();
          } else {
            Utils.openSnackBar(message: 'kick user from mic before'.tr);
            Get.back();
          }
        },
        image: const Icon(CupertinoIcons.lock),
        child: Text(
          micLocked ? 'open mic'.tr : 'lock mic'.tr,
          style: const TextStyle(fontSize: 14),
          textAlign: TextAlign.right,
        ),
      ),
    );
  } else if (!myMic) {
    adminOptions.add(
      CustomMenuItem(
        onTap: () {
          controller.kickUserFromMic(
              userUid: controller.mics[index].userUid!, index: index);
          Get.back();
        },
        image: const Icon(FontAwesomeIcons.userXmark, size: 15),
        child: Text(
          'kick from mic'.tr,
          style: const TextStyle(fontSize: 14),
          textAlign: TextAlign.right,
        ),
      ),
    );
  }
  final userOptions = [
    CustomMenuItem(
      onTap: () {
        controller.leaveMic();
        Get.back();
      },
      image: const Icon(CupertinoIcons.square_arrow_left, size: 15),
      child: Text(
        'leave mic'.tr,
        style: const TextStyle(fontSize: 14),
        textAlign: TextAlign.right,
      ),
    ),
  ];
  if (myMic) {
    adminOptions.add(userOptions[0]);
  }
  final currentMember = controller.getUserByUid(
      uid: controller.appController.user?.uID.toString());
  showMenu(
      clipBehavior: Clip.none,
      elevation: 4.0,
      surfaceTintColor: Colors.transparent,
      context: context,
      shadowColor: Colors.transparent,
      color: Colors.transparent,
      position: RelativeRect.fromLTRB(
        tapDownPosition.dx,
        tapDownPosition.dy,
        Utils.iphoneSize(250, height: false) - tapDownPosition.dx,
        Utils.iphoneSize(100, height: false) - tapDownPosition.dy,
      ),
      items: currentMember?.role == 'admin' || currentMember?.role == 'owner'
          ? adminOptions
          : myMic
              ? userOptions
              : []);
}
