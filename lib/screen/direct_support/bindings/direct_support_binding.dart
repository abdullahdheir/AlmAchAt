import 'package:get/get.dart';

import '../controllers/direct_support_controller.dart';

class DirectSupportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DirectSupportController>(
      () => DirectSupportController(),
    );
  }
}
