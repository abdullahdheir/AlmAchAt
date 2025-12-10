import 'package:alma_chat/Model/outer_private_chat.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../Service/util.dart';
import '../../../../widgets/profile_online_flag.dart';
import '../controller/chats_controller.dart';

class OuterChatItem extends GetView<ChatsController> {
  final OuterPrivateChat chat;

  const OuterChatItem({required this.chat, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final sender = chat.senderId == controller.appCont.user?.id ? chat.receiver : chat.sender;
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Material(
        elevation: 0,
        borderRadius: BorderRadius.circular(10),
        color: const Color(
          0XFFD9D9D9,
        ).withOpacity(
          0.3,
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Row(
            children: [
              Container(
                height: Utils.iphoneSize(70, height: false),
                width: Utils.iphoneSize(70, height: false),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                ),
                child: ProfileOnlineFlag(user: sender),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    Utils.fullName(user: sender),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    chat.lMessage?.message ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.grey),
                  )
                ],
              )),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (chat.unreadCount != null && chat.unreadCount! > 0)
                    Container(
                      width: 20,
                      height: 20,
                      decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.red),
                      child: Center(
                        child: Text(chat.unreadCount.toString(), style: const TextStyle(color: Colors.white, fontSize: 10)),
                      ),
                    ),
                  PopupMenuButton(
                      constraints: BoxConstraints(
                        maxWidth: Get.width / 1.7,
                        maxHeight: Get.height / 7,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
                        side: const BorderSide(
                          width: 0.5,
                          color: Color(0XFF7c7c7c),
                        ),
                      ),
                      padding: const EdgeInsets.all(0),
                      elevation: 0.5,
                      offset: const Offset(10, 30),
                      color: Colors.white,
                      icon: Image.asset(
                        'assets/images/options.png',
                      ),
                      itemBuilder: (context) {
                        return [
                          PopupMenuItem(
                            height: Get.height / 27,
                            child: GestureDetector(
                              onTap: () {
                                Utils.back();
                                if (controller.blockedUsers.indexWhere((element) => element?.id == chat.receiverId) == -1) {
                                  controller.blockUser(userId: (chat.receiverId)!);
                                } else {
                                  controller.unblockUser(userId: chat.receiverId!);
                                }
                              },
                              child: Row(
                                children: [
                                  Image.asset(
                                    'assets/images/حظر المستخدم.png',
                                  ),
                                  Flexible(
                                    child: Text(
                                      controller.blockedUsers.indexWhere((element) => element?.id == chat.receiverId) == -1 ? 'block user'.tr : 'unblock'.tr,
                                      textAlign: TextAlign.right,
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                      style: const TextStyle(
                                        fontSize: 14,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                          PopupMenuItem(
                            height: Get.height / 27,
                            child: Row(
                              children: [
                                Image.asset(
                                  'assets/images/حذف المحادثة.png',
                                ),
                                Flexible(
                                  child: Text(
                                    'delete chat'.tr,
                                    textAlign: TextAlign.right,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: const TextStyle(
                                      fontSize: 14,
                                    ),
                                  ),
                                )
                              ],
                            ),
                            onTap: () {
                              Get.back();
                              controller.deleteChat(context, chat.id!);
                            },
                          ),
                          PopupMenuItem(
                            height: Get.height / 27,
                            child: Row(
                              children: [
                                Image.asset(
                                  'assets/images/تفعيل اشعارات المحادثة.png',
                                ),
                                Flexible(
                                  child: Text(
                                    'enable chat notifications'.tr,
                                    textAlign: TextAlign.right,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: const TextStyle(
                                      fontSize: 14,
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ];
                      }),
                  Flexible(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Text(
                        Utils.myDateFormat(date: chat.lMessage?.createdAt, full: false),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
