import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Repository/user_repository.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/user_profile/profile/controller/profile_controller.dart';
import 'package:get/get.dart';

import '../../../../Model/frequent_gifts.dart';
import '../../../../Model/full_profile.dart';
import '../../../../Service/Debug/print.dart';

class VisitProfileController extends GetxController {
  final profileController = Get.find<ProfileController>();
  final Rx<User> reqUser = User().obs;
  late Rx<FullProfile> fullReqUser;
  final RxList<FrequentGifts?> frequentGifts = <FrequentGifts?>[].obs;
  final RxBool isLoading = true.obs;
  bool chatOpened = false;
  late final int userId;

  getUserById({required int userId}) async {
    var res = await UserRepository().getUserByID(userId);
    res.fold((l) {
      reqUser.value = (l.user)!;
      fullReqUser = l.obs;
      log('requested User:${reqUser.value.uID},${reqUser.value.firstName}');
    }, (r) {
      Utils.showToast('${r.message}');
    });
  }

  @override
  Future<void> onInit() async {
    // int userId = Get.arguments[0];
    if (Get.arguments.runtimeType == int) {
      userId = Get.arguments;
    } else {
      userId = Get.arguments[0];
      chatOpened = Get.arguments[1];
    }

    // log('user id :$userId');
    // log('chat opened :$chatOpened');
    await getUserById(userId: userId);
    await profileController.getFollows();
    frequentGifts.value = await profileController.getMostRoomGifts(userId);
    // log('most Gifts received for user $userId');
    // log(frequentGifts.first?.nameAr);

    profileController.chkIfFollowedUser(userId);
    isLoading.value = false;
    super.onInit();
  }

  followUser(int id) async {
    Utils.openLoadingDialog();
    var res = await UserRepository().followUser(id);
    refresh();
    Get.back();
    res.fold((l) async {
      Utils.showToast(l);
      isLoading.value = true;
      // int userId = Get.arguments;
      await getUserById(userId: id);
      await profileController.getFollows();
      profileController.chkIfFollowedUser(id);
      isLoading.value = false;
    }, (r) {
      Utils.openSnackBar(
          title: r.type.toString(), message: r.message.toString());
    });
  }
}
