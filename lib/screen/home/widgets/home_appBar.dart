import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/home/controller/bottom_bar_controller.dart';
import 'package:alma_chat/screen/home/controller/home_controller.dart';
import 'package:alma_chat/screen/home/screens/follow.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:alma_chat/screen/home/screens/party/screen/party.dart';
import 'package:alma_chat/screen/home/widgets/room_type.dart';
import 'package:alma_chat/screen/host_management/style.dart';
import 'package:alma_chat/screen/room/widgets/user_badges.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:alma_chat/widgets/profile_image_with_gif_fram.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'adds_banner_widget.dart';

homeAppBar(BuildContext context, User user) {
  HomeController homeController = Get.put(HomeController());
  return PreferredSize(
    preferredSize: const Size.fromHeight(270),
    child: AppBar(
      foregroundColor: Colors.white,
      backgroundColor: Colors.transparent,
      flexibleSpace: Directionality(
        textDirection: Get.locale == const Locale('ar')
            ? TextDirection.rtl
            : TextDirection.rtl,
        child: SizedBox(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: 135,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: addsBanner(),
                ),
              ),
              SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Container(
                    width: double.infinity,
                    height: 125,
                    decoration: const BoxDecoration(
                      color: Color(0xffffffff),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.purple,
                            offset: Offset(0, 2),
                            blurRadius: 60)
                      ],
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(15),
                          bottomRight: Radius.circular(15)),
                    ),
                  )),
              SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Container(
                    width: double.infinity,
                    height: 120,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(colors: [
                        Color(0xcd7a05f8),
                        Color(0xcddf02f8),
                      ]),
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(15),
                          bottomRight: Radius.circular(15)),
                    ),
                  )),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 40),
                        width: 50,
                        height: 50,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                        ),
                        child: ProfileImageWithGifFrame(
                          width: 60,
                          height: 60,
                          user: user,
                          ifEdited: false,
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(
                            height: 40,
                          ),
                          Container(
                            constraints: const BoxConstraints(
                              maxWidth: 105,
                            ),
                            child: Text(
                              Utils.fullName(user: user),
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              GestureDetector(
                                  child: const Icon(
                                    Icons.copy,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                  onTap: () {
                                    Clipboard.setData(ClipboardData(
                                        text: user.uID.toString()));
                                    Utils.showToast(
                                      'copied'.tr,
                                    );
                                  }),
                              const SizedBox(
                                width: 5,
                              ),
                              Text(user.uID.toString(),
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700)),
                              const SizedBox(
                                width: 10,
                              ),
                            ],
                          ),
                          UserBadges(user: user),
                        ],
                      ),

                      // const Spacer(),
                    ],
                  ),
                  GetBuilder<HomeController>(
                    builder: (homeController) {
                      return Expanded(
                        child: Column(
                          children: [
                            const SizedBox(
                              height: 40,
                            ),
                            AppBarCustomButton(
                              txt: 'agencys'.tr,
                              onTap: () {
                                //Get.to(()=>const Party());

                                Get.toNamed(AppRoute.Agency);
                              },
                              btnColor: homeController.btnColors[0],
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            AppBarCustomButton(
                              txt: 'family'.tr,
                              onTap: () {
                                //Get.to(()=>const Follow());

                                homeController.btnColorSelect(1);
                                homeController.tabController.index = 1;
                              },
                              btnColor: homeController.btnColors[1],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  Container(
                    height: 90,
                    margin: const EdgeInsets.symmetric(vertical: 20),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.35,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Flexible(
                              flex: 1,
                              child: InkWell(
                                onTap: () {
                                  Get.toNamed(
                                    AppRoute.NOTIFICATIONS,
                                  );
                                },
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      'assets/images/notifi.gif',
                                      width: MediaQuery.of(context).size.width /
                                          10.4,
                                      height:
                                          MediaQuery.of(context).size.width /
                                              10.4,
                                    ),
                                    Text(
                                      'الاشعارات'.tr,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 7,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Flexible(
                              child: InkWell(
                                onTap: () {
                                  Get.toNamed(AppRoute.DIRECT_SUPPORT);
                                },
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      'assets/mic-trophy/support.gif',
                                      width: MediaQuery.of(context).size.width /
                                          10.4,
                                      height:
                                          MediaQuery.of(context).size.width /
                                              10.4,
                                    ),
                                    Text(
                                      'direct support'.tr,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 9,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            // Flexible(
                            //   child: FittedBox(
                            //     child: InkWell(
                            //       onTap: () {
                            //         Get.toNamed(AppRoute.Trophy);
                            //       },
                            //       child: Column(
                            //         children: [
                            //           Image.asset(
                            //             'assets/mic-trophy/كأس.gif',
                            //             width:
                            //                 MediaQuery.of(context).size.width /
                            //                     10.4,
                            //             height:
                            //                 MediaQuery.of(context).size.width /
                            //                     10.4,
                            //           ),
                            //           Text(
                            //             'trophy'.tr,
                            //             style: const TextStyle(
                            //               color: Colors.white,
                            //               fontSize: 9,
                            //             ),
                            //           ),
                            //         ],
                            //       ),
                            //     ),
                            //   ),
                            // ),
                            Flexible(
                              child: FittedBox(
                                child: InkWell(
                                  onTap: () async {
                                    var controller = Get.find<HomeController>();
                                    final partyController =
                                        Get.find<PartyController>();
                                    if (controller.hasRoom.value) {
                                      await partyController.joinToRoom(
                                          room: controller.myRoom.value);
                                    } else {
                                      Get.toNamed(AppRoute.CREATE_ROOM);
                                    }
                                  },
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        'assets/mic-trophy/mic.gif',
                                        width:
                                            MediaQuery.of(context).size.width /
                                                10.4,
                                        height:
                                            MediaQuery.of(context).size.width /
                                                10.4,
                                      ),
                                      Text(
                                        'room'.tr,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 9,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 4),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class AppBarCustomButton extends StatelessWidget {
  final String txt;
  void Function()? onTap;
  final Color btnColor;

  AppBarCustomButton({required this.txt, required this.btnColor, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        width: 82,
        height: 30,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            color: btnColor, borderRadius: BorderRadius.circular(15)),
        child: Text(
          txt,
          style: const TextStyle(
              color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

homeAppBar1(BuildContext context, User user) {
  final height = Get.height;
  return PreferredSize(
    preferredSize: const Size.fromHeight(100),
    child: AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      flexibleSpace: Container(
        padding: const EdgeInsets.only(
          bottom: 4,
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Color.fromRGBO(215, 156, 248, 1),
              spreadRadius: 10,
              blurRadius: 10,
            ),
          ],
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(22),
            bottomRight: Radius.circular(22),
          ),
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(25),
              bottomRight: Radius.circular(25),
            ),
            gradient: gradientAppBar,
          ),
          height: height - 30,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Directionality(
                textDirection: TextDirection.rtl,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () async {
                            BottomController bottomController =
                                Get.find<BottomController>();
                            bottomController.selectedIndex.value = 4;
                          },
                          child: ProfileImageWithGifFrame(
                            width: 30,
                            height: 30,
                            user: user,
                            ifEdited: false,
                          ),
                        ),
                        const SizedBox(
                          width: 15,
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: MediaQuery.of(context).size.width / 3.5,
                              child: Row(
                                children: [
                                  Flexible(
                                    child: FittedBox(
                                      child: Text(
                                        Utils.fullName(user: user),
                                        style: text_style_medium.copyWith(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: Utils.iphoneSize(5, height: true),
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width / 2.4,
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    Text(
                                      'iD: ${user.uID}',
                                      style: text_style_medium,
                                    ),
                                    GestureDetector(
                                        child: Container(
                                          height: 23,
                                          width: 23,
                                          decoration: const BoxDecoration(
                                            image: DecorationImage(
                                              // scale: 0.8,
                                              image: AssetImage(
                                                "assets/homecats/copy.png",
                                              ),
                                            ),
                                          ),
                                        ),
                                        onTap: () {
                                          Clipboard.setData(ClipboardData(
                                              text: user.uID.toString()));
                                          Utils.showToast(
                                            'copied'.tr,
                                          );
                                        }),
                                    // const SizedBox(
                                    //   width: 5,
                                    // ),
                                    Get.locale == const Locale('ar')
                                        ? Text(
                                            '${user.country?.nameAr}',
                                            style: text_style_medium,
                                          )
                                        : Text(
                                            '${user.country?.nameEn}',
                                            style: text_style_medium,
                                          ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    CircleAvatar(
                                      radius: 8,
                                      child: Container(
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            image: DecorationImage(
                                              fit: BoxFit.fill,
                                              scale: 0.5,
                                              image: MyImage(
                                                path: '${user.country?.flag}',
                                              ).myImageProvider(),
                                            )),
                                      ),
                                      // backgroundImage:
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              height: Utils.iphoneSize(5, height: true),
                            ),
                            UserBadges(user: user)
                          ],
                        ),
                      ],
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width / 3.2,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: InkWell(
                                onTap: () {
                                  Get.toNamed(AppRoute.DIRECT_SUPPORT);
                                },
                                child: Column(
                                  children: [
                                    Image.asset(
                                      'assets/mic-trophy/support.gif',
                                      width: MediaQuery.of(context).size.width /
                                          10.4,
                                      height:
                                          MediaQuery.of(context).size.width /
                                              10.4,
                                    ),
                                    // SizedBox(
                                    //   height:
                                    //       MediaQuery.of(context).size.width / 40,
                                    // ),
                                    Text(
                                      'direct support'.tr,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 9,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Flexible(
                              child: FittedBox(
                                child: InkWell(
                                  onTap: () {
                                    Get.toNamed(AppRoute.Trophy);
                                  },
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        'assets/mic-trophy/كأس.gif',
                                        width:
                                            MediaQuery.of(context).size.width /
                                                10.4,
                                        height:
                                            MediaQuery.of(context).size.width /
                                                10.4,
                                      ),
                                      SizedBox(
                                        height:
                                            MediaQuery.of(context).size.width /
                                                40,
                                      ),
                                      Text(
                                        'trophy'.tr,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 9,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Flexible(
                              child: FittedBox(
                                child: InkWell(
                                  onTap: () async {
                                    var controller = Get.find<HomeController>();
                                    final partyController =
                                        Get.find<PartyController>();
                                    if (controller.hasRoom.value) {
                                      // partyController.selectedRoom.value =
                                      // controller.myRoom.value;
                                      // Get.toNamed(AppRoute.ROOM_CHAT);
                                      await partyController.joinToRoom(
                                        room: controller.myRoom.value,
                                      );
                                    } else {
                                      Get.toNamed(AppRoute.CREATE_ROOM);
                                    }
                                  },
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        'assets/mic-trophy/mic.gif',
                                        width:
                                            MediaQuery.of(context).size.width /
                                                10.4,
                                        height:
                                            MediaQuery.of(context).size.width /
                                                10.4,
                                      ),
                                      SizedBox(
                                        height:
                                            MediaQuery.of(context).size.width /
                                                40,
                                      ),
                                      Text(
                                        'room'.tr,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 9,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
