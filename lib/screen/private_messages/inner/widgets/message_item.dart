import 'package:alma_chat/Model/private_message.dart';
import 'package:alma_chat/screen/private_messages/inner/controller/inner_chat_controller.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_chat_bubble/chat_bubble.dart';
import 'package:get/get.dart';

import '../../../../Model/user.dart';
import '../../../../Service/util.dart';

class MessageItem extends GetView<InnerChatController> {
  late final User user;
  final PrivateMessage message;
  late final bool me;
  late final bool amSender;

  MessageItem({required this.message, Key? key}) : super(key: key) {
    user = controller.getUserFromId(userId: message.senderId!) ?? User();
    me = controller.ifMe(userId: message.senderId!);
    amSender = controller.amSender(user.id!);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: me ? TextDirection.rtl : TextDirection.rtl,
      child: message.type == 'text'
          ? Column(
              children: [
                ChatBubble(
                    elevation: 0,
                    alignment: me ? Alignment.topRight : Alignment.topLeft,
                    clipper: me ? ChatBubbleClipper4(type: BubbleType.sendBubble) : ChatBubbleClipper4(type: BubbleType.receiverBubble),
                    backGroundColor: me ? const Color.fromRGBO(223, 236, 255, 0.58) : Colors.blue[100],
                    child: Text(
                      message.message ?? '',
                      style: const TextStyle(fontSize: 15),
                    )),
                Row(
                  mainAxisAlignment: me ? MainAxisAlignment.start : MainAxisAlignment.end,
                  children: [
                    Text(
                      controller.getTimeAgo(message),
                      textDirection: TextDirection.ltr,
                      style: const TextStyle(color: Colors.blueGrey, fontSize: 10),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    if (amSender && message.readByReciever!)
                      const Icon(
                        Icons.check_circle,
                        size: 13,
                      ),
                    if (amSender && !message.readByReciever!)
                      const Icon(
                        Icons.check_circle_outline,
                        size: 13,
                      ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                )
              ],
            )
          : MyImage(
              height: Utils.iphoneSize(200, height: false),
              width: Utils.iphoneSize(200, height: false),
              path: message.message?.trim(),
              defaultPath: 'assets/rooms/error-load-img.png',
            ),
    );
  }
}
