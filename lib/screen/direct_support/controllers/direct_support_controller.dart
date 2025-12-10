import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/injections.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import '../../../Repository/support_chat_repository.dart';
import '../../../Model/support_chat_message.dart';

class DirectSupportController extends GetxController {
  final scrollController = ScrollController();
  final messageController = TextEditingController();
  final appController = Get.find<AppController>();
  final repository = sl<SupportChatRepository>();
  final RxList<SupportChatMessage?> messages = <SupportChatMessage?>[].obs;
  final RxBool _loading = true.obs;

  bool get loading => _loading.value;
  @override
  void onInit() {
    super.onInit();
    fetchMessages();
  }

  maxScrollController() {
    SchedulerBinding.instance.addPostFrameCallback(
        (_) => Utils.maxScrollController(scrollController));
  }

  fetchMessages() async {
    final result = await repository.messages();
    result.fold((l) {
      
   messages.value=l;
      SchedulerBinding.instance.addPostFrameCallback((_) =>
          scrollController.jumpTo(scrollController.position.maxScrollExtent));
    }, (r) => Utils.showToast(r.message!));
    _loading.value = false;
  }

  sendMessage() {
    if (messageController.text.isEmpty) return;
    final message = messageController.text;
    messageController.clear();
    print(appController.token);
    appController.client.emit('send_support_message', {'message': message, 'token': appController.token.value});
  }
}
