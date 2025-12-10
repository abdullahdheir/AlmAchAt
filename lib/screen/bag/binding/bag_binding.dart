import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:get/get.dart';

import '../../user_profile/profile/controller/profile_controller.dart';
import '../controller/bag_controller.dart';

class BagBinding extends Bindings {
  @override
  void dependencies() {
    // Get.put(RoomChatController());
    Get.lazyPut(() => BagController());
    Get.lazyPut(() => ProfileController());
  }
}
