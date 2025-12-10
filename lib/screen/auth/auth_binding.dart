import 'package:alma_chat/Repository/auth_repository.dart';
import 'package:alma_chat/Service/storage_controller.dart';
import 'package:alma_chat/injections.dart';
import 'package:get/get.dart';

import 'auth_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AuthController(
        authRepository: sl<AuthRepository>(),
        storageController: sl<StorageController>()));
  }
}
