import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GiftBanner extends GetView<RoomChatController> {
  const GiftBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.activeBanner.value != null
          ? Container(
              height: 150,
              margin: const EdgeInsets.only(top: 70),
              child: Material(
                elevation: 0,
                color: Colors.transparent,
                child: Align(
                  alignment: Alignment.topCenter,
                  child: TweenAnimationBuilder(
                    duration: const Duration(seconds: 1),
                    builder: (context, value, child) => AnimatedSlide(
                      offset: value,
                      duration: const Duration(seconds: 1),
                      child: banner(),
                    ),
                    tween: Tween<Offset>(
                        begin: const Offset(-1, 0), end: Offset.zero),
                  ),
                ),
              ),
            )
          : const SizedBox(),
    );
  }

  banner() {
    return GestureDetector(
      onTap: () async {
        controller.goToRoomFromPublicGift(
            roomUid: controller.activeBanner.value?.roomUid.toString());
      },
      child: Stack(children: [
        Positioned(
            top: 38,
            right: 18,
            child: Container(
                width: 55,
                height: 55,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                        image: MyImage(
                          path: controller
                              .activeBanner.value?.sender?.profileImage,
                        ).myImageProvider(),
                        fit: BoxFit.fill)))),
        Image.asset(
          'assets/images/2222.png',
        ),
        Positioned(
          top: 35,
          right: 90,
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: SizedBox(
              width: Get.width,
              child: Row(
                children: [
                  Column(
                    children: [
                      Text(
                        '${controller.activeBanner.value?.sender?.firstName} ${controller.activeBanner.value?.sender?.lastName}',
                        style: const TextStyle(
                            fontSize: 17,
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'أرسل ${controller.activeBanner.value?.reciever}',
                        style: text_style_medium,
                      )
                    ],
                  ),
                  FittedBox(
                    child: Container(
                      width: Utils.iphoneSize(48, height: false),
                      height: Utils.iphoneSize(48, height: false),
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              fit: BoxFit.fill,
                              image: MyImage(
                                path: controller.activeBanner.value?.gifIcon,
                              ).myImageProvider())),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    'X',
                    style: TextStyle(
                        color: Colors.yellow[500],
                        fontSize: 17,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    '${controller.activeBanner.value?.count}',
                    style: TextStyle(
                        color: Colors.yellow[500],
                        fontSize: 40,
                        fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
