import 'package:alma_chat/Repository/room_repo.dart';
import 'package:alma_chat/Repository/user_repository.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../Model/room.dart';
import '../../../Model/user.dart';
import '../../../Service/box.dart';
import '../../../Service/util.dart';
import '../widgets/search_history_item.dart';

class SearchPageController extends GetxController {
  var box = Boxes.getSearchHistory();
  RxList<String>? searchHistoryItems = <String>[].obs;
  final searchTextFieldController = TextEditingController();
  var assetName = "File_dock_search.png".obs;
  RxList<User?> searchedUsers = <User?>[].obs;
  RxList<Room?> searchedRooms = <Room?>[].obs;
  Rx<Room?> room = Room().obs;
  final Rx<Room?> searchedRoom = Room().obs;
  final RxBool searchInUser = true.obs;

  RxInt loading = 0.obs;

  @override
  void onInit() {
    searchTextFieldController.addListener(() {});
    searchHistoryItems?.value = box.get('search') ?? [];
    super.onInit();
  }

  searchById({required String uid}) async {
    searchedUsers.value = [];
    room.value = Room();
    if (searchHistoryItems != null && searchHistoryItems!.length >= 7) {
      searchHistoryItems!.removeAt(0);
    }
    if (searchHistoryItems != null && !searchHistoryItems!.contains(uid)) {
      searchHistoryItems!.add(uid);
    }
    if (searchHistoryItems != null) {
      box.put('search', searchHistoryItems!);
    }
    loading.value = 1;
    if (searchInUser.value) {
      final result = await UserRepository().searchById(uid);
      result.fold((l) {
        searchedUsers.value = l.users!;
        if (l.rooms != null && l.rooms!.isNotEmpty) {
          room.value = l.rooms![0];
        }
      }, (r) {
        Utils.openSnackBar(
            title: r.type.toString(), message: r.message.toString());
      });
    } else {
      final result = await RoomRepository().searchRoomByUid(uid);
      result.fold((l) {
        searchedRooms.clear();
        searchedRooms.add(l);
      }, (r) {
        Utils.openSnackBar(
            title: r.type.toString(), message: r.message.toString());
      });
    }

    loading.value = 2;
  }

  searchRoomById(String uid) async {
    Utils.openLoadingDialog();
    final result = await RoomRepository().searchRoomByUid(uid);
    Get.back();
    result.fold((l) {
      searchedRoom.value = l!;
      PartyController partyController = Get.find<PartyController>();
      Get.find<AppController>().activeRoom = true;
      partyController.joinToRoom(room: searchedRoom.value);
      // Get.toNamed(AppRoute.ROOM_CHAT, arguments: searchedRoom.value);
    }, (r) {
      Utils.openSnackBar(title: 'failed'.tr, message: r.message!);
    });
  }

  getSearchHistoryList() {
    if (searchHistoryItems != null) {
      return List.generate(searchHistoryItems!.length, (index) {
        return SearchHistoryItem(
          searchHistory: searchHistoryItems![index],
        );
      });
    }
  }
}
