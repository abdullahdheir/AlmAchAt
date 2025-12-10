import 'package:alma_chat/Model/support_chat_message.dart';
import 'package:alma_chat/widgets/scroll_behavior.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_chat_bubble/chat_bubble.dart';
import '../controllers/direct_support_controller.dart';
import '../widget/chat_textfield_message.dart';

class DirectSupportView extends GetView<DirectSupportController> {
  const DirectSupportView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/rooms/default_background.png'))),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            centerTitle: true,
            elevation: 0,
            title: Text('Direct Support'.tr),
          ),
          body: controller.loading
              ? const Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : SizedBox(
                  child: Column(
                    children: [
                      Expanded(
                        flex: 9,
                        child:Obx(() =>  ListView.builder(
                         reverse: true,
                            scrollDirection: Axis.vertical,
                            shrinkWrap: true,
                            itemCount: controller.messages.length,
                            controller: controller.scrollController,
                            itemBuilder: (context, index) {
                              SupportChatMessage? message =
                                  controller.messages[index];
                              final isSender = message?.senderId ==
                                      controller.appController.user?.id
                                  ? true
                                  : false;
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                child: ChatBubble(
                                  alignment: isSender
                                      ? Alignment.centerRight
                                      : Alignment.centerLeft,
                                  clipper: ChatBubbleClipper4(
                                      type: isSender
                                          ? BubbleType.sendBubble
                                          : BubbleType.receiverBubble),
                                  elevation: 0,
                                  backGroundColor: isSender
                                      ? Colors.black45
                                      : Colors.white24,
                                  child: Text(
                                    message?.message ?? '',
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ),
                              );
                            })),
                      ),
                      const ChatTextFieldMessage()
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
