import 'package:alma_chat/Repository/auth_repository.dart';
import 'package:alma_chat/Repository/room_repo.dart';
import 'package:alma_chat/Service/storage_controller.dart';
import 'package:alma_chat/screen/auth/auth_controller.dart';
import 'package:alma_chat/screen/home/controller/home_controller.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:alma_chat/screen/posts/controller/posts_controller.dart';
import 'package:alma_chat/screen/user_profile/profile/controller/profile_controller.dart';
import 'package:get/get.dart';

import '../../../Service/deep_link/deep_link_listener.dart';
import '../../../injections.dart';
import '../../about/controller/about_controller.dart';
import '../../private_messages/outer/controller/chats_controller.dart';
import '../../room/controller/gifts_room_controller.dart';
import '../../system_messages/controller/system_messages_controller.dart';
import '../controller/bottom_bar_controller.dart';

class MainHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BottomController());
    // Get.lazyPut(() => FriendsController());
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => ProfileController());
    Get.lazyPut(() => PartyController());
    Get.lazyPut(() => AuthController(
        authRepository: sl<AuthRepository>(),
        storageController: sl<StorageController>()));
    Get.lazyPut(() => AboutController(sl()));
    //  Get.put(SystemMessagesController());
    // Get.lazyPut(() => ChatsController());
    Get.put(DeepLinkListener());
    Get.put(ChatsController());
    Get.put(PostsController());

    // Get.put(RoomChatController());
    // Get.put<NetworkStatusService>(NetworkStatusService(), permanent: true);
  }
}
