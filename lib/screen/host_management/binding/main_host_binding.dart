import 'package:alma_chat/Repository/agency_repository.dart';
import 'package:alma_chat/screen/host_management/controllers/main_host_controller.dart';
import 'package:get/get.dart';
import 'package:alma_chat/injections.dart';

class MainHostBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MainHostController(sl<AgencyRepository>()));
  }
}
