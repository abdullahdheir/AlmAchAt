import 'package:alma_chat/Repository/music_library_repository.dart';
import 'package:alma_chat/Repository/room_repo.dart';
import 'package:alma_chat/injections.dart';
import 'package:alma_chat/screen/boom_game/controller/game_controller.dart';
import 'package:alma_chat/screen/room/controller/dice_controller.dart';
import 'package:alma_chat/screen/room/controller/gifts_room_controller.dart';
import 'package:alma_chat/screen/room/controller/luck_num_controller.dart';
import 'package:alma_chat/screen/room/controller/music_controller.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/screen/room/controller/room_transaction_controller.dart';
import 'package:alma_chat/screen/room/controller/roshambo_controller.dart';
import 'package:alma_chat/screen/user_profile/create%20room/controller/create_room_controller.dart';
import 'package:get/get.dart';
import '../controller/music_library_controller.dart';
import '../controller/room_user_operations.dart';
import '../controller/user_list_controller.dart';

class RoomChatBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(RoomChatController(), permanent: true);
    Get.put(MusicController(), permanent: true);
    Get.put(MusicLibraryController(sl<MusicLibraryRepository>()),
        permanent: true);
        Get.delete<GiftsRoomController>(force: true);
    Get.put(GiftsRoomController(sl<RoomRepository>()), permanent: true);

    Get.put(RoomUserOperationsController(), permanent: true);
    Get.put(UserListController(roomRepository: sl<RoomRepository>()),
        permanent: true);
    Get.put(RoomTransactionController(), permanent: true);
    Get.put(DiceController(), permanent: true);
    Get.put(CreateRoomController(), permanent: true);
    Get.put(RoshamboController(), permanent: true);
    Get.put(LuckNumController(), permanent: true);
    Get.put(BoomGameController(), permanent: true);
  }
}
// [GETX] Instance "GiftsRoomController" has been created
// [GETX] Instance "GiftsRoomController" has been initialized
// [GETX] Instance "RoomUserOperationsController" has been created
// [GETX] Instance "RoomUserOperationsController" has been initialized
// I/flutter (22065):  fetching transactions for room 335 
// [GETX] Instance "UserListController" has been created
// [GETX] Instance "UserListController" has been initialized
// [GETX] Instance "RoomTransactionController" has been created
// [GETX] Instance "RoomTransactionController" has been initialized
// [GETX] Instance "CreateRoomController" has been created
// [GETX] Instance "CreateRoomController" has been initialized