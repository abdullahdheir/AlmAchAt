import 'dart:async';

import 'package:get/get.dart';

import '../../../../Service/Router/routes.dart';

class CongratsController extends GetxController {
  final RxString init = ''.obs;

  @override
  void onInit() {
    Timer(const Duration(seconds: 2), () {
      Get.offAllNamed(AppRoute.MAIN_HOME);
    });

    super.onInit();
  }
}
