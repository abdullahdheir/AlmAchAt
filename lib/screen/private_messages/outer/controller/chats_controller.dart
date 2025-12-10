import 'package:alma_chat/Model/blocked_user.dart';
import 'package:alma_chat/Model/outer_private_chat.dart';
import 'package:alma_chat/Model/private_message.dart';
import 'package:alma_chat/Repository/chat_repository.dart';
import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/injections.dart';
import 'package:alma_chat/screen/private_messages/inner/controller/inner_chat_controller.dart';
import 'package:alma_chat/widgets/loading_dialog.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../../Model/user.dart';
import '../../../../Repository/user_repository.dart';
import '../../../../Service/Debug/print.dart';
import '../../../../Service/faileur.dart';
import '../../../../init_notification.dart';
import '../../../home/controller/bottom_bar_controller.dart';
import '../../inner/screens/chat_screen.dart';
import '../binding/chats_binding.dart';

class ChatsController extends GetxController {
  AppController appCont = Get.find<AppController>();
  final BottomController _bottomController = Get.find<BottomController>();
  final ChatRepository repository = sl<ChatRepository>();
  RxInt pageNumber = 1.obs;
  Rx<RefreshController> refreshController = RefreshController().obs;
  RxList<User?> blockedUsers = <User?>[].obs;
  RxList<OuterPrivateChat?> listChats = <OuterPrivateChat?>[].obs;
  RxBool isLoadingListChats = true.obs;
  RxInt activeChat = 0.obs;

  @override
  Future<void> onInit() async {
    await getListChatPagination();
    await getBlockedUsers();
    appCont.client.on('private_message', receiveMessage);
    super.onInit();
  }

  getBlockedUsers() async {
    final res = await UserRepository().getUserBlackList();
    res.fold((l) {
      blockedUsers.value = l;
      log(l);
    }, (r) {
      log('error loading'.tr);
    });
  }

  blockUser({required int userId}) async {
    Utils.openLoadingDialog();
    Either<BlockedUser?, Failure> res =
        await UserRepository().blockUser(userId);
    Get.back();
    res.fold((l) {
      BlockedUser? blockedUser = l;
      blockedUsers.add(listChats
          .firstWhere(
              (element) => element?.receiverId == blockedUser?.blockedId)
          ?.receiver);
      Utils.openSnackBar(title: 'success'.tr, message: 'blocked'.tr);
    }, (r) {
      Utils.openSnackBar(title: 'error'.tr);
    });
  }

  unblockUser({required int userId}) async {
    Utils.openLoadingDialog();
    final res = await UserRepository().unblockUser(userId);
    Get.back();
    res.fold((l) {
      blockedUsers.removeWhere((element) => element?.id == userId);
      Utils.openSnackBar(
          title: 'success'.tr, message: 'unblocked successfully'.tr);
      // return true;
    }, (r) {
      Utils.openSnackBar(title: 'failure'.tr, message: 'try again later'.tr);
      // return false;
    });
  }

  changeSender(OuterPrivateChat selectedChat) {
    if (selectedChat.sender?.id != appCont.user?.id) {
      User? tempUser = selectedChat.sender;
      selectedChat.sender = selectedChat.receiver!;
      selectedChat.receiver = tempUser;
      int tempId = selectedChat.senderId!;
      selectedChat.senderId = selectedChat.receiverId;
      selectedChat.receiverId = tempId;
    } else {
      return;
    }
  }

  getListChatPagination() async {
    final res =
        await repository.getOuterPrivateChatPaginate(pageIdx: pageNumber.value);
    res.fold(
      (l) {
        if (l.isEmpty) {
          refreshController.value.loadNoData();
        } else {
          if (pageNumber.value == 1) {
            listChats.clear();
          }
          l.sort((a, b) => b?.unreadCount ?? 0.compareTo(a?.unreadCount ?? 0));
          listChats.addAll(l);
          for (var item in listChats) {
            changeSender(item!);
          }
          pageNumber.value++;
          refreshController.value.loadComplete();
        }
      },
      (r) {
        refreshController.value.loadNoData();
        if (r.type != FailureType.noData) {
          refreshController.value.loadFailed();
          Utils.openSnackBar(
            title: "get live rooms error".tr,
            message: r.message!.toString(),
          );
        }
      },
    );
    isLoadingListChats.value = false;
  }

