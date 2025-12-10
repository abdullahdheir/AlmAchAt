import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/screen/room/controller/music_controller.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/screen/room/widgets/gifts_bottom_sheet.dart';
import 'package:alma_chat/screen/room/widgets/music_library.dart';
import 'package:alma_chat/screen/room/widgets/room_bt_sheet_butns.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mentions/flutter_mentions.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:svgaplayer_flutter/svgaplayer_flutter.dart';

import '../../../Service/Debug/print.dart';
import '../../../Service/Router/routes.dart';
import '../../../widgets/profile_image_with_gif_fram.dart';
import '../../boom_game/controller/game_controller.dart';
import '../../vip/screens/vip_message.dart';
import '../controller/vip_controller.dart';

// ignore: must_be_immutable
class RoomBottomBar extends StatelessWidget {
  final bool dummy;
  final VipController vipController = Get.find<VipController>();
  final AppController appController = Get.find<AppController>();
  final controller = Get.find<RoomChatController>();
  final musicController = Get.find<MusicController>();
  final animationController = Get.find<SVGAAnimationController>;
  final Function()? onTap;
  RoomBottomBar({super.key, required this.dummy, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical:5),
        width: MediaQuery.of(context).size.width,
        color: Colors.transparent,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (controller.activeJoin != null)
              Container(
                decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(10)),
                margin:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: GestureDetector(
                  onTap: () {
                    controller.displayProfileBottom(controller.activeJoin!);
                  },
                  child: Text(
                    '${Utils.fullName(user: controller.activeJoin)} ${"joined the room".tr}',
                    style: const TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            Row(
              children: [
                _muteAllButton(controller),
                const SizedBox(
                  width: 5,
                ),
                if (!controller.showEditBox && controller.onMic)
                  _muteMicButton(controller),
                _textInput(controller),
                //if (!controller.showEditBox) _optionsButton(context),
                // if (!controller.showEditBox) _muteAllButton(controller),
                const SizedBox(
                  width: 5,
                ),
                if (controller.showEditBox) _sendButton(controller, context),
                const SizedBox(
                  width: 5,
                ),
                _buildCustemButton( () {
    _showEmojiButtomSheet(context);
    }, context)
                ,const SizedBox(
                  width: 5,
                ),
                _notifications(),
                const SizedBox(
                  width: 5,
                ),
                GestureDetector(
                    onTap: () {
                      if (!dummy) {
                      
                        showModalBottomSheet(
                            isScrollControlled: true,
                            backgroundColor: const Color.fromRGBO(40, 0, 60, 1)
                                .withOpacity(0.7),
                            context: context,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(26),
                                topRight: Radius.circular(26),
                              ),
                            ),
                            builder: (context) {
                              return GiftsBottomSheet();
                            });
                      }
                    },
                    child: Container(
                      width: 34,
                      height: 30,
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xffF7A70C), width: 3),
                        borderRadius: BorderRadius.circular(10),
                        shape: BoxShape.rectangle,
                        image: DecorationImage(
                          image: AssetImage(
                            'assets/images/gift.gif',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    )
                )
              ],
            ),
          ],
        ));
  }

  // showMusicMenu() {
  //   log("Is in mic: ${controller.onMic}");
  //   if (!controller.onMic) {
  //     // Get.showSnackbar(GetSnackBar(
  //     //   message: 'only_on_mic_users_run_music'.tr,
  //     // ));
  //     Get.snackbar(
  //       'sorry'.tr,
  //       'only_on_mic_users_run_music'.tr,
  //       snackPosition: SnackPosition.TOP,
  //       borderRadius: 8.0,
  //       backgroundColor: Colors.black.withOpacity(0.7),
  //       colorText: Colors.white,
  //       duration: const Duration(seconds: 2),
  //     );
  //     return;
  //   }
  //   return Get.dialog(const MusicLibrary());
  // }

  // showBottomSheet(BuildContext context) {
  //   final user = controller.room.value?.members
  //       ?.firstWhereOrNull((element) => element.id == appController.user?.id);

  //   return showModalBottomSheet(
  //     constraints: BoxConstraints(
  //       maxHeight: MediaQuery.of(context).size.height / 2.4,
  //     ),
  //     showDragHandle: true,
  //     backgroundColor: const Color.fromRGBO(40, 0, 60, 1).withOpacity(0.7),
  //     shape: const RoundedRectangleBorder(
  //         borderRadius: BorderRadius.vertical(top: Radius.circular(25.0))),
  //     isScrollControlled: true,
  //     context: Get.context!,
  //     builder: (context) {
  //       return GetBuilder<RoomChatController>(
  //         builder: (controller) {
  //           return Padding(
  //             padding: EdgeInsets.symmetric(horizontal: 20),
  //             child: GridView.count(
  //               crossAxisCount: 3, // Number of items in each row
  //               crossAxisSpacing: 20, // Spacing between each item horizontally
  //               mainAxisSpacing: 10,
  //               // childAspectRatio: 1.5,
  //               padding: EdgeInsets.all(0),
  //               children: [
  //                 if (!controller.showEditBox) _imageButton(controller),
  //                 if (!controller.showEditBox)
  //                   _effectBtn(context, controller),
  //                 Column(
  //                   children: [
  //                     IconButton(
  //                         onPressed: () {
  //                           controller.sendDice(controller.appController,
  //                               controller.room.value?.uID);
  //                           Get.back();
  //                         },
  //                         icon: Image.asset("assets/rooms/dice/ic_dice.png",
  //                             width: 50, height: 50)),
  //                     Text('dice'.tr,
  //                         style: const TextStyle(color: Colors.white))
  //                   ],
  //                 ),
  //                 Column(
  //                   children: [
  //                     IconButton(
  //                         onPressed: () {
  //                           controller.sendRoshambo(controller.appController,
  //                               controller.room.value?.uID);
  //                           Get.back();
  //                         },
  //                         icon: Image.asset(
  //                             "assets/rooms/roshambo/ic_roshambo.png",
  //                             width: 50,
  //                             height: 50)),
  //                     Text(
  //                       'roshambo'.tr,
  //                       style: const TextStyle(
  //                         color: Colors.white,
  //                       ),
  //                     )
  //                   ],
  //                 ),
  //                 Column(
  //                   children: [
  //                     IconButton(
  //                         onPressed: () {
  //                           controller.sendLuckNumber(controller.appController,
  //                               controller.room.value?.uID);
  //                           Get.back();
  //                         },
  //                         icon: Image.asset(
  //                             "assets/rooms/luck_num/ic_lucknumber.png",
  //                             width: 50,
  //                             height: 50)),
  //                     Text('lucky numbers'.tr,
  //                         style: const TextStyle(color: Colors.white))
  //                   ],
  //                 ),
  //                 if (user != null &&
  //                     (user.role == 'admin' || user.role == 'owner'))
  //                   Column(
  //                     children: [
  //                       IconButton(
  //                           onPressed: () {
  //                             Get.back();
  //                             showMusicMenu();
  //                           },
  //                           icon: Image.asset("assets/images/musical-note.png",
  //                               width: 50, height: 50)),
  //                       Text('music'.tr,
  //                           style: const TextStyle(color: Colors.white))
  //                     ],
  //                   )
  //               ],
  //             ),
  //           );
  //         },
  //       );
  //     },
  //   );
  // }

  // _optionsButton(BuildContext context) {
  //   return IconButton(
  //     onPressed: () {
  //       // _showMusicMenu();
  //       showBottomSheet(context);
  //     },
  //     icon: const Icon(
  //       FontAwesomeIcons.bars,
  //       size: 20,
  //       color: Colors.white70,
  //     ),
  //   );
  // }

  // _imageButton(controller) {
  //   return Container(
  //     margin: const EdgeInsets.symmetric(horizontal: 14),
  //     decoration: BoxDecoration(
  //         shape: BoxShape.circle,
  //         border: Border.all(width: 1, color: Colors.grey)),
  //     child: IconButton(
  //       onPressed: () {
  //         vipController.canSendImage()
  //             ? {
  //           log('send image'),
  //           controller?.pickImage(),
  //         }
  //             : Get.dialog(VipMessage());
  //       },
  //       icon: const Icon(
  //         FontAwesomeIcons.photoFilm,
  //         color: Colors.white,
  //         size: 27,
  //       ),
  //     ),
  //   );
  // }

  _getWidth(RoomChatController? controller) {
    double width = Get.width - 150;
    if (controller!.showEditBox) {
      width = Get.width - 100;
    }
    if (!controller.showEditBox && !controller.onMic) {
      width = Get.width - 140;
    }
    return width;
  }

  _textInput(RoomChatController? controller) {
    return Expanded(
      child: Container(
        // duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 5),
        width: _getWidth(controller),
        height: !controller!.showEditBox ? 40 : null,
        child: FlutterMentions(
            minLines: 1,
            maxLines: 4,
            key: controller.mentionKey,
            appendSpaceOnAdd: true,
            onTap: () async {
              final textController =
                  controller.mentionKey.currentState?.controller;
              controller.showEditBox = true;
              textController?.selection = TextSelection.fromPosition(
                  TextPosition(offset: textController.text.length));
              if (onTap != null) {
                log('calling onTap');
                Future.delayed(const Duration(milliseconds: 50), () {});
                onTap!();
              }
            },
            onChanged: (value) {
              final textController =
                  controller.mentionKey.currentState?.controller;
              final normalizedText = _normalizeText(value);
              if (textController?.text != normalizedText) {
                textController?.value = TextEditingValue(
                  text: normalizedText,
                  selection:
                  TextSelection.collapsed(offset: normalizedText.length),
                );
              }

              if (Utils.isDirectionRTL(value)) {
                controller.textRtl.value = true;
                controller.update();
              } else {
                controller.textRtl.value = false;
                controller.update();
              }
            },
            textDirection: controller.textRtl.value
                ? TextDirection.rtl
                : TextDirection.ltr,
            style: const TextStyle(
              color: Colors.black,
            ),
            suggestionPosition: SuggestionPosition.Top,
            decoration: InputDecoration(
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                hintText: 'type now'.tr,
                hintStyle: const TextStyle(color: Colors.black),
                filled: true,
                fillColor: Color(0xFFFFF9C0),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: const BorderSide(color: Colors.grey, width: 1),
                )),
            mentions: [
              Mention(
                  trigger: '@',
                  data: controller.mentions,
                  matchAll: false,
                  style: const TextStyle(color: Colors.amber),
                  disableMarkup: true,
                  suggestionBuilder: (data) {
                    return SizedBox(
                        child: Row(
                          children: [
                            Transform.scale(
                              scale: 0.7,
                              child: ProfileImageWithGifFrame(
                                  user: User.fromJson(data), ifEdited: false),
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text(data['display'])
                          ],
                        ));
                  })
            ]),
      ),
    );
  }

  String _normalizeText(String text) {
    // Replae diacritics with combining characters
    text = text.replaceAll(RegExp(r'[ًٌٍَُِّْ]'), '');

    return text;
  }
  _notifications() {
    return InkWell(
        onTap: () {
          Get.toNamed(
            AppRoute.NOTIFICATIONS,
          );
        },
        child: Container(
          width: 34,
          height: 30,
          decoration: BoxDecoration(
            border: Border.all(color: Color(0xffF7A70C), width: 3),
            borderRadius: BorderRadius.circular(10),
            shape: BoxShape.rectangle,
            image: DecorationImage(
              image: AssetImage(
                  'assets/images/bell 1.gif'
              ),
              fit: BoxFit.cover,
            ),
          ),
        )
    );
  }
  _muteMicButton(RoomChatController controller) {
    return GestureDetector(
      onTap: () {
        log('mute mic ${controller.micMuted.value}');
        if (controller.micMuted.value) {
          controller.unMute();
        } else {
          controller.muteMic();
        }
      },
      child: Obx(
              () =>  Container(
            width: 34,
            height: 30,
            decoration: BoxDecoration(
              border: Border.all(color:  Color(0xffF7A70C), width: 3),
              borderRadius: BorderRadius.circular(10),
              shape: BoxShape.rectangle,
              image: DecorationImage(
                image: AssetImage(
                  controller.micMuted.value
                      ? 'assets/images/off.gif'
                      : 'assets/images/on.gif',
                ),
                fit: BoxFit.cover,
              ),
            ),
          )


      ),
    );
  }
  _muteAllButton(RoomChatController controller) {
    return GestureDetector(
        onTap: () {
          controller.muteOrUnMuteAllSound(
              muteBool: !controller.muteAllSound.value);
        },
        child: Container(
          width: 34,
          height: 30,
          decoration: BoxDecoration(
            border: Border.all(color: Color(0xffF7A70C), width: 3),
            borderRadius: BorderRadius.circular(10),
            shape: BoxShape.rectangle,
            image: DecorationImage(
              image: AssetImage(
                controller.muteAllSound.value
                    ? 'assets/images/volumeLow.gif'
                    : 'assets/images/volumeXmark.gif',
              ),
              fit: BoxFit.cover,
            ),
          ),
        )
    );
  }

  _sendButton(RoomChatController controller, BuildContext context) {
    return GestureDetector(
      onTap: () {
        controller.sendMessage(context: context, type: 'text');
      },
      child: const Icon(
        Icons.send_rounded,
        color: Colors.white54,
        size: 30,
      ),
    );
  }
}


