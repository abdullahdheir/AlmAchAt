import 'package:alma_chat/Repository/room_repo.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:get/get.dart';

import '../../../Model/user.dart';
import '../../../Service/Debug/print.dart';
import '../widgets/loading_dialog.dart';

///get black list
///get admins list
class UserListController extends GetxController {
  final RoomRepository roomRepository;
  UserListController({required this.roomRepository});
  RxBool loadingBlocked = true.obs;
  RxList<User?> blockedList = <User?>[].obs;
  RxBool loadingAdmins = true.obs;
  RxList<User?> adminsList = <User?>[].obs;
  RoomChatController roomCont = Get.find<RoomChatController>();
  final appController = Get.find<AppController>();
  RxBool _isAdmin = false.obs;

  bool get isAdmin => _isAdmin.value;

  @override
  Future<void> onInit() async {
    _checkAdmin();
    Future.delayed(const Duration(seconds: 1), () {
      getAdminsUsers();
    });
    super.onInit();
  }

  _checkAdmin() {
    final user = roomCont.room.value?.members
        ?.firstWhereOrNull((element) => element.id == appController.user?.id);
    if (user != null && (user.role == 'admin' || user.role == 'owner')) {
      _isAdmin.value = true;
    }
  }

  getBlockedUsers() async {
    final res =
        await roomRepository.getRoomBlackList(roomId: roomCont.room.value!.id!);
    res.fold((l) {
      blockedList.value = l;
      // log(l);
    }, (r) {
      log("can't get blocked user");
    });
    loadingBlocked.value = false;
  }

  getAdminsUsers() async {
    final res =
        await roomRepository.getRoomAdmins(roomId: roomCont.room.value!.id!);
    res.fold((l) {
      adminsList.value = l;
    }, (r) {
      // Utils.openSnackBar(title: r.message.toString());
      log("can't get admins list ${r.message}");
    });
    loadingAdmins.value = false;
  }

  unBlockUser(int userUid) async {
    Utils.openLoadingDialog();
    RoomChatController roomCont = Get.find<RoomChatController>();

  
    log('un block user from room');
    AppController appController = Get.find<AppController>();
    appController.blockOrKickUser(
      userUid: userUid,
      type: 'un_block',
      roomUid: roomCont.room.value!.uID!,
    );
    await getBlockedUsers();
  if(Get.isDialogOpen??false){
      Get.back();
  }
  }
  unBlockAllUser() async {
    Utils.showToast("جاري ازالة الحظر عن جميع المستخدمين");
    Get.dialog(
     const LoadingDialog(),
     barrierDismissible: false
    );
   

    for (var element in blockedList) {
      unBlockUser(element!.uID!);
    }
  Future.delayed(const Duration(seconds: 4)).then((value){

Get.back();
  });
   
  }

  revokeAdmin({required int userUid}) async {
    Utils.openLoadingDialog();

    roomCont.giveUserAdmin(
        roomUid: roomCont.room.value!.uID!,
        userUid: userUid,
        type: 'revoke',
        appController: appController);

    await getAdminsUsers();
    Get.back();
  }
}
