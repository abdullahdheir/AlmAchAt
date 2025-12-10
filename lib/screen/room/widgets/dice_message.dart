import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/screen/room/controller/dice_controller.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/screen/room/widgets/dice.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:svgaplayer_flutter/player.dart';

class DiceMessage extends GetView<DiceController> {
  final Dice dice;
  final chatController = Get.find<RoomChatController>();
  DiceMessage({super.key, required this.dice});

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: 50, height: 50, child: _getWidget());
  }

  _getWidget() {
    if (dice.status == DiceStatus.loading) {
      log('dice is loading');
      return SVGAImage(
        controller.animationController,
      );
    }
    if (dice.status == DiceStatus.finished) {
      log('dice is finished');
      return Image.asset(
        'assets/rooms/dice/touzi_${dice.value}.png',
        width: 50,
      );
    }
    log('dice status unknown');
    return const SizedBox();
  }
}