Widget _buildCustemButton(
    void Function()? onTap, BuildContext context) {
  return Container(
    width: 34,
    height: 30,
    decoration: BoxDecoration(
      border: Border.all(color: Color(0xffF7A70C), width: 3),
      borderRadius: BorderRadius.circular(10),
      shape: BoxShape.rectangle,
      image: DecorationImage(
        image: AssetImage(
            'assets/images/em6b_o1 1.gif'
        ),
        fit: BoxFit.cover,
      ),
    ),
    child: InkWell(onTap: onTap, child: Center()),
  );
}
_showEmojiButtomSheet(BuildContext context) {
  BoomGameController boomGameController = Get.find<BoomGameController>();
  if(boomGameController.isGameMode.value){
    Utils.showUpperSnackBar("لا يمكن ارسال الايموجي اثناء اللعبة");
  }else{
    return showModalBottomSheet(
    constraints: BoxConstraints(
      maxHeight: MediaQuery.of(context).size.height / 2.4,
    ),
    showDragHandle: true,
    backgroundColor: const Color.fromRGBO(40, 0, 60, 1).withOpacity(0.7),
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25.0))),
    isScrollControlled: true,
    context: Get.context!,
    builder: (context) {
      return GetBuilder<RoomChatController>(
        builder: (controller) {
          return Padding(
            padding:const EdgeInsets.symmetric(horizontal: 20),
            child: GridView.builder(
              gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 6, crossAxisSpacing: 10, mainAxisSpacing: 10),
              itemCount: controller.emojiImgs.length,
              itemBuilder: (context, index) {
                return  Container(
                    width: Utils.mySize(context, 100.0, height: false),
                    height: Utils.mySize(context, 100.0, height: true),
                    decoration:const BoxDecoration(
                      shape: BoxShape.circle,

                    ),
                    child: InkWell(
                      onTap: () async{

                        controller.selectedEmoji.value=controller.emojiImgs[index];
                        controller.sendEmoji();

                      },
                      child: ClipOval(
                          child: Image.asset(controller.emojiImgs[index],fit: BoxFit.cover,)),
                    ));
              },
              // childAspectRatio: 1.5,
              padding: EdgeInsets.all(0),
            ),
          );
        },
      );
    },
  );
  }
  
}

_effectBtn(BuildContext context, RoomChatController? controller) {
  return MediaQuery.of(context).viewInsets.bottom == 0
      ? GestureDetector(
    onTap: () {
      controller!.disabledGifs.value = !controller.disabledGifs.value;
      controller.update();
    },
    child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
                width: 1,
                color: controller!.disabledGifs.value
                    ? Colors.white
                    : Colors.white30)),
        child: const Center(
            child: Icon(
              FontAwesomeIcons.wandMagicSparkles,
              color: Colors.white,
              size: 27,
            ))),
  )
      : const SizedBox();
}
