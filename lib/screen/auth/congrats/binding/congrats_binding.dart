import 'package:alma_chat/screen/auth/congrats/controller/congrats_controller.dart';
import 'package:alma_chat/screen/home/controller/home_controller.dart';
import 'package:get/get.dart';

class CongratsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CongratsController());
    Get.lazyPut(() => HomeController());
  }
}