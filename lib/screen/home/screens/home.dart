// ignore_for_file: prefer_const_constructors

import 'package:alma_chat/screen/home/screens/home_screen.dart';
import 'package:alma_chat/screen/private_messages/outer/screens/outer_chats_screen.dart';
import 'package:alma_chat/screen/room/widgets/exit_room.dart';
import 'package:alma_chat/screen/system_messages/screen/system_messages_screen.dart';
import 'package:alma_chat/screen/user_profile/profile/screens/edit_profile.dart';
import 'package:alma_chat/screen/user_profile/profile/screens/profile.dart';
import 'package:alma_chat/widgets/exit_dialog.dart';
import 'package:draggable_fab/draggable_fab.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../games/game_screen.dart';
import '../../room/screens/minimized_room.dart';
import '../controller/bottom_bar_controller.dart';
import '../controller/home_controller.dart';
import '../widgets/bottom_bar.dart';

class Home extends GetView<HomeController> {
  Home({Key? key}) : super(key: key);

  final bottomController = Get.find<BottomController>();

  final pages = [
    GameScreen(),
    const SystemMessagesScreen(),
    HomeScreen(),
    OuterChatsScreen(),
    Profile(),
    EditProfile()
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => WillPopScope(
        onWillPop: () async {
          Get.dialog(exitAppDialog(true));
          return true;
        },
        child: Scaffold(
          extendBody: true,
          resizeToAvoidBottomInset: true,
          bottomNavigationBar: BottomBar(),
          body: pages[bottomController.selectedIndex.value],
          floatingActionButton: Visibility(
            visible: controller.appController.activeRoom,
            child: DraggableFab(
              child: MinimizedRoom(),
            ),
          ),
        ),
      ),
    );
  }
}
