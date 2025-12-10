import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:get/get.dart';

class PartyBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(PartyController());
    // Get.put(CountryController());
  }
}
