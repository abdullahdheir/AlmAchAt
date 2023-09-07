// ignore_for_file: prefer_const_constructors

import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/screen/home/screens/home_screen.dart';
import 'package:alma_chat/screen/private_messages/outer/screens/outer_chats_screen.dart';
import 'package:upgrader/upgrader.dart';
import 'package:alma_chat/screen/system_messages/screen/system_messages_screen.dart';
import 'package:alma_chat/screen/user_profile/profile/screens/edit_profile.dart';
import 'package:alma_chat/screen/user_profile/profile/screens/profile.dart';
import 'package:alma_chat/widgets/exit_dialog.dart';
import 'package:draggable_fab/draggable_fab.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Service/util.dart';
import '../../../widgets/profile_image_with_gif_fram.dart';
import '../../games/game_screen.dart';
import '../../room/screens/minimized_room.dart';
import '../../splash/screen/splash.dart';
import '../../user_profile/profile/controller/profile_controller.dart';
import '../controller/bottom_bar_controller.dart';
import '../controller/home_controller.dart';
import '../widgets/bottom_bar.dart';
import '../widgets/custum_bottom_bar.dart';

class Home extends GetView<HomeController> {
  Home({Key? key}) : super(key: key);
  final ProfileController profileController = Get.find<ProfileController>();
  final bottomController = Get.find<BottomController>();

