import 'package:alma_chat/Repository/agency_repository.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/host_management/controllers/main_host_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InviteHostController extends GetxController {
  final AgencyRepository agencyRepository;
  InviteHostController(this.agencyRepository);
  final mainController = Get.find<MainHostController>();
  final uidController = TextEditingController();
  final RxBool checked = false.obs;

  sendInvitation() async {
    Utils.openLoadingDialog();
    final result = await agencyRepository.sendInviteToUser(uidController.text);
    Get.back();
    result.fold((l) {
      Utils.showToast(
        'success'.tr,
      );
    }, (r) {
      Utils.showToast(r.message!);
    });
  }
}
