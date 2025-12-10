import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/screen/user_profile/profile/controller/profile_controller.dart';
import 'package:alma_chat/screen/user_profile/widgets/bar_profile.dart';
import 'package:alma_chat/widgets/card_in_profile_details.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/drag_down.dart';

class ScreenProfileDetails extends GetView<ProfileController> {
  const ScreenProfileDetails({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: Colors.black,
          image: DecorationImage(
            fit: BoxFit.fill,
            opacity: 0.3,
            image: MyImage(
              path: controller.user.value.coverImage,
              defaultPath: 'assets/images/13_1200x630_bg.jpg',
            ).myImageProvider(),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BarProfile(),
              Stack(
                children: [
                  Container(
                    height: Get.height / 1.3,
                    width: Get.width,
                    decoration: const BoxDecoration(
                      // color: Colors.red,
                      borderRadius:
                          BorderRadius.vertical(bottom: Radius.circular(30)),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          CardInProfileDetails(
                            userItems: controller.fullUser.value?.friends,
                            textColor: Colors.white,
                            key: const ValueKey('1'),
                            name: 'friends with'.tr,
                            image: 'assets/homecats/special-guest.svg',
                            linearGradient: specialGuestBar,
                            colorForShadow:
                                const Color.fromRGBO(230, 185, 128, 0.22),
                          ),
                          CardInProfileDetails(
                            roomsItems: controller.fullUser.value?.rooms,
                            textColor: Colors.white,
                            key: const ValueKey('2'),
                            name: 'rooms joined to'.tr,
                            image: 'assets/homecats/room-iv-joined.svg',
                            linearGradient: roomIJoinedBar,
                            colorForShadow:
                                const Color.fromRGBO(161, 140, 209, 0.22),
                          ),
                          CardInProfileDetails(
                            giftsItems: controller.frequentGifts,
                            textColor: Colors.white,
                            key: const ValueKey('3'),
                            name: 'most received gifts'.tr,
                            image: 'assets/homecats/gift-recived.svg',
                            linearGradient: giftReceivedBar,
                            colorForShadow:
                                const Color.fromRGBO(255, 154, 158, 0.22),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 1,
                    right: 1,
                    child: Container(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.vertical(
                              bottom: Radius.circular(30)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black38,
                              blurRadius: 6,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: dragButton(0)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
