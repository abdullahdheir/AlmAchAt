import 'dart:async';

import 'package:alma_chat/Service/util.dart';
import 'package:flutter/cupertino.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

import '../../../app_controller.dart';
import '../../room/controller/room_chat_controller.dart';

class BoomGameController extends GetxController {
  TextEditingController coinsCountTextController = TextEditingController();
  final RxBool _agreedEdit = false.obs;

  bool get agreedEdit => _agreedEdit.value;

  set agreedEdit(bool value) => _agreedEdit.value = value;
  final RxBool showGamesContainer = false.obs;
  RxBool isGameMode = false.obs;
  bool isLoser = false;
  int duration = 0;
  Timer? timer;
  bool isWinner = false;
  bool showStartedToastOneTime = true;
  bool startNewGame = true;
  bool showTimerFirstTime = true;
  bool showWinnerToastOneTime = true;
  bool showEndedToastOneTime = true;
  final RxInt boomMicIndex = 20.obs;
  final RxInt boomUserId = 0.obs;
  RxString image = "assets/images/boom.gif".obs;
  late int bommGameId;
  late int nextUserId;
  late int nextMicIndex;

  double coins = 0.0;
  final appController = Get.find<AppController>();
  final roomChatController = Get.find<RoomChatController>();
  @override
  void onInit() {
    initListeners();
    super.onInit();
  }

  startBoomGame() {
   if(startNewGame){
 if (roomChatController.onMicUsers.length >1 && roomChatController.onMic) {
      coins = double.parse(coinsCountTextController.text);
      if (coins.toInt() < appController.user!.coins!) {
        if (coins.toInt() > 49) {
          try {
       
            appController.client.emit("send_boom_request", {
              "room_uid": roomChatController.room.value!.uID,
              "coins": coins,
            });
           
          } catch (e) {
            print(e);
          }
          Get.back();
          duration = 0;
          if (showTimerFirstTime) {
            timer = Timer.periodic(Duration(seconds: 1), (timer) {
              duration += 1;
              Utils.showToast(duration.toString());
            });
            showTimerFirstTime = false;
          }
         
        } else {
          Utils.showUpperSnackBar("لا يمكن بدأ التحدي بأقل من 50 كوينز");
        }
      } else {
        Utils.showUpperSnackBar("عدد الكوينز لديك غير كافي");
      }
    } else {
      Utils.showUpperSnackBar(
          "تأكد انك عالمايك و ان المستخدمين عالمايك اكثر من 2");
    }


   }else{
      Utils.showUpperSnackBar(
         "لا يمكن بدأ لعبة اثناء لعبة جارية");
   }
  }

  changeBombLoction(int index, int userId) {
    nextMicIndex = index;
    nextUserId = userId;
    appController.client.emit("boom_change_bomb", {
      "room_uid": roomChatController.room.value!.uID,
      "boom_game_id": bommGameId,
      //بدنا نبعت المايد انديكس و اليوزر اي للي بدو يتفجر
      "user_id": nextUserId,
      "mic_index": nextMicIndex
    });
  
  }

  initListeners() {
    appController.client.on("boom_game_start", gameStartedLister);
    appController.client.on("boom_change_bomb", gameChangedLister);
    appController.client.on("boom_bomb", gameBoobLister);
    appController.client.on("boom_game_winner", gameWinnerLister);
  }

  gameStartedLister(data) {
    print(data);
    startNewGame = false;
    showEndedToastOneTime = true;
    showWinnerToastOneTime = true;
    showGamesContainer.value=false;
    Fluttertoast.cancel();
    updateUser();
    if (timer != null) {
      timer!.cancel();
    }
    
    final coins = data["coins"].toString();

    // if (showStartedToastOneTime) {
    //   Utils.showUpperSnackBar("بدأ تحدي القنبلة على ${coins} كوينز");
    //   showStartedToastOneTime = false;
    // }
roomChatController.addSystemMessage(msg: "بدأ تحدي القنبلة على $coins كوينز");
    isGameMode.value = true;
    image.value = "assets/images/boom.gif";

    bommGameId = data["boom_game_id"];
    boomUserId.value = data["user_id"];
  }

  gameChangedLister(data) {
    startNewGame = false;
    image.value = "assets/images/boom.gif";
    isGameMode.value = true;
    boomMicIndex.value = data["mic_index"];
    boomUserId.value = data["user_id"];
  }

  gameBoobLister(data) {
    print(data);
    image.value = "assets/images/exploade.gif";
    boomMicIndex.value = data["mic_index"];
    boomUserId.value = data["user_id"];
    if (data["user_id"] == appController.user!.id) {
      Future.delayed(const Duration(seconds: 3), () {
        roomChatController.leaveMic();
        isLoser = true;
        image.value = "";
      });
    }
  }

  gameWinnerLister(data) {
    print(data);
    if (data["user_id"] == appController.user!.id) {
      final diamonds = data["winner_diamonds"].toString();
      // if (showWinnerToastOneTime) {
      //   Utils.showToast("لقد ربحت اللعبة، و كسبت الجائزة ${diamonds} جواهر");
      //   showWinnerToastOneTime = false;
      // }
      roomChatController.addSystemMessage(msg: "لقد ربحت اللعبة، و كسبت الجائزة $diamonds كوينز");
    }
    updateUser();
    Future.delayed(const Duration(seconds: 4), () {
      showGamesContainer.value = false;
    startNewGame = true;
      isGameMode.value = false;
      isLoser = false;
      showTimerFirstTime=true;
      isWinner = false;
      boomMicIndex.value = 20;
      boomUserId.value = 0;
      image.value = "";
      showStartedToastOneTime = true;
      coins = 0.0;
       roomChatController.addSystemMessage(msg: "لقد انتهت اللعبة");
      // if (showEndedToastOneTime) {
      //   Utils.showToast("لقد انتهت اللعبة");
      //   showEndedToastOneTime = false;
      // }
    });
  }
    updateUser() {
    final AppController appController = Get.find<AppController>();
    appController.updateUserFromDataBase();
  }
}
