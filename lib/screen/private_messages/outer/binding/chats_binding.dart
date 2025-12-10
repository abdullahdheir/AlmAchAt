import 'package:alma_chat/screen/private_messages/inner/controller/inner_chat_controller.dart';
import 'package:get/get.dart';

class ChatsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(()=>InnerChatController());
  }
}
