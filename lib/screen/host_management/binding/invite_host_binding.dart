import 'package:alma_chat/Repository/agency_repository.dart';
import 'package:alma_chat/injections.dart';
import 'package:alma_chat/screen/host_management/controllers/invite_host_controller.dart';
import 'package:get/get.dart';

class InviteHostBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => InviteHostController(sl<AgencyRepository>()));
  }
}
