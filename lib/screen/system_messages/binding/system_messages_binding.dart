import 'package:alma_chat/screen/system_messages/controller/system_messages_controller.dart';
import 'package:get/get.dart';

class SystemMessagesBinding extends Bindings {
  @override
  void dependencies() {
     Get.put( SystemMessagesController());
  }
}
