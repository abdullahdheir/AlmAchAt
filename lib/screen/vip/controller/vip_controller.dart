import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Model/vip.dart';
import 'package:alma_chat/Repository/vip_repository.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/injections.dart';
import 'package:get/get.dart';

class VipsController extends GetxController {
  final repo = sl<VipRepository>();
  final Rx<User> user = User().obs;
  final RxList<Privilege> privileges = <Privilege>[].obs;
  final RxBool _loading = true.obs;

  bool get loading => _loading.value;
  @override
  void onInit() {
    AppController appController = Get.find<AppController>();
    user.value = appController.user!;
    fetchPrivileges();
    super.onInit();
  }

  fetchPrivileges() async {
    _loading.value = true;
    refresh();
    final result = await repo.privileges();
    result.fold((l) => privileges.value = l,
        (r) => Utils.openSnackBar(message: r.message!));
    _loading.value = false;
    refresh();
  }
}
