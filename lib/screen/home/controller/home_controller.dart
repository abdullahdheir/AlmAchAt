import 'package:alma_chat/Repository/user_repository.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/injections.dart';
import 'package:alma_chat/screen/auth/auth_controller.dart';
import 'package:alma_chat/screen/home/controller/bottom_bar_controller.dart';
import 'package:alma_chat/screen/home/screens/follow.dart';
import 'package:alma_chat/screen/home/screens/party/screen/party.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../Model/room.dart';
import '../../../Repository/room_repo.dart';

class HomeController extends GetxController {
  RxInt selectedTab = 1.obs;
  final appController = Get.find<AppController>();
  final authController = Get.find<AuthController>();

  final roomRepository = sl<RoomRepository>();
  final userRepository = sl<UserRepository>();

  // final Rx<InternetConnectionStatus> connectionStatus =
  //     (InternetConnectionStatus.connected).obs;
  List<Widget> tabPages = [
    // const Countries(),
    const Party(),
    const Follow(),
    // const PartyByCountry()
  ];

  updateSelectedTab(val) {
    selectedTab.value = val;
  }

  @override
  void onInit() {
    getMyRoom();
    getUnreadMessagesCount();
    super.onInit();
  }

  final Rx<Room?> myRoom = Room().obs;
  RxBool isLoading = false.obs;
  RxBool hasRoom = false.obs;

  getUnreadMessagesCount() async {
    final response = await userRepository.getUnreadMessagesCount();

    response.fold((l) {
      if (l != null) {
        final bottomController = Get.find<BottomController>();
        bottomController.unreadMessagesCount.value = l;
        bottomController.update();
      }
      log(l);
    }, (r) => {});
  }

  getMyRoom() async {
    isLoading.value = true;
    final response = await roomRepository.getMyRoom();
    response.fold(
        (l) => {
              myRoom.value = l,
              hasRoom.value = true,
              isLoading.value = false,
            },
        (r) => {
              // myRoom.value = null,
              hasRoom.value = false,
              isLoading.value = false,
            });
  }
}
