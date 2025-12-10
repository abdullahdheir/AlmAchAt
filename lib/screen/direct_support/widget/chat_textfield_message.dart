import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/direct_support_controller.dart';

class ChatTextFieldMessage extends GetView<DirectSupportController> {
  const ChatTextFieldMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: Get.locale == const Locale('ar')
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          width: MediaQuery.of(context).size.width,
          child: Row(
            children: [
              const SizedBox(
                width: 5,
              ),
              _textInput(),
              const SizedBox(
                width: 5,
              ),
              _sendButton(context),
            ],
          )),
    );
  }

  _sendButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        controller.sendMessage();
      },
      child: const Icon(
        Icons.send,
        color: Colors.white,
        size: 30,
      ),
    );
  }

  _textInput() {
    return Flexible(
      child: TextField(
        minLines: 1,
        maxLines: 50,
        controller: controller.messageController,
        onTap: () {
          Future.delayed(const Duration(milliseconds: 300), () {
            controller.maxScrollController();
          });
        },
        textDirection: TextDirection.rtl,
        style: const TextStyle(
          color: Colors.grey,
        ),
        decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            hintText: 'type now'.tr,
            hintStyle: const TextStyle(color: Colors.grey),
            filled: true,
            fillColor: Colors.black45,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: const BorderSide(color: Colors.transparent, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: const BorderSide(color: Colors.transparent, width: 1),
            )),
      ),
    );
  }
}
