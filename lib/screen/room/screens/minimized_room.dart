import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import '../../../Service/Debug/print.dart';
import '../../../Service/util.dart';

// final roomCont = Get.put(RoomChatController());

class MinimizedRoom extends GetView<PartyController> {
  const MinimizedRoom({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        height: Utils.iphoneSize(125, height: false),
        width: Utils.iphoneSize(135, height: false),
        decoration: BoxDecoration(
          border:
              Border.all(color: Colors.transparent.withOpacity(0.3), width: 2),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                  gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.black12, Colors.black87, Colors.black]),
                  borderRadius: BorderRadius.circular(24),
                  image: DecorationImage(
                    opacity: 0.8,
                    fit: BoxFit.cover,
                    image: MyImage(
                      path: controller.selectedRoom.value?.image,
                    ).myImageProvider(),
                  )),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _iconButton(
                    onPressed: () {
                      log('maximize');
                      controller.joinToRoom(
                          room: controller.selectedRoom.value);
                    },
                    icon: FontAwesomeIcons.maximize,
                  ),
                  _iconButton(
                      onPressed: () {
                        log('powerOff');
                        controller.appController.activeRoom = false;
                        RoomChatController roomChatCount =
                            Get.find<RoomChatController>();
                        roomChatCount.leave();
                      },
                      icon: FontAwesomeIcons.powerOff),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  _iconButton({required Function() onPressed, required IconData icon}) {
    return Card(
      color: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.transparent, width: 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: IconButton(
          onPressed: onPressed,
          icon: Icon(
            icon,
            color: Colors.white,
            size: 15,
          )),
    );
  }
}
