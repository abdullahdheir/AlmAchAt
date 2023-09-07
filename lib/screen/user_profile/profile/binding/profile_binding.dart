import 'package:alma_chat/Repository/agency_repository.dart';
import 'package:alma_chat/injections.dart';
import 'package:alma_chat/screen/about/controller/about_controller.dart';
import 'package:alma_chat/screen/host_management/controllers/main_host_controller.dart';
import 'package:get/get.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AboutController(sl()));
    // Get.put(() => MainHostController(sl<AgencyRepository>()));
    // Get.lazyPut(() => VisitProfileController());
  }
}
