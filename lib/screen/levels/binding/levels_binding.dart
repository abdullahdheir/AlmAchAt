import 'package:alma_chat/screen/levels/controller/level_controller.dart';
import 'package:get/get.dart';

class LevelBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(LevelController());
  }
}