  openOuterChatButton({User? receiver}) {
    OuterPrivateChat? outerChat;
    for (var chat in listChats) {
      if (chat?.receiverId == receiver?.id) {
        outerChat = chat;
      }
    }

    outerChat ??= OuterPrivateChat(
        sender: appCont.user,
        senderId: appCont.user?.id,
        receiver: receiver,
        receiverId: receiver?.id,
        id: -1,
        lMessage: PrivateMessage());

    Get.to(() => const ChatScreen(),
        binding: ChatsBinding(), arguments: outerChat);
  }

  receiveMessage(data) {
    log('message recived');
    User? sender = User.fromJson(data['sender']);
    PrivateMessage message = PrivateMessage.fromJson(data['message']);
    OuterPrivateChat outerChat = OuterPrivateChat.fromJson(data['chat']);

    log("OuterPrivateChat $outerChat ");

    outerChat.receiver = appCont.user;
    outerChat.receiverId = appCont.user?.id;
    outerChat.sender = sender;
    outerChat.senderId = sender.id;

    bool chatNew = true;
    for (OuterPrivateChat? item in listChats) {
      if (item?.id == outerChat.id) {
        item?.lMessage = message;
        item?.unreadCount = (item.unreadCount ?? 0) + 1;
        chatNew = false;
      }
    }
    if (chatNew) {
      listChats.insert(0, outerChat);
    } else {
      final index =
          listChats.indexWhere((element) => element?.id == outerChat.id);
      if (index != -1) {
        final chat = listChats[index];
        listChats.removeAt(index);
        listChats.insert(0, chat);
      }
    }
    listChats.refresh();
    try {
      InnerChatController innerChatCont = Get.find<InnerChatController>();
      if (innerChatCont.selectedChat.id == outerChat.id) {
        // innerChatCont.allMessages.add(message);
        innerChatCont.allMessages.insert(0, message);
        innerChatCont.maxScrollControllerReversed();
        innerChatCont.markAllAsRead();
      }
    } catch (e) {
      log(e);
    }
    _notificationMessage(outerChat, message);
    // if (activeChat.value != outerChat.id) {
    // String content = '${Utils.fullName(user: outerChat.sender)}: ${message.message}';
    // showMessageNotification(
    //     message: content,
    //     action: () {
    //       Get.toNamed(AppRoute.INNER_CHAT, arguments: outerChat);
    //     });
    // }
  }

  deleteChat(BuildContext context, int chatId) async {
    showLoadingDialog();
    refresh();
    final result = await repository.deleteChat(chatId);
    result.fold((l) async {
      Utils.showSnackBar(context: context, message: 'success'.tr);
      pageNumber.value--;

      await getListChatPagination();
    }, (r) => Utils.showSnackBar(context: context, message: r.message!));
    if (Get.isDialogOpen!) {
      Get.back();
    }
  }

  _notificationMessage(
      OuterPrivateChat? outerChat, PrivateMessage privateMessage) {
    bool important = true;
    if (Get.currentRoute == AppRoute.INNER_CHAT ||
        (Get.currentRoute == AppRoute.MAIN_HOME &&
            _bottomController.selectedIndex.value == 3)) {
      important = false;
    }
    try {
      if (privateMessage.type == 'text') {
        InitNotification.showFlutterNotification(
            outerChat!.id!,
            privateMessage.id!,
            Utils.fullName(user: outerChat.sender),
            privateMessage.message!,
            outerChat.toJson(),
            important);
      } else {
        InitNotification.showFlutterNotification(
            outerChat!.id!,
            privateMessage.id!,
            Utils.fullName(user: outerChat.sender),
            'photo'.tr,
            outerChat.toJson(),
            important);
      }
    } catch (e) {
      log(e);
    }
  }
}
