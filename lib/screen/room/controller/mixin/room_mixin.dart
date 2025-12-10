import 'dart:math';

import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/screen/room/controller/music_library_controller.dart';
import 'package:alma_chat/screen/room/widgets/dice.dart';
import 'package:alma_chat/screen/room/widgets/roshambo.dart';
import 'package:get/get.dart';
import 'package:alma_chat/Model/luck_num.dart';

import '../../../../Model/user.dart';

mixin RoomMixin {
  sendPlayToJoinedMember(User user) {
    try {
      final controller = Get.find<MusicLibraryController>();
      controller.sendPlayForNewMember(user);
    } catch (e) {
      // music controller not found
    }
  }

  giveUserAdmin(
      {required int roomUid,
      required int userUid,
      required String type,
      required AppController appController}) {
    appController.client.emit('give_admin', {
      'room_uid': roomUid,
      'user_uid': userUid,
      'type': type,
    });
  }

  sendLuckNumber(AppController appController, roomId) {
    final id = DateTime.now().millisecondsSinceEpoch;
    LuckNum luckNum = LuckNum(
        id: id, userId: appController.user?.id, status: LuckNumStatus.loading);
    appController.sendMessage(
        message: "", type: "lucknum", data: luckNum.toJson(), roomId: roomId);
    Future.delayed(const Duration(seconds: 5), () {
      luckNum.status = LuckNumStatus.finished;
      luckNum.value = Random().nextInt(99) + 1;
      appController.sendMessage(
          message: "", type: "lucknum", data: luckNum.toJson(), roomId: roomId);
    });
  }

  sendRoshambo(AppController appController, roomId) {
    final id = DateTime.now().millisecondsSinceEpoch;
    Roshambo roshambo = Roshambo(
        id: id, userId: appController.user?.id, status: RoshamboStatus.loading);
    appController.sendMessage(
        message: "", type: "roshambo", data: roshambo.toJson(), roomId: roomId);
    Future.delayed(const Duration(seconds: 5), () {
      roshambo.status = RoshamboStatus.finished;
      roshambo.value = Random().nextInt(3) + 1;
      appController.sendMessage(
        message: "",
        type: "roshambo",
        data: roshambo.toJson(),
        roomId: roomId,
      );
    });
  }

  // Dice actions
  sendDice(AppController appController, roomId) {
    final id = DateTime.now().millisecondsSinceEpoch;
    Dice dice = Dice(
        id: id, userId: appController.user?.id, status: DiceStatus.loading);
    appController.sendMessage(
        message: "", type: "dice", data: dice.toJson(), roomId: roomId);
    Future.delayed(const Duration(seconds: 5), () {
      dice.status = DiceStatus.finished;
      dice.value = Random().nextInt(6) + 1;
      appController.sendMessage(
          message: "", type: "dice", data: dice.toJson(), roomId: roomId);
    });
  }
}
