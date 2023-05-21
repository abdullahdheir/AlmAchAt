import 'package:alma_chat/Model/message_text.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/screen/room/widgets/dice.dart';
import 'package:get/get.dart';
import 'package:svgaplayer_flutter/svgaplayer_flutter.dart';

class DiceController extends GetxController with GetTickerProviderStateMixin {
  late SVGAAnimationController animationController;
  final appController = Get.find<AppController>();
  final chatController = Get.find<RoomChatController>();

  @override
  void onInit() {
    _initAnimationController();
    super.onInit();
  }

  _initAnimationController() async {
    animationController = SVGAAnimationController(vsync: this);
    animationController.videoItem = await SVGAParser.shared
        .decodeFromAssets('assets/rooms/dice/touzi.svga');
    animationController.repeat();
  }

  @override
  void onClose() {
    animationController.dispose();
    super.onClose();
  }
}
