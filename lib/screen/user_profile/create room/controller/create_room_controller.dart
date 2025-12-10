import 'package:alma_chat/Model/room_type.dart';
import 'package:alma_chat/Repository/room_repo.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../Model/room.dart';
import '../../../../Model/subscription.dart';
import '../../../../Repository/subscription_repo.dart';
import '../../../../Service/util.dart';
import '../../../../app_controller.dart';
import '../../../home/controller/home_controller.dart';

class CreateRoomController extends GetxController {
  TextEditingController nameController = TextEditingController();
  TextEditingController pinnedMessageController = TextEditingController();
  TextEditingController welcomeMessageController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  HomeController homeController = Get.find<HomeController>();

  Rx<int> selectedMics = 6.obs;
  Rx<int> previousMicsCount = 6.obs;

  Rx<String?> image = 'assets/images/charctars/Group_1321317292.png'.obs;
  Rx<String?> bgCover = 'assets/homecats/logo.png'.obs;
  final RxBool agreed = false.obs;
  final RxBool newImage = false.obs;
  final RxBool newBgImage = false.obs;
  final RxBool hasFileImage = false.obs;
  final RxBool hasFileBgImage = false.obs;
  final RxList<RoomType?> allRoomTypes = <RoomType?>[].obs;
  RxBool isLoading = true.obs;
  RxBool isLive = true.obs;

  final AppController appController = Get.find<AppController>();
  final subscriptionRepository = SubscribtionRepository();
  final Rx<RoomType?> selectedRoomType = RoomType().obs;
  Rx<int> selectedRoomTypeId = 1.obs;
  final RxList<Subscription> subscriptions = <Subscription>[].obs;
  Rx<Room?> room = Room().obs;
  bool isUpdateRoom = false;

  ////==================================////

  RxBool editRoomName = false.obs;
  RxBool editRoomPinned = false.obs;
  RxBool editRoomWelcome = false.obs;
  RxBool editRoomPassword = false.obs;

  /////================================////

  @override
  void onInit() async {
    _getSubscription();
    if (appController.allRoomTypes.isEmpty) {
      await appController.fetchRoomTypes().then((va) {
        allRoomTypes.value = appController.allRoomTypes;
      });
    } else {
      allRoomTypes.value = appController.allRoomTypes;
    }
    final response = await RoomRepository().getMyRoom();
    response.fold((l) {
      room.value = l;
      isUpdateRoom = true;
      isLoading.value = false;
    }, (r) {
      room.value = Room();
      room.value!.mics = selectedMics.value;
      room.value!.type = selectedRoomTypeId.value;
      isLoading.value = false;
    });
    if (room.value?.live != null) {
      log(room.value?.live);
      if (room.value?.live == 1) {
        isLive.value = true;
      } else if (room.value?.live == 0) {
        isLive.value = false;
      }
    } else {
      room.value?.live = 1;
    }
    if (room.value?.name != null) {
      nameController.text = room.value!.name!;
    }
    if (room.value?.pinnedMessage != null) {
      pinnedMessageController.text = room.value!.pinnedMessage!;
    }
    if (room.value?.welcomeMessage != null) {
      welcomeMessageController.text = room.value!.welcomeMessage!;
    }
    if (room.value?.password != null) {
      passwordController.text = room.value!.password!;
    }
    if (room.value?.type != null) {
      selectedRoomTypeId.value = room.value!.type!;
      selectRoomType(selectedRoomTypeId.value.toString());
    }
    if (room.value?.mics != null) {
      if (room.value?.mics == 5 ||
          room.value?.mics == 8 ||
          room.value?.mics == 14) {
        selectedMics.value = room.value!.mics! + 1;
        previousMicsCount.value = room.value?.mics ?? 0;
      }
    }
    if (room.value?.image != null) {
      image.value = room.value!.image!;
    }
    if (room.value?.cover != null) {
      bgCover.value = room.value!.cover!;
    }
    super.onInit();
  }

  updateRoom() async {
      _updateRoom();
    //  if (!validate()) return;
    // final priority = appController.user!.vip?.priority ?? 0;
    // if ((room.value!.password != null || room.value!.password != "") &&
    //     (priority > 3 || appController.user!.islockedRoomSubscribed == true)) {
    //  _updateRoom();
    // } else if (room.value!.password == null || room.value!.password == "") {
    //    _updateRoom();
    // } else {
    //   Utils.showToast("vip4".tr);
    // }
    
  }
_updateRoom()async{
  Utils.openLoadingDialog();
    final result = await RoomRepository().updateRoom(
        room.value!, room.value!.id!, newImage.value, newBgImage.value);
    Get.back();
    result.fold((l) {
      final appController = Get.find<AppController>();
      if (appController.initialized) {
        appController.client.emit('updateRoom', {'room_uid': l?.uID});
      }
      try {
        final partyController = Get.find<PartyController>();

        if (partyController.initialized) {
          partyController.selectedRoom.value =
              partyController.selectedRoom.value?.copyWith(
            name: l?.name,
            image: l?.image,
            status: l?.status,
            type: l?.type,
            mics: l?.mics,
            welcomeMessage: l?.welcomeMessage,
            pinnedMessage: l?.pinnedMessage,
            cover: l?.cover,
          );
          partyController.update();
        }
        if (Get.currentRoute == AppRoute.ROOM_SETTINGS) {
          final roomChatController = Get.find<RoomChatController>();
          if (roomChatController.initialized) {
            if ((selectedMics.value - 1) != previousMicsCount.value) {
              roomChatController.updateRoomMics(l?.mics ?? 0);
            }
            roomChatController.resetEmptyMics();
            roomChatController.update();
          }
        }
      } on Exception catch (_, stacktrace) {}

      showDialog(
          context: Get.context!,
          builder: (context) {
            return AlertDialog(
              title: Text(
                'success'.tr,
              ),
              content: Text(
                'Your room is updated successfully'.tr,
                textAlign: TextAlign.center,
              ),
              actions: [
                Center(
                  child: TextButton(
                    onPressed: () {
                      Get.back();
                      Get.back();
                    },
                    child: Text(
                      'ok'.tr,
                    ),
                  ),
                ),
              ],
            );
          });
    }, (r) {
      Utils.openSnackBar(title: r.message!);
    });
}
  createRoom() async {
     _createRoom();
    // if (!validate()) return;
    // final priority = appController.user!.vip?.priority ?? 0;
    // if ((room.value!.password != null || room.value!.password != "") &&
    //     (priority > 3 || appController.user!.islockedRoomSubscribed == true)) {
    //   _createRoom();
    // } else if (room.value!.password == null || room.value!.password == "") {
    //   _createRoom();
    // } else {
    //   Utils.showToast("vip4".tr);
    // }
  }

