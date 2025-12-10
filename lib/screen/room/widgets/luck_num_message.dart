import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/screen/room/controller/luck_num_controller.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/screen/room/widgets/lucky_num_widget.dart';
import 'package:get/get.dart';
import 'package:alma_chat/Model/luck_num.dart';
import 'package:flutter/material.dart';
import 'package:svgaplayer_flutter/player.dart';

class LuckNumMessage extends GetView<LuckNumController> {
  final LuckNum luckNum;
  final chatController = Get.find<RoomChatController>();
  LuckNumMessage({super.key, required this.luckNum});

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: 50, height: 50, child: _getWidget());
  }

  _getWidget() {
    if (luckNum.status == LuckNumStatus.loading) {
      log('lucknum is loading');
      return SVGAImage(controller.animationController,
          allowDrawingOverflow: false);
    }
    if (luckNum.status == LuckNumStatus.finished) {
      log('lucknum is finished');
      return LuckNumWidget(num: luckNum.value!);
    }
    log('lucknum status unknown');
    return const SizedBox();
  }
}
