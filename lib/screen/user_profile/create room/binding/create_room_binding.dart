import 'package:alma_chat/screen/user_profile/create room/controller/create_room_controller.dart';
import 'package:get/get.dart';

class CreateRoomBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CreateRoomController());
   // Get.lazyPut(() => ProfileController());
  }
}
