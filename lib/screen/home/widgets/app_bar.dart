import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:alma_chat/widgets/profile_image_with_gif_fram.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../host_management/style.dart';
import '../../room/widgets/user_badges.dart';
import '../controller/bottom_bar_controller.dart';
import '../controller/home_controller.dart';

class MyAppBar extends GetView<AppController> {
  // User user = User.fromJson(jsonDecode(StorageController().user));
  // final User user = Get.find<AppController>().user!;
  // final partyController = Get.find<PartyController>();

  final double height;
  final bool sizedBox;

  // Country country = Country.fromJson(jsonDecode(StorageController().country));

  const MyAppBar({required this.height, required this.sizedBox, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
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
            image: DecorationImage(
              image: AssetImage(
                'assets/images/app_bar.png',
              ),
              fit: BoxFit.cover,
              opacity: 0.35,
              colorFilter: ColorFilter.linearToSrgbGamma(),
            ),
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
                            user: controller.user,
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
                                        Utils.fullName(user: controller.user),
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
                                      'iD: ${controller.user?.uID}',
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
                                          Clipboard.setData(ClipboardData(text: controller.user?.uID.toString()??''));
                                          Utils.showToast(
                                            'copied'.tr,
                                          );
                                        }),
                                    // const SizedBox(
                                    //   width: 5,
                                    // ),
                                    Get.locale == const Locale('ar')
                                        ? Text(
                                            '${controller.user?.country?.nameAr}',
                                            style: text_style_medium,
                                          )
                                        : Text(
                                            '${controller.user?.country?.nameEn}',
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
                                                path:
                                                    '${controller.user?.country?.flag}',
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
                            UserBadges(user: controller.user)
                            // Row(
                            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            //   children: [
                            //     SizedBox(
                            //       width:
                            //           MediaQuery.of(context).size.width * 0.144,
                            //       height: MediaQuery.of(context).size.height *
                            //           0.018,
                            //       child: getLevel(
                            //         controller
                            //             .user?.attractionProgress?.currentLevel,
                            //       ),
                            //     ),
                            //     Padding(
                            //       padding: const EdgeInsets.only(right: 8.0),
                            //       child: SizedBox(
                            //         width: MediaQuery.of(context).size.width *
                            //             0.123,
                            //         height: MediaQuery.of(context).size.height *
                            //             0.02,
                            //         child: getVipLevel(
                            //           user: controller.user,
                            //         ),
                            //       ),
                            //     ),
                            //   ],
                            // ),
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
                                    ///dummy product
                                    // StoreProduct dummyProduct = StoreProduct();
                                    // dummyProduct.image =
                                    //     'assets/images/default_bg_image.gif';
                                    // dummyProduct.nameAr = 'خلفية الأسد';
                                    // dummyProduct.nameEn = 'lion backGround';
                                    // dummyProduct.period = 10;
                                    // Get.dialog(
                                    // CongratsBuy(
                                    //   product: dummyProduct,
                                    // ),
                                    // );
                                    Get.toNamed(AppRoute.Trophy);
                                  },
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        'assets/mic-trophy/cup.gif',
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
              SizedBox(
                height: sizedBox
                    ? Utils.iphoneSize(
                        10,
                        height: true,
                      )
                    : Utils.iphoneSize(
                        1,
                        height: true,
                      ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
