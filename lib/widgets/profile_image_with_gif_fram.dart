import 'dart:io';

import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/boom_game/controller/game_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../app_controller.dart';
import '../screen/room/controller/room_chat_controller.dart';
import '../screen/user_profile/profile/binding/visit_profile_binding.dart';
import '../screen/user_profile/profile/controller/profile_controller.dart';
import '../screen/user_profile/profile/screens/visit_user.dart';
import 'my_image.dart';

class ProfileImageWithGifFrame extends GetView<ProfileController> {
  final User? user;
  final bool ifEdited;
  final bool addPostsButton;
  final bool findRoomController;
  final String? productFrame;
  final double? width;
  final double? height;
  ProfileImageWithGifFrame(
      {this.findRoomController = false,
      required this.user,
      required this.ifEdited,
      this.addPostsButton = false,
      this.width,
      this.height,
      this.productFrame,
      Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    RoomChatController? chatcontroller =
        !findRoomController ? null : Get.find<RoomChatController>();
    BoomGameController? boomGameController =
        !findRoomController ? null : Get.find<BoomGameController>();
    return GestureDetector(
      onDoubleTap: () {
        if (boomGameController == null) {
          AppController appController = Get.find<AppController>();
          if (appController.user?.id != user?.id) {
            // Get.offNamed(AppRoute.VisitUser, arguments: userItems?[index]?.id);
            Get.to(() => const VisitUser(),
                binding: VisitProfileBinding(), arguments: user?.id);
          }
        } else {
          if (!boomGameController.isGameMode.value) {
            AppController appController = Get.find<AppController>();
            if (appController.user?.id != user?.id) {
              // Get.offNamed(AppRoute.VisitUser, arguments: userItems?[index]?.id);
              Get.to(() => const VisitUser(),
                  binding: VisitProfileBinding(), arguments: user?.id);
            }
          }
        }
      },
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Container(
            height: Utils.mySize(context, (width ?? 50)/* + 20*/, height: true),
            width: Utils.mySize(context, (height ?? 50) /*+ 20*/,
                height: false), //(height ?? 50) + 20,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              image: DecorationImage(
                fit: BoxFit.cover,
                image: ifEdited
                    ? FileImage(
                        File(controller.image.value!),
                      )
                    : MyImage(
                        path: user?.profileImage,
                      ).myImageProvider(),
              ),
            ),
          ),
      // if(addPostsButton)    Positioned(
      //       bottom: -16,
      //       left: -16,
      //       child: IconButton(onPressed: (){
            
             
      //       }, icon: const Icon(Icons.add_circle, color: Colors.white,size: 30,))),
          Positioned(
            top: -12,
            bottom: -9,
            left: -10,
            right: -11,
            child: SizedBox(
              width: width ?? 50,
              height: height ?? 50,
              child: Image(
                fit: BoxFit.cover,
                image: productFrame == null
                    ? MyImage(
                        path: Utils.detectFrame(user: user!),
                        defaultPath: Utils.detectFrame(user: user!),
                      ).myImageProvider()
                    : MyImage(
                        path: productFrame,
                        defaultPath: Utils.detectFrame(user: user!),
                      ).myImageProvider(),
              ),
            ),
          ),
          if (chatcontroller != null && boomGameController != null)
            Obx(
              () => boomGameController.isGameMode.value
                  ? Obx(() {
                      return boomGameController.boomUserId.value == user!.id
                          ? Positioned(
                              child: SizedBox(
                                height: Utils.mySize(context, height??50 ,
                                    height: true),
                                width: Utils.mySize(context, width??50 ,
                                    height: false),
                                child: Obx(() => Image.asset(
                                      boomGameController.image.value,
                                      fit: BoxFit.cover,
                                    )),
                              ),
                            )
                          : const SizedBox();
                    })
                  : Obx(() {
                      return chatcontroller.emojiSenders[user!.id] != null &&
                              chatcontroller.emojiSenders[user!.id]["setemoji"]
                          ? Positioned(
                              child: Container(
                                height: Utils.mySize(context, height??50,
                                    height: true),
                                width: Utils.mySize(context, width??50,
                                    height: false),
                                child: Image.asset(
                                  chatcontroller.emojiSenders[user!.id]["img"],
                                  fit: BoxFit.cover,
                                ),
                              ),
                            )
                          : SizedBox();
                    }),
            )
        ],
      ),
    );
  }
}
