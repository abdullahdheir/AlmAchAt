import 'package:alma_chat/screen/search/controller/search_controller.dart';
import 'package:get/get.dart';

class SearchBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SearchPageController());
    // Get.lazyPut(() => NotificationsController());
    // Get.lazyPut(() => ProfileController());
    // Get.lazyPut(() => PartyController());
  }
}
