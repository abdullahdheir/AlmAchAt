import 'package:alma_chat/Repository/user_repository.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/screen/room/controller/user_list_controller.dart';
import 'package:alma_chat/screen/user_profile/profile/controller/profile_controller.dart';
import 'package:get/get.dart';
import '../../../injections.dart';
import 'mixin/room_mixin.dart';

class RoomUserOperationsController extends GetxController with RoomMixin {
  AppController appController = Get.find<AppController>();
  RoomChatController roomController = Get.find<RoomChatController>();
  ProfileController profileController = Get.find<ProfileController>();
  final repository = sl<UserRepository>();
  final RxMap metrics = {}.obs;
  final RxBool ifFollowed = false.obs;

  followUser({required int userId}) async {
    if (ifFollowed.value) {
      log('un follow');
      await profileController.unFollowUser(userId);
      ifFollowed.toggle();
    } else {
      log('follow');
      await profileController.followUser(userId);
      ifFollowed.toggle();
    }
  }

  getMetrics(int userId) async {
    metrics.clear();
    log('fetching metrics $userId');
    final result = await repository.metrics(userId);
    result.fold((l) {
      log('success');
      metrics.value = l;
    }, (r) {
      Utils.openSnackBar(message: r.message!);
    });
  }

  canShowButtons({required String role}) {
    UserListController userListController = Get.find<UserListController>();
    AppController appController = Get.find<AppController>();
    int indexIfFound = userListController.adminsList
        .indexWhere((element) => element?.uID == appController.user?.uID);
    bool admin = false;
    bool owner = false;

    if (indexIfFound != -1) {
      admin = true;
    }

    if (appController.user?.uID == roomController.room.value?.owner?.uID &&
        appController.user?.role == 'owner') {
      owner = true;
    }

    if (role == 'all') {
      return owner | admin;
    } else if (role == 'admin') {
      return admin;
    } else if (role == 'owner') {
      return owner;
    }
    return false;
  }
}
