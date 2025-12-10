import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Repository/charge_system_repository.dart';
import '../widgets/charge_failed_pop_up.dart';

class ChargeController extends GetxController {
  AppController appController = Get.find<AppController>();
  final RxString chargingBalance = ''.obs;

  final RxBool _agreedEdit = false.obs;

  bool get agreedEdit => _agreedEdit.value;

  set agreedEdit(bool value) => _agreedEdit.value = value;

  RxBool loading = false.obs;

  TextEditingController uidTextController = TextEditingController();
  TextEditingController coinsCountTextController = TextEditingController();

  
  @override
  void onInit() {
    chargingBalance.value = appController.user!.chargingBalance!.toString();
    super.onInit();
  }

  bool validateCharge() {
    if (coinsCountTextController.text.isEmpty) {
      Utils.openSnackBar(
          title: 'enter the amount of coins to be transferred'.tr);
      return false;
    }
    if (uidTextController.text.isEmpty) {
      Utils.openSnackBar(
          title: 'enter the UID of the person you want to transfer to'.tr);
      return false;
    }
    int tempUid = int.tryParse(uidTextController.text) ?? -1;
    log('receiver UID:$tempUid');
    if (tempUid == -1) {
      Utils.openSnackBar(title: 'enter valid UID'.tr);
      return false;
    }
    int temp = int.tryParse(coinsCountTextController.text) ?? -1;
    if (temp == -1) {
      Utils.openSnackBar(title: 'enter diamonds count'.tr);
      return false;
    }

    int coinsEntered = temp.round();

    if (coinsEntered > (appController.user?.chargingBalance ?? 0)) {
      log(appController.user?.chargingBalance);
      Get.dialog(chargeFailedPopUp());
      return false;
    }
    return true;
  }

  chargeCoins(int amount, int uID) async {
    loading.value = true;
    Utils.openLoadingDialog();
    final result = await ChargeSystemRepository().chargeCoins(amount, uID);
    Get.back();
    result.fold((l) async {
      Utils.openSnackBar(title: 'success'.tr, message: 'sent successfully'.tr);
      appController.user!.chargingBalance =
          appController.user!.chargingBalance! - amount;
      appController.updateUser(newUser: appController.user);
      chargingBalance.value = appController.user!.chargingBalance!.toString();
    }, (r) {
      Utils.openSnackBar(title: 'error'.tr, message: r.message!);
    });
    loading.value = false;
  }
}
