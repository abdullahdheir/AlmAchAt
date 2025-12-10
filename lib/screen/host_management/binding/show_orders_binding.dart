import 'package:alma_chat/Repository/agency_repository.dart';
import 'package:alma_chat/screen/host_management/controllers/show_orders_controller.dart';
import 'package:get/get.dart';
import 'package:alma_chat/injections.dart';

class ShowOrdersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ShowOrdersController(sl<AgencyRepository>()));
  }
}
