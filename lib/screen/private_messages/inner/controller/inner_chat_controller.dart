import 'package:alma_chat/Model/outer_private_chat.dart';
import 'package:alma_chat/Model/private_message.dart';
import 'package:alma_chat/injections.dart';
import 'package:alma_chat/screen/private_messages/outer/controller/chats_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../../../../Model/user.dart';
import '../../../../Repository/chat_repository.dart';
import '../../../../Repository/room_repo.dart';
import '../../../../Service/Debug/print.dart';
import '../../../../Service/util.dart';
import '../../../../app_controller.dart';

class InnerChatController extends GetxController {
  AppController appCont = Get.find<AppController>();
  final chatController = Get.find<ChatsController>();
  final RxBool showEmoji = false.obs;
  final scrollController = ScrollController();
  final messageTFCont = TextEditingController();
  final ChatRepository repository = sl<ChatRepository>();

  final RxInt pageNumber = 1.obs;
  Rx<RefreshController> refreshController = RefreshController().obs;
  late OuterPrivateChat selectedChat;
  RxList<PrivateMessage?> allMessages = <PrivateMessage?>[].obs;
  RxBool isLoadingMessages = true.obs;

  @override
  Future<void> onInit() async {
    sendMessageResponse();
    print(Get.arguments);
    selectedChat = Get.arguments;
    chatController.activeChat.value = selectedChat.id ?? 0;
    log('selected chat: ${selectedChat.id}');
    await initPrivateMessage();
    markAllAsRead();
    appCont.client.on('read_all', onRead);
    super.onInit();
  }

  @override
  void onClose() {
    chatController.activeChat.value = 0;
    log('active chat set to ${chatController.activeChat.value}');
    appCont.client.off('read_all');
    super.onClose();
  }

  onRead(data) {
    log('read all recieved');
    log(data);
    if (data['chat_id'] != null && data['chat_id'] == selectedChat.id) {
      removeUnreadCount();
      for (int i = 0; i < allMessages.length; i++) {
        if (amSender(appCont.user!.id!) &&
            !allMessages[i]!.readByReciever! &&
            data['read_by'] == 'reciever') {
          allMessages[i]?.readByReciever = true;
        } else if (selectedChat.senderId == appCont.user?.id &&
            !allMessages[i]!.readBySender!) {
          allMessages[i]?.readBySender = true;
        }
      }
      allMessages.refresh();
      refresh();
    }
  }

  markAllAsRead() async {
    log('marking messages as read ${selectedChat.id}');
    appCont.client.emit('read_all', {'chat_id': selectedChat.id});
    removeUnreadCount();
  }

  removeUnreadCount() {
    final index = chatController.listChats
        .indexWhere((element) => element?.id == selectedChat.id);
    if (index != -1) {
      chatController.listChats[index]?.unreadCount = 0;
      chatController.listChats.refresh();
    }
  }

  initPrivateMessage() async {
    log('init private message');
    if (selectedChat.id != null && selectedChat.id != -1) {
      final res = await repository.initPrivateChat(
          chatId: selectedChat.id ?? 0, page: pageNumber.value);
      res.fold((l) {
        allMessages.addAll(l);
        pageNumber.value++;
      }, (r) => Utils.showToast(r.message!));
    }
    isLoadingMessages.value = false;
  }

  pickImage() async {
    XFile? pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1800,
      maxHeight: 1800,
    );
    log(pickedFile?.path ?? "not found");
    if (pickedFile != null) {
      String tempPathImg = pickedFile.path;
      Utils.openLoadingDialog();
      var res = await RoomRepository().imageServerPath(filePath: tempPathImg);
      Get.back();
      res.fold((l) {
        l.trim();
        sendMessage(
            message: l, type: 'image', userId: selectedChat.receiverId!);
      }, (r) {
        Utils.openSnackBar(
            title: r.type.toString(), message: r.message.toString());
      });
    }
  }

  User? getUserFromId({required int userId}) {
    if (selectedChat.sender?.id == userId) {
      return selectedChat.sender;
    } else {
      return selectedChat.receiver;
    }
  }

  bool ifMe({required int userId}) {
    if (appCont.user?.id == userId) {
      return true;
    } else {
      return false;
    }
  }

  bool amSender(int userId) {
    if (selectedChat.senderId == userId) return true;
    return false;
  }

  send() {
    if (messageTFCont.text.isNotEmpty) {
      sendMessage(
          userId: selectedChat.receiverId!,
          type: 'text',
          message: messageTFCont.text);
      messageTFCont.clear();
    }
  }

  sendMessage({
    required int userId,
    required String type,
    required String message,
  }) {
    appCont.client.emit('private_message', {
      'user_id': userId,
      'type': type,
      'message': message,
    });
  }

  sendMessageResponse() {
    appCont.client.on('private_message_response', (data) {
      log('send message response:');
      Utils.printAll(data.toString());
      if (data['status'] == 'success') {
        PrivateMessage? message = PrivateMessage.fromJson(data['message']);
        // allMessages.insert(allMessages.length-1,message);

        allMessages.insert(0, message);
        // notificationMessage(message);
        maxScrollControllerReversed();
        // Utils.maxScrollController(scrollController);
        // selectedChat.lMessage = message;
        bool chatNew = true;
        ChatsController chatsCont = Get.find<ChatsController>();
        for (var chat in chatsCont.listChats) {
          log("ChatId: ${chat?.id}, selectedChat: ${selectedChat.id}");
          log("message: $message");
          if (chat?.id == selectedChat.id) {
            chat?.lMessage = message;
            chatNew = false;
            break;
          }
        }
        if (chatNew) {
          selectedChat.id = message.chatId;
          selectedChat.lMessage = message;
          chatsCont.listChats.insert(0, selectedChat);
        }
        chatsCont.listChats.refresh();
      } else {
        Utils.openSnackBar(title: data['message']);
      }
    });
  }

  maxScrollControllerReversed() {
    if (scrollController.hasClients) {
      scrollController.position.animateTo(
        0.0,
        duration: const Duration(milliseconds: 600),
        curve: Curves.fastOutSlowIn,
      );
    }
  }

  getTimeAgo(PrivateMessage privateMessage) {
    DateTime messageDateTime = DateTime.parse(privateMessage.createdAt!);
    String timeAgo = timeago.format(messageDateTime, locale: 'en');
    return timeAgo;
  }
}
