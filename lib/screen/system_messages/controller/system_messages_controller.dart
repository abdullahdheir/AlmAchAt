import 'package:get/get.dart';
import 'package:flutter/material.dart' as m;
import '../../../Model/notification.dart';
import '../../../Repository/user_repository.dart';
import '../../../Service/util.dart';

class SystemMessagesController extends GetxController {
  RxBool loading = true.obs;
  RxList<Notification?> allNotifications = <Notification?>[].obs;
  final scrollController = m.ScrollController();

  @override
  void onInit() {
    fetchSysMsgs();
    super.onInit();
  }

  fetchSysMsgs() async {
    loading.value = true;
    final result = await UserRepository().fetchSystemMessages();
    result.fold((l) {
      allNotifications.value = l.sublist(l.length-10);
    }, (r) {
      Utils.openSnackBar(title: 'failed'.tr);
    });
    loading.value = false;
    Future.delayed(const Duration(milliseconds: 200), () {
      Utils.maxScrollController(scrollController);
    });
  }
}
