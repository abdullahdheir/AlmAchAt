import 'package:get/get.dart';

import '../controller/charge_controller.dart';

class ChargeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ChargeController());
  }
}
