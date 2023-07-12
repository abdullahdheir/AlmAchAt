import 'dart:typed_data';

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
import 'package:flutter/services.dart';
import 'package:flutter_mentions/flutter_mentions.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:svgaplayer_flutter/svgaplayer_flutter.dart';

import '../../../Service/Debug/print.dart';
import '../../../widgets/profile_image_with_gif_fram.dart';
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
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                _buildCustemButton(CupertinoIcons.smiley, () {
                  _showEmojiButtomSheet(context);
                }, context),
                SizedBox(
                  width: 10,
                ),
                if (!controller.showEditBox && controller.onMic)
                  _buildCustemButton(
                      controller.micMuted.value
                          ? CupertinoIcons.mic_slash_fill
                          : CupertinoIcons.mic_fill, () {
                    log('mute mic ${controller.micMuted.value}');
                    if (controller.micMuted.value) {
                      controller.unMute();
                    } else {
                      controller.muteMic();
                    }
                  }, context),
                _textInput(controller),
              
                // if (!controller.showEditBox) _muteAllButton(controller),
                const SizedBox(
                  width: 5,
                ),
                if (controller.showEditBox) _sendButton(controller, context),
                // if (!controller.showEditBox && controller.onMic)
                //  _muteMicButton(controller),
                const SizedBox(
                  width: 5,
                ),
                //gift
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
                    width: MediaQuery.of(context).size.width / 11,
                    height: MediaQuery.of(context).size.width / 11,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage(
                          'assets/images/gift_image.png',
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ],
        ));
  }

  showMusicMenu() {
    log("Is in mic: ${controller.onMic}");
    if (!controller.onMic) {
      // Get.showSnackbar(GetSnackBar(
      //   message: 'only_on_mic_users_run_music'.tr,
      // ));
      Get.snackbar(
        'sorry'.tr,
        'only_on_mic_users_run_music'.tr,
        snackPosition: SnackPosition.TOP,
        borderRadius: 8.0,
        backgroundColor: Colors.black.withOpacity(0.7),
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
      return;
    }
    return Get.dialog(const MusicLibrary());
  }

  Widget _buildCustemButton(
      IconData img, void Function()? onTap, BuildContext context) {
    return Container(
      height: Utils.mySize(context, 37, height: true),
      width: Utils.mySize(context, 37, height: true),
      decoration: BoxDecoration(
          color: Color(0xffD9D9D9), borderRadius: BorderRadius.circular(50)),
      child: InkWell(onTap: onTap, child: Center(child: Icon(img))),
    );
  }

  _showEmojiButtomSheet(BuildContext context) {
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
              color: Colors.grey,
            ),
            suggestionPosition: SuggestionPosition.Top,
            decoration: InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                hintText: 'type now'.tr,
                hintStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: Colors.black45,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: const BorderSide(color: Colors.grey, width: 1),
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
                            findRoomController: false,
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
        () => Icon(
          controller.micMuted.value
              ? CupertinoIcons.mic_slash_fill
              : CupertinoIcons.mic_fill,
          color: Colors.white70,
        ),
      ),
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


