import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/Service/faileur.dart';
import 'package:alma_chat/Service/storage_controller.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:dartz/dartz.dart';
import 'package:get/get.dart';

import '../Model/user.dart';

class ResponseReader {
  static Failure? checkResponse(response) {
    if (response == null) {
      return Failure(
          message: 'please check your internet connection'.tr,
          type: FailureType.network);
    } else {
      if (response.statusCode != 200 || response.data['status'] == 'error') {
        return Failure(
            message: response.data['message'] ?? 'server error'.tr,
            type: FailureType.response);
      }
    }
    return null;
  }

  static Future<void> readAuthRequest(Either res, String flag) async {
    // final storage = GetStorage();
    res.fold((l) async {
      if (flag == 'login') {
        log('success login');
      } else {
        log('success singup');
      }
      // log(l);
      User user = l;

      // log('user token:\n${l.accessToken!}');
      StorageController().user = user.userToString;

      StorageController().accessToken = l.accessToken!;
      Get.offAllNamed(AppRoute.MAIN_HOME);
    }, (r) {
      log(r!.message);
      Utils.openSnackBar(
        title: flag == 'login' ? "login error" : "signup error",
        message: r!.message.toString(),
      );
      Get.offAllNamed(flag == 'login' ? AppRoute.LOGIN : AppRoute.REGISTER);
    });
  }
}
