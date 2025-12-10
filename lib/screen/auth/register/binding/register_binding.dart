import 'package:alma_chat/Repository/auth_repository.dart';
import 'package:alma_chat/Service/storage_controller.dart';
import 'package:alma_chat/injections.dart';
import 'package:alma_chat/screen/auth/register/controller/register_controller.dart';
import 'package:alma_chat/screen/home/controller/home_controller.dart';
import 'package:get/get.dart';

import '../../auth_controller.dart';

class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RegisterController());
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => AuthController(
        authRepository: sl<AuthRepository>(),
        storageController: sl<StorageController>()));
  }
}
