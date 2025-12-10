import 'package:get/get.dart';

import '../controller/trophy_controller.dart';

class TrophyBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(TrophyController());

  }

}