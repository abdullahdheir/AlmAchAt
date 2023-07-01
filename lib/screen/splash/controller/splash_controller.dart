import 'dart:async';
import 'dart:math';

import 'package:alma_chat/Repository/auth_repository.dart';
import 'package:alma_chat/Service/Router/routes.dart';
import 'package:get/get.dart';
import '../../../Service/storage_controller.dart';


class SplashController extends GetxController {
  final StorageController storageController;
  final AuthRepository authRepository;
  SplashController(this.storageController, this.authRepository);
  final RxString run = ''.obs;

  @override
  void onInit() {
  
    updateToken();
    super.onInit();
  }

  

  updateToken() async {
    String loginToken = storageController.accessToken;
    // int id = storageController.userId;
    // print("xxxxxxxxxxxxxxxxxxxx");
    // print(id);
    // print("xxxxxxxxxxxxxxxxxxxx");
    Timer(const Duration(microseconds: 2), () async {
  
        if (loginToken != '') {
          authRepository.refreshToken();
          Get.offAllNamed(AppRoute.MAIN_HOME);
        } else {
          Get.offAllNamed(AppRoute.Auth);
        }
      
    });
  }
}