  final pages = [
    HomeScreen(),
    Profile(),
    OuterChatsScreen(),
    const SystemMessagesScreen(),
    GamesScreen(),
    EditProfile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => WillPopScope(
        onWillPop: () async {
          Get.dialog(exitAppDialog(true));
          return true;
        },
        child: UpgradeAlert(
          upgrader: Upgrader(
              canDismissDialog: false,
              showIgnore: false,
              durationUntilAlertAgain: Duration(milliseconds: 500),
              onUpdate: () {
                Get.off(Splash());
                return true;
              },
              showLater: false,
              messages: UpgraderMessages(
                code: "ar",
              ),
              languageCode: "ar"),
          child: Scaffold(
            extendBody: true,
            resizeToAvoidBottomInset: true,
            bottomNavigationBar: GetBuilder<BottomController>(builder: (c) {
              return CurvedNavigationBar(
                animationCurve: Curves.linearToEaseOut,
                onTap: (value) {
                  print(value);
                  bottomController.selectedIndex.value = value;
                  if (value == 1) {
                    profileController.refreshProfile();

                    ///indexer for friend list
                    profileController.friendsIndexer.value = 0;
                  }
                },
                items: _getBottomBar(context),
              );
            }),
            body: pages[bottomController.selectedIndex.value],
            floatingActionButton: Visibility(
              visible: controller.appController.activeRoom,
              child: DraggableFab(
                child: MinimizedRoom(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  _getBottomBar(context) {
    final appController = Get.find<AppController>();
    return [
      Container(
        margin: EdgeInsets.only(bottom: 26),
        child: InkWell(
          // onTap: () => bottomController.selectedIndex.value = 0,
          child: SizedBox(
            height: MediaQuery.of(context).size.height / 12,
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      height: MediaQuery.of(context).size.height / 13.50,
                      width: MediaQuery.of(context).size.height / 13.50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.purple,
                      ),
                      padding: const EdgeInsets.all(5),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(
                            100,
                          ),
                        ),
                        border: Border.all(
                          color: Colors.white,
                          width: 3,
                        ),
                        image: DecorationImage(
                          image: AssetImage("assets/images/mainfram.gif"),
                          fit: BoxFit.cover,
                        ),
                      ),
                      height: MediaQuery.of(context).size.height / 14,
                      width: MediaQuery.of(context).size.height / 14,
                      child: CircleAvatar(
                        backgroundColor: Colors.transparent,
                        child: ClipRect(
                          child: Image.asset(
                            "assets/images/main.png",
                            height: MediaQuery.of(context).size.height / 19,
                            width: MediaQuery.of(context).size.height / 19,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
      SizedBox(
        height: MediaQuery.of(context).size.height / 10,
        width: MediaQuery.of(context).size.width / 7,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(
                  bottomController.selectedIndex.value == 1 ? 5 : 0),
              decoration: BoxDecoration(
                border: bottomController.selectedIndex.value == 1
                    ? Border.all(width: 2, color: Colors.white)
                    : null,
                color: bottomController.selectedIndex.value == 1
                    ? Colors.purple
                    : null,
                borderRadius: BorderRadius.all(
                  Radius.circular(
                    100,
                  ),
                ),
              ),
              height: MediaQuery.of(context).size.height /
                  (bottomController.selectedIndex.value == 1 ? 15.5 : 21.5),
              width: MediaQuery.of(context).size.height /
                  (bottomController.selectedIndex.value == 1 ? 15.5 : 21.5),
              child: ClipRect(
                child: ProfileImageWithGifFrame(
                  width: MediaQuery.of(context).size.height / 18.5,
                  height: MediaQuery.of(context).size.height / 18.5,
                  user: appController.user!,
                  ifEdited: false,
                ),
              ),
            ),
            SizedBox(
              height: Utils.iphoneSize(10, height: true),
            ),
            if (bottomController.selectedIndex.value != 1)
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    "profile".tr,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
      InkWell(
        // onTap: () => bottomController.selectedIndex.value = 2,
        child: SizedBox(
          height: MediaQuery.of(context).size.height / 10,
          width: MediaQuery.of(context).size.width / 7,
          child: Stack(
            children: [
              Align(
                alignment: Alignment.center,
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(
                          bottomController.selectedIndex.value == 2 ? 5 : 0),
                      decoration: BoxDecoration(
                        border: bottomController.selectedIndex.value == 2
                            ? Border.all(width: 2, color: Colors.white)
                            : null,
                        color: bottomController.selectedIndex.value == 2
                            ? Colors.purple
                            : null,
                        borderRadius: BorderRadius.all(
                          Radius.circular(
                            100,
                          ),
                        ),
                      ),
                      height: MediaQuery.of(context).size.height /
                          (bottomController.selectedIndex.value == 2
                              ? 15.5
                              : 21.5),
                      width: MediaQuery.of(context).size.height /
                          (bottomController.selectedIndex.value == 2
                              ? 15.5
                              : 21.5),
                      child: ClipRect(
                        child: Image.asset(
                          "assets/images/privete.png",
                          width: MediaQuery.of(context).size.height / 18.5,
                          height: MediaQuery.of(context).size.height / 18.5,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: Utils.iphoneSize(10, height: true),
                    ),
                    if (bottomController.selectedIndex.value != 2)
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            "messages".tr,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              Obx(
                () => bottomController.noUnreadMessages()
                    ? const SizedBox()
                    : Positioned(
                        top: 0,
                        right: 0,
                        child: Container(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.red,
                          ),
                          padding: const EdgeInsets.all(6),
                          child: Text(
                            controller
                                .getUnreadMessagesCount(), // Replace with the actual count of unread messages
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ),
              ),

              // GetBuilder<AppController>(
              //   init: appController,
              //   builder: (controller) {
              //     log("Update this controller:");
              //     if (controller.unreadMessagesCount != null) {
              //       log("Count is: ${controller.unreadMessagesCount}");
              //     }
              //     return controller.noUnreadMessages()
              //         ? const SizedBox()
              //         : Positioned(
              //             top: 0,
              //             right: 0,
              //             child: Container(
              //               decoration: const BoxDecoration(
              //                 shape: BoxShape.circle,
              //                 color: Colors.red,
              //               ),
              //               padding: const EdgeInsets.all(6),
              //               child: Text(
              //                 controller
              //                     .getUnreadMessagesCount(), // Replace with the actual count of unread messages
              //                 style: const TextStyle(
              //                   color: Colors.white,
              //                   fontSize: 11,
              //                 ),
              //               ),
              //             ),
              //           );
              //   },
              // ),
            ],
          ),
        ),
      ),
      InkWell(
        // onTap: () => bottomController.selectedIndex.value = 3,
        child: SizedBox(
          height: MediaQuery.of(context).size.height / 10,
          width: MediaQuery.of(context).size.width / 7,
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(
                    bottomController.selectedIndex.value == 3 ? 5 : 0),
                decoration: BoxDecoration(
                  border: bottomController.selectedIndex.value == 3
                      ? Border.all(width: 2, color: Colors.white)
                      : null,
                  color: bottomController.selectedIndex.value == 3
                      ? Colors.purple
                      : null,
                  borderRadius: BorderRadius.all(
                    Radius.circular(
                      100,
                    ),
                  ),
                ),
                height: MediaQuery.of(context).size.height /
                    (bottomController.selectedIndex.value == 3 ? 15.5 : 21.5),
                width: MediaQuery.of(context).size.height /
                    (bottomController.selectedIndex.value == 3 ? 15.5 : 21.5),
                child: ClipRect(
                  child: Image.asset(
                    "assets/images/system.png",
                    width: MediaQuery.of(context).size.height / 23.5,
                    height: MediaQuery.of(context).size.height / 23.5,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              SizedBox(
                height: Utils.iphoneSize(10, height: true),
              ),
              if (bottomController.selectedIndex.value != 3)
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      "system messages".tr,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      InkWell(
        // onTap: () => bottomController.selectedIndex.value = 4,
        child: SizedBox(
          height: MediaQuery.of(context).size.height / 10,
          width: MediaQuery.of(context).size.width / 7,
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(
                    bottomController.selectedIndex.value == 4 ? 5 : 0),
                decoration: BoxDecoration(
                  border: bottomController.selectedIndex.value == 4
                      ? Border.all(width: 2, color: Colors.white)
                      : null,
                  color: bottomController.selectedIndex.value == 4
                      ? Colors.purple
                      : null,
                  borderRadius: BorderRadius.all(
                    Radius.circular(
                      100,
                    ),
                  ),
                ),
                height: MediaQuery.of(context).size.height /
                    (bottomController.selectedIndex.value == 4 ? 15.5 : 21.5),
                width: MediaQuery.of(context).size.height /
                    (bottomController.selectedIndex.value == 4 ? 15.5 : 21.5),
                child: ClipRect(
                  child: Image.asset(
                    "assets/images/game.png",
                    width: MediaQuery.of(context).size.height / 21.5,
                    height: MediaQuery.of(context).size.height / 21.5,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              SizedBox(
                height: Utils.iphoneSize(10, height: true),
              ),
              if (bottomController.selectedIndex.value != 4)
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      "games".tr,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    ];
  }
}
