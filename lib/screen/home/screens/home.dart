// ignore_for_file: prefer_const_constructors

import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/screen/home/screens/home_screen.dart';
import 'package:alma_chat/screen/posts/controller/posts_controller.dart';
import 'package:alma_chat/screen/posts/screen/posts_screen.dart';
import 'package:alma_chat/screen/posts/widgets/posts_bottom_bar.dart';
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
 final postsController = Get.find<PostsController>();
  final pages = [
    HomeScreen(),
    Profile(),
    OuterChatsScreen(),
    // PostsScreen(),
   // const SystemMessagesScreen(),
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
           
            
             bottomNavigationBar: 
             Obx(() =>   CurvedNavigationBar(
                animationCurve: Curves.linearToEaseOut,
                onTap: (value) {
                  bottomController.selectedIndex.value = value;
                  if (value == 1) {
                    profileController.refreshProfile();

                    ///indexer for friend list
                    profileController.friendsIndexer.value = 0;
                  }
                },
                items:getBottomBarItems(context),
              )),
             // Obx(() => postsController.isTextInputView.value?
            // PostsButtomBar()
            // :GetBuilder<BottomController>(builder: (c) {
            //   return CurvedNavigationBar(
            //     animationCurve: Curves.linearToEaseOut,
            //     onTap: (value) {
            //       bottomController.selectedIndex.value = value;
            //       if (value == 1) {
            //         profileController.refreshProfile();

            //         ///indexer for friend list
            //         profileController.friendsIndexer.value = 0;
            //       }
            //     },
            //     items:getBottomBarItems(context),
            //   );
            // })),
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


}