  _createRoom() async {
    Utils.openLoadingDialog();
    final result = await RoomRepository().createRoom(room.value!);
    Get.back();
    result.fold(
      (l) {
        homeController.hasRoom.value = true;
        homeController.myRoom.value = l;
        showDialog(
            context: Get.context!,
            builder: (context) {
              return AlertDialog(
                title: Text(
                  'success'.tr,
                ),
                content: Text(
                  'Your room is created successfully'.tr,
                  textAlign: TextAlign.center,
                ),
                actions: [
                  Center(
                    child: TextButton(
                      onPressed: () {
                        Get.back();
                        Get.back();
                      },
                      child: Text(
                        'ok'.tr,
                      ),
                    ),
                  ),
                ],
              );
            });
      },
      (r) {
        Utils.openSnackBar(title: r.message!);
      },
    );
  }

  _getSubscription() async {
    var res = await subscriptionRepository.getSubscriptions();
    res.fold((l) {
      if (l.isNotEmpty) {
        subscriptions.value = l;
      }
    }, (r) {
      Utils.showToast(
        '${r.message}',
      );
    });
  }

  selectRoomType(value) {
    for (var item in allRoomTypes) {
      if (item!.id! == int.parse(value)) {
        selectedRoomTypeId.value = item.id!;
        selectedRoomType.value = item;
        room.value!.type = item.id;
      }
    }
  }

  bool validate() {
    if (newImage.value == true) {
      room.value?.image = image.value;
    }
    if (newBgImage.value == true) {
      room.value?.cover = bgCover.value;
    }
    if (nameController.text.isNotEmpty) {
      room.value?.name = nameController.text;
      agreed.value = true;
      return true;
    } else {
      Utils.openSnackBar(title: 'Room name cannot be empty'.tr);
      agreed.value = false;
      return false;
    }
  }

  saveChanges() {
    room.value?.name = nameController.text;
    room.value?.pinnedMessage = pinnedMessageController.text;
    room.value?.welcomeMessage = welcomeMessageController.text;
    room.value?.password = passwordController.text;
  }

  updateRoomInfo(BuildContext context) async {
    Utils.openLoadingDialog();
    final result = await RoomRepository().updateRoom(
      room.value!,
      room.value!.id!,
      newImage.value,
      newBgImage.value,
    );
    Get.back();
    result.fold((l) {
      final homeController = Get.find<HomeController>();
      homeController.getMyRoom();
      final appController = Get.find<AppController>();
      if (appController.initialized) {
        appController.client.emit('updateRoom', {'room_uid': l?.uID});
      }
      try {
        final partyController = Get.find<PartyController>();

        if (partyController.initialized) {
          partyController.selectedRoom.value =
              partyController.selectedRoom.value?.copyWith(
            name: l?.name,
            image: l?.image,
            status: l?.status,
            type: l?.type,
            mics: l?.mics,
            welcomeMessage: l?.welcomeMessage,
            pinnedMessage: l?.pinnedMessage,
            cover: l?.cover,
          );
          partyController.update();
        }
        if (Get.currentRoute == AppRoute.ROOM_SETTINGS) {
          final roomChatController = Get.find<RoomChatController>();
          if (roomChatController.initialized) {
            if ((selectedMics.value - 1) != previousMicsCount.value) {
              roomChatController.updateRoomMics(l?.mics ?? 0);
            }
            roomChatController.resetEmptyMics();
            roomChatController.update();
          }
        }
        // ignore: unused_catch_stack
      } on Exception catch (_, stacktrace) {}

      showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: Text(
                'success'.tr,
              ),
              content: Text(
                'updated successfully'.tr,
                textAlign: TextAlign.center,
              ),
              actions: [
                Center(
                  child: TextButton(
                    onPressed: () {
                      Get.back();
                    },
                    child: Text(
                      'ok'.tr,
                    ),
                  ),
                ),
              ],
            );
          });
    }, (r) {
      Utils.showToast(r.message!);
    });
  }

  subscribe(int id) async {
    Get.back();
    Get.back();
    Utils.openLoadingDialog();

    final response = await subscriptionRepository.subscribe(id);

    if (Get.isDialogOpen ?? false) {
      Get.back();
    }

    Utils.showToast(response);
  }
}
