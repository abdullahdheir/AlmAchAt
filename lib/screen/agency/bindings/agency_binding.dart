import 'package:alma_chat/Repository/agency_repository.dart';
import 'package:alma_chat/injections.dart';
import 'package:get/get.dart';

import '../controller/agency_controller.dart';

class AgencyBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AgencyController(sl<AgencyRepository>()));
  }
}
