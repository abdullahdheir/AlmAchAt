import 'package:get/get.dart';

import '../controller/visit_profile_controller.dart';

class VisitProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => VisitProfileController());
  }
}
