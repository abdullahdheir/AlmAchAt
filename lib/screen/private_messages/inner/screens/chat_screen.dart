import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/private_messages/inner/controller/inner_chat_controller.dart';
import 'package:alma_chat/screen/private_messages/inner/widgets/message_item.dart';
import 'package:alma_chat/screen/room/controller/vip_controller.dart';
import 'package:alma_chat/screen/vip/screens/vip_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../../Service/Config/theme.dart';
import '../../../../Service/Debug/print.dart';
import '../../../../widgets/emojis.dart';
import '../../../../widgets/image_view.screen.dart';
import '../../outer/screens/no_chats_screen.dart';
import '../widgets/app_bar.dart';

class ChatScreen extends GetView<InnerChatController> {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: () async {
          if (controller.showEmoji.value) {
            controller.showEmoji.value = false;
            return false;
          } else {
            return true;
          }
        },
        child: Scaffold(
          body: SizedBox(
            width: MediaQuery.of(context).size.width,
            height: Get.height,
            child: Obx(() => Column(
                  children: [
                    ChatAppBar(
                      user: controller.appCont.user?.id ==
                              controller.selectedChat.senderId
                          ? controller.selectedChat.receiver!
                          : controller.selectedChat.sender!,
                    ),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        width: Get.width,
                        height: Get.height,
                        child: controller.isLoadingMessages.value
                            ? Center(
                                child: CircularProgressIndicator(
                                  color: pink,
                                ),
                              )
                            : SmartRefresher(
                                reverse: true,
                                controller: controller.refreshController.value,
                                enablePullUp: true,
                                enablePullDown: false,
                                onLoading: () {
                                  controller.initPrivateMessage();
                                },
                                footer: CustomFooter(
                                  builder: (context, mode) {
                                    Widget body = const SizedBox();
                                    if (mode == LoadStatus.loading) {
                                      body = const CircularProgressIndicator();
                                    }
                                    return Center(child: body);
                                  },
                                ),
                                child: controller.allMessages.isEmpty
                                    ? const NoChatsScreen()
                                    : ListView.builder(
                                        shrinkWrap: true,
                                        reverse: true,
                                        padding:
                                            const EdgeInsets.only(bottom: 10),
                                        itemCount:
                                            controller.allMessages.length,
                                        controller: controller.scrollController,
                                        itemBuilder:
                                            (BuildContext context, int index) {
                                          return GestureDetector(
                                            onTap: () {
                                              if (controller.allMessages[index]!
                                                      .type ==
                                                  'image') {
                                                Get.to(() => ImageViewWScreen(
                                                      imageUrl: controller
                                                          .allMessages[index]!
                                                          .message!
                                                          .trim(),
                                                    ));
                                              }
                                            },
                                            onLongPress: () {
                                              Clipboard.setData(ClipboardData(
                                                  text: controller
                                                          .allMessages[index]!
                                                          .message ??
                                                      ''));
                                              Utils.showToast('copied'.tr);
                                            },
                                            child: MessageItem(
                                              message: controller
                                                  .allMessages[index]!,
                                            ),
                                          );
                                        },
                                      ),
                              ),
                      ),
                    ),
                    bottomBar(),
                    buildEmojis(
                        !controller.showEmoji.value, controller.messageTFCont),
                  ],
                )),
          ),
        ));
  }

  bottomBar() {
    return Container(
      // height: Utils.iphoneSize(70, height: true),
      padding: EdgeInsets.symmetric(
        horizontal: Utils.iphoneSize(20, height: false),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller.messageTFCont,
              minLines: 1,
              maxLines: 4,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: const Color(0xffEEEEEE),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          // MediaQuery.of(Get.context!).viewInsets.bottom == 0
          //     ?
          IconButton(
            padding: EdgeInsets.zero,
            splashRadius: 1,
            onPressed: () {
              controller.showEmoji.toggle();
            },
            icon: const Icon(
              size: 30,
              Icons.emoji_emotions_outlined,
            ),
          ),
          // : const SizedBox(),
          MediaQuery.of(Get.context!).viewInsets.bottom == 0
              ? InkWell(
                  onTap: () {
                    VipController vipController = Get.find<VipController>();
                    vipController.canSendImage()
                        ? {
                            log('send image'),
                            controller.pickImage(),
                          }
                        : Get.dialog(VipMessage());
                  },
                  child: Image.asset(
                    'assets/chats/vip_image.png',
                    width: 30,
                    height: 30,
                  ),
                )
              : const SizedBox(),
          // MediaQuery.of(context).viewInsets.bottom == 0
          //     ? IconButton(
          //         onPressed: () {},
          //         icon: const Icon(
          //           Icons.mic,
          //         ),
          //       )
          //     : const SizedBox(),
          // MediaQuery.of(context).viewInsets.bottom == 0
          // ? const SizedBox() :
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: () {
                log('send message');
                controller.send();
                // controller.sendMessage(
                //     userId: 2,
                //     type: 'text',
                //     message: 'hi rayan');
              },
              child: Container(
                width: MediaQuery.of(Get.context!).size.width / 11,
                height: MediaQuery.of(Get.context!).size.width / 11,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      Color(
                        0xff702BA7,
                      ),
                      Color(
                        0xff9F3A95,
                      ),
                    ],
                  ),
                ),
                child: const Icon(
                  Icons.send,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
