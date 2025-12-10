import 'package:get/get.dart';

import '../controller/deep_link_shared.dart';


class DeepLinkBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(DeepLinkShared());
  }
}
