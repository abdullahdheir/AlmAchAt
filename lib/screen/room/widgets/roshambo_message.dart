import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/screen/room/controller/roshambo_controller.dart';
import 'package:alma_chat/screen/room/widgets/roshambo.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:svgaplayer_flutter/player.dart';

class RoshamboMessage extends GetView<RoshamboController> {
  final Roshambo roshambo;
  final chatController = Get.find<RoomChatController>();
  RoshamboMessage({super.key, required this.roshambo});

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: 50, height: 50, child: _getWidget());
  }

  _getWidget() {
    if (roshambo.status == RoshamboStatus.loading) {
      log('roshambo is loading');
      return SVGAImage(controller.animationController);
    }
    if (roshambo.status == RoshamboStatus.finished) {
      log('roshambo is finished');
      return Image.asset(
          'assets/rooms/roshambo/roshambo_${roshambo.value}.png');
    }
    log('roshambo status unknown');
    return const SizedBox();
  }
}
