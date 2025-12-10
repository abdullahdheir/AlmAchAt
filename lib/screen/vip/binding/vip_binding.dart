import 'package:get/get.dart';

import '../controller/vip_controller.dart';

class VipBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(VipsController());
  }
}
