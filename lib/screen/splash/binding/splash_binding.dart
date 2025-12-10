import 'package:alma_chat/Repository/auth_repository.dart';
import 'package:alma_chat/Service/storage_controller.dart';
import 'package:alma_chat/injections.dart';
import 'package:alma_chat/screen/bannar/controller/bannar_controller.dart';
import 'package:alma_chat/screen/splash/controller/splash_controller.dart';
import 'package:get/get.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SplashController(sl<StorageController>(), sl<AuthRepository>()));
     
  }
}
