import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/screen/room/widgets/room_settings_dialog.dart';
import 'package:alma_chat/screen/room/widgets/share_room.dart';
import 'package:alma_chat/screen/room/widgets/show_members.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/services/clipboard.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart' as intl;

import '../controller/deep_link_shared.dart';
import '../style.dart';
import 'exit_room.dart';
import 'room_transactions.dart';

class RoomAppBar extends StatelessWidget {
  final bool dummy;

  const RoomAppBar({required this.dummy, super.key});

  @override
  Widget build(BuildContext context) {
    RoomChatController? controller;
    if (!dummy) {
      controller = Get.find<RoomChatController>();
    }
    return AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        flexibleSpace: SafeArea(
          child: Obx(
            () => Container(
              width: MediaQuery.of(context).size.width,
              // padding: const EdgeInsets.symmetric(horizontal:0, vertical: 0),
              child:
                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      _roomImage(controller),
                      _adminNumber(context, controller!),
                    ],
                  ),
                ),

                Expanded(
                  flex: 5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _appBarTitle(controller.room.value?.name ??
                                    'room name'.tr),
                                const SizedBox(
                                  height: 5,
                                ),
                                Row(children: [
                                  _appBarTitle(
                                      'ID: ${controller.room.value?.uID ?? '12345'}'),
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  GestureDetector(
                                      onTap: () {
                                        Clipboard.setData(ClipboardData(
                                            text: controller?.room.value?.uID
                                                    .toString() ??
                                                ''));
                                        Utils.openSnackBar(
                                            title: 'copied'.tr,
                                            message: controller?.room.value?.uID
                                                    .toString() ??
                                                '');
                                      },
                                      child: const Icon(
                                        FontAwesomeIcons.copy,
                                        size: 13,
                                        color: Colors.white,
                                      )),
                                ]),
                              ],
                            ),
                          ),
                          if (!dummy)
                            _roomOptions(controller)
                          else
                            const SizedBox(),
                        ],
                      ),
                      Container(
                        width: Get.width,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(35),
                            color: Colors.white24),
                        child: Text(
                          controller.room.value?.pinnedMessage ??
                              'pinned message'.tr,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      !dummy
                          ? _coinCount(
                              context, controller.room.value?.coins, controller)
                          : const SizedBox(),
                    ],
                  ),
                ),
              ]),
            ),
          ),
        ));
  }

  _coinCount(BuildContext context, count, RoomChatController controller) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 0),
      child: Row(mainAxisAlignment: MainAxisAlignment.end, children: [
        const SizedBox(
          width: 5,
        ),
        Text(
          'Support record'.tr,
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
        const SizedBox(
          width: 5,
        ),
        InkWell(
          onTap: () {
            _transactionList(context);
          },
          child: Container(
            height: 25,
            width: 25,
            child: Image.asset(
              'assets/rooms/Layer_2.png',
              width: 25,
              height: 25,
            ),
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        Text(
            intl.NumberFormat.compactCurrency(decimalDigits: 2, symbol: '')
                .format(count),
            style: const TextStyle(color: Colors.white)),
        const SizedBox(
          width: 5,
        ),
        SizedBox(
          width: 15,
          child: Image.asset('assets/images/coin.png'),
        ),
        const SizedBox(
          width: 5,
        ),
        _userNumber(context, controller),
        const SizedBox(
          width: 5,
        ),
      ]),
    );
  }

  _roomOptions(controller) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Visibility(
            visible: controller.room.value?.ownerId ==
                controller.appController.user?.id,
            child: _iconButton(
                onPressed: () {
                  Get.dialog(RoomSettingsDialog());
                  // Get.toNamed(AppRoute.ROOM_SETTINGS);
                },
                icon: FontAwesomeIcons.gear),
          ),
          _iconButton(
              onPressed: () {
                if (dummy) {
                  return;
                }
                Get.put(DeepLinkShared());
                Get.dialog(
                  const ShareRoom(),
                );
              },
              icon: FontAwesomeIcons.solidShareFromSquare),
          _iconButton(
              onPressed: () async {
                if (dummy) {
                  return;
                } else {
                  await controller?.minimizeRoom();
                }
              },
              icon: FontAwesomeIcons.minimize),
          _iconButton(
              onPressed: () {
                if (dummy) {
                  return;
                }
                Get.dialog(exitRoom(controller?.room.value, false));
              },
              icon: FontAwesomeIcons.powerOff),
        ],
      ),
    );
  }

  _roomImage(RoomChatController? controller) {
    return Container(
        width: 75,
        height: 75,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          gradient: profileImage,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                fit: BoxFit.contain,
                image: MyImage(
                  //     height: 75,
                  // width: 75,
                  // fit: BoxFit.contain,
                  path: controller?.room.value?.image,
                ).myImageProvider(),
              )),
        ));
  }

  _appBarTitle(String? text) {
    return Text(
      text ?? '',
      style: const TextStyle(color: Colors.white),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  _iconButton({required Function() onPressed, required IconData icon}) {
    return SizedBox(
        width: 30,
        child: IconButton(
            onPressed: onPressed,
            icon: Icon(
              icon,
              color: buttonsColor,
              size: 20,
            )));
  }

  _transactionList(BuildContext context) {
    showModalBottomSheet(
        useSafeArea: true,
        isScrollControlled: true,
        backgroundColor: Colors.black54,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10), topRight: Radius.circular(10))),
        context: context,
        builder: (context) => const RoomTransaction());
  }

  _userNumber(context, RoomChatController controller) {
    return InkWell(
      onTap: () {
        showUserMembers(context, controller);
      },
      child: Container(
        height: 40,
        width: 35,
        decoration: const BoxDecoration(
            color: Color(0xffE118A9),
            borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(12),
                bottomLeft: Radius.circular(12))),
        child: GetBuilder<RoomChatController>(
            init: controller,
            builder: (controller) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(
                    height: 5,
                  ),
                  Image.asset(
                    'assets/rooms/Layer_3.png',
                    //width: 30,height: 30,
                  ),
                  Text('${controller.room.value?.members?.length}',
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 11)),
                ],
              );
            }),
      ),
    );
  }

  _adminNumber(context, RoomChatController controller) {
    return InkWell(
      onTap: () {
        showAdminMembers(context, controller);
      },
      child: Container(
        height: 32,
        width: 43,
        decoration: const BoxDecoration(
            color: Color(0xffE118A9),
            borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(12),
                bottomLeft: Radius.circular(12))),
        child: Image.asset('assets/rooms/Layer_1.png'),
      ),
    );
  }
}
