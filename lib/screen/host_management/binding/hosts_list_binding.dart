import 'package:alma_chat/Repository/agency_repository.dart';
import 'package:alma_chat/injections.dart';
import 'package:alma_chat/screen/host_management/controllers/hosts_list_controller.dart';
import 'package:get/get.dart';

class HostsListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HostsListController(sl<AgencyRepository>()));
  }
}
