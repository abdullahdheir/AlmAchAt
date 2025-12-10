import 'package:alma_chat/Repository/auth_repository.dart';
import 'package:alma_chat/Service/storage_controller.dart';
import 'package:alma_chat/injections.dart';
import 'package:alma_chat/screen/home/controller/home_controller.dart';
import 'package:get/get.dart';

import '../auth_controller.dart';
import 'complete_info_cont.dart';

class CompleteInfoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CompleteInfoController());
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => AuthController(
        authRepository: sl<AuthRepository>(),
        storageController: sl<StorageController>()));
  }
}
