import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/injections.dart';
import 'package:alma_chat/screen/home/screens/follow.dart';
import 'package:alma_chat/screen/home/screens/party/screen/party.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/room.dart';
import '../../../Repository/room_repo.dart';

class HomeController extends GetxController with GetSingleTickerProviderStateMixin{
  RxInt selectedTab = 1.obs;
  final appController = Get.find<AppController>();
  final roomRepository = sl<RoomRepository>();
  late TabController tabController;
  int j =0;
  List<Color> btnColors = [const Color(0xffFF23B0),
    const Color(0xffee7dc5)];

  // final Rx<InternetConnectionStatus> connectionStatus =
  //     (InternetConnectionStatus.connected).obs;
  List<Widget> tabPages = [
    // const Countries(),
    const Party(),
    const Follow(),
    // const PartyByCountry()
  ];

  updateSelectedTab(val) {
    //selectedTab.value = val;

  }
  btnColorSelect(int i){
    if(i ==0){
      j=0;
      btnColors[0] = const Color(0xffFF23B0);
      btnColors[1] = const Color(0xffee7dc5);
      update();
    }
    else{
      j =1;
      btnColors[1] = const Color(0xffFF23B0);
      btnColors[0] = const Color(0xffee7dc5);
      update();
    }
  }
  @override
  void onInit() {
    getMyRoom();
    tabController = TabController(length: 2, vsync: this);
    super.onInit();
  }

  final Rx<Room?> myRoom = Room().obs;
  RxBool isLoading = false.obs;
  RxBool hasRoom = false.obs;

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
