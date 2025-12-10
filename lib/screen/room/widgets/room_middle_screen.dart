import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/screen/room/controller/room_user_operations.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Service/util.dart';
import '../controller/user_list_controller.dart';
import '../screens/room_admins_list.dart';
import '../screens/room_black_list.dart';
import 'confirm_delete.dart';

class RoomMiddleScreen extends GetView<RoomUserOperationsController> {
  final bool dummy;

  const RoomMiddleScreen({required this.dummy, super.key});

  @override
  Widget build(BuildContext context) {
    RoomChatController? roomCont;
    if (!dummy) {
      roomCont = Get.find<RoomChatController>();
    } else {
      // controller = RoomChatController();
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        const SizedBox(
          width: 30,
        ),
        GestureDetector(
          // onTap: Utils.openConfirmDelete,
          onTap: () {
            if (dummy) {
              return;
            }
            Get.dialog(ConfirmDelete());
          },
          child: const SizedBox(width: 25, height: 25, child: Icon(color: Colors.white, Icons.delete)),
        ),
        const SizedBox(
          width: 10,
        ),
        Text(
          'comments'.tr,
          style: text_style_medium,
        ),
        Expanded(
          flex: 1,
          child: Column(
            // mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Divider(
                color: Colors.white,
                indent: 8,
                endIndent: 10,
                // height: 5,
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: roomCont?.openHideComment,
          child: Icon(
            (roomCont?.openComments.value ?? false) ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
            color: Colors.white,
          ),
        ),
        SizedBox(
          width: Utils.iphoneSize(10, height: false),
        ),
        GestureDetector(
          onTap: () {
            if (dummy) {
              return;
            }
            UserListController userListCont = Get.find<UserListController>();
            userListCont.loadingAdmins.value = true;
            userListCont.getAdminsUsers();
            Get.to(() => const RoomAdminsListScreen());
          },
          child: const Icon(
            Icons.admin_panel_settings_rounded,
            size: 20,
            color: Colors.white,
          ),
        ),
        SizedBox(
          width: Utils.iphoneSize(10, height: false),
        ),
        !dummy
            ? Obx(
                () => controller.canShowButtons(role: 'all')
                    ? GestureDetector(
                        onTap: () {
                          if (dummy) {
                            return;
                          }
                          UserListController userListCont = Get.find<UserListController>();
                          userListCont.loadingBlocked.value = true;
                          userListCont.getBlockedUsers();
                          Get.to(() =>  RoomBlackListScreen());
                        },
                        child: Column(
                          children: [
                            Image.asset(
                              'assets/images/block.png',
                              width: 20,
                            ),
                            // Text(
                            //   'block list'.tr,
                            //   style: const TextStyle(
                            //     color: Colors.white,
                            //     fontSize: 9,
                            //   ),
                            // )
                          ],
                        ),
                      )
                    : const SizedBox(),
              )
            : const SizedBox(),
        const SizedBox(
          width: 10,
        )
      ],
    );
  }
}
