import 'package:alma_chat/Model/message_text.dart';
import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/screen/room/widgets/dice.dart';
import 'package:alma_chat/Model/luck_num.dart';
import 'package:alma_chat/screen/room/widgets/luck_num_message.dart';
import 'package:alma_chat/screen/room/widgets/roshambo.dart';
import 'package:alma_chat/screen/room/widgets/roshambo_message.dart';
import 'package:alma_chat/widgets/image_preview.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:alma_chat/widgets/profile_image_with_gif_fram.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'dice_message.dart';
import '../../../Service/util.dart';
import 'bubble.dart';
import 'profile_room_card.dart';
import 'user_badges.dart';

class RoomComment extends GetView<RoomChatController> {
  final MessageText? comment;
  final int? prevSenderUid;

  // final controller = Get.find<RoomChatController>();

  const RoomComment(
    this.comment,
    this.prevSenderUid, {
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print(  comment!.text!.split("|"));
    log("user id ${comment?.sender?.uID}");
    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (comment?.onTap != null) {
            comment!.onTap!();
          }
        },
        child: Padding(
          padding: const EdgeInsets.only(top:10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            
            children: [
              SizedBox(
                width: Get.width / 1.3,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 5),
                  child: BubbleView(
                      padding: const EdgeInsets.only(
                          top: 10, bottom: 15, left: 10, right: 15),
                      user: comment?.sender,
                      child: Row(
                        children: [
                          comment?.sender?.uID != -1
                              ? userMessage(comment)
                              : Container(),
                          const SizedBox(
                            width: 10,
                          ),
                          Flexible(
                            
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                 comment?.sender?.uID != -1
                                ? Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          Utils.fullName(user: comment?.sender),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 12),
                                        ),
                                      ),
                                      UserBadges(user: comment?.sender)
                                    ],
                                  )
                                : Container(),
                            const SizedBox(
                              height: 5,
                            ),
                                _message(comment!),
                              ],
                            ),
                          ),
                        ],
                      )),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _message(MessageText message) {
    if (message.type == MessageType.file) {
      return InkWell(
        onTap: () {
          showImageView(comment?.text?.trim() ?? '');
        },
        child: 
             MyImage(
                height: Utils.iphoneSize(100, height: false),
                width: Utils.iphoneSize(100, height: false),
                path: comment?.text?.trim(),
                defaultPath: 'assets/rooms/error-load-img.png',
              ),
      );
    }
    if (message.type == MessageType.text) {
      return GestureDetector(
        onLongPress: () {
          Clipboard.setData(ClipboardData(text: comment?.text ?? ''));
          Utils.openSnackBar(
              title: 'copied text successfully'.tr,
              message: comment?.text ?? '');
        },
        onTap: () {
          if (comment?.onTap != null) {
            comment?.onTap!();
          }
        },
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const SizedBox(
            width: 5,
          ),

       comment!.text!.contains("emoji")
            ? Image.asset(
                height: Utils.iphoneSize(60, height: false),
                width: Utils.iphoneSize(60, height: false),
             comment!.text!.split("|").last,
              ) :  Text(comment?.text ?? '',
              softWrap: true,
              style: const TextStyle(color: Colors.white, fontSize: 10))
        ]),
      );
    }
    if (message.type == MessageType.dice) {
      return _getDice(message.payload);
    }
    if (message.type == MessageType.lucknum) {
      return _getLuckNum(message.payload);
    }
    if (message.type == MessageType.roshambo) {
      return _getRoshambo(message.payload);
    }
    if (message.systemMessage != null && message.systemMessage!) {
      return Text(comment?.text ?? '',
          softWrap: true,
          style: const TextStyle(color: Colors.white, fontSize: 13));
    }
    return const SizedBox();
  }

  _getRoshambo(payload) {
    if (payload == null) return const SizedBox();
    Roshambo roshambo = Roshambo.fromJson(payload);
    return RoshamboMessage(roshambo: roshambo);
  }

  _getDice(payload) {
    if (payload == null) return const SizedBox();
    Dice dice = Dice.fromJson(payload);
    return DiceMessage(dice: dice);
  }

  _getLuckNum(payload) {
    if (payload == null) return const SizedBox();
    LuckNum luckNum = LuckNum.fromJson(payload);
    return LuckNumMessage(
      luckNum: luckNum,
    );
  }

  userMessage(MessageText? comment) {
    return InkWell(
      onTap: () {
        if (comment?.sender?.uID != -1) {
          showModalBottomSheet(
              backgroundColor: Colors.transparent,
              context: Get.context!,
              builder: (context) {
                return ProfileRoomCard(
                  member: (comment?.sender)!,
                  micIndex: -1,
                );
              });
        }
      },
      child: ProfileImageWithGifFrame(
        width: 35,
        height: 35,
        user: comment?.sender,
        ifEdited: false,
      ),
    );
  }

  systemMessage(comment) {
    return const CircleAvatar(
      backgroundColor: Colors.transparent,
    );
  }

  hasBubble(User? user) {
    final check =
        user?.settings?.firstWhereOrNull((element) => element.key == 'bubble');
    return check != null ? true : false;
  }

  getMessageText(String? message) {
    String text = '';
    if (message != null) {
      final parts = message.split('\n');
      for (var part in parts) {
        if (!part.startsWith('@')) {
          final parts = message.split(' ');
          log(parts.length);
          for (var item in parts) {
            if (!item.startsWith('@')) {
              text += '$item ';
            }
          }
        } else {
          text = message;
        }
      }
    }
    return Text(text, style: const TextStyle(fontSize: 13, color: Colors.grey));
  }

  getMention(List<String>? mentions) {
    String text = '';
    if (mentions != null) {
      for (var item in mentions) {
        text += '$item\n';
      }
    }
    return text != ''
        ? Text(text, style: const TextStyle(color: Colors.blue, fontSize: 13))
        : const SizedBox();
  }
}
