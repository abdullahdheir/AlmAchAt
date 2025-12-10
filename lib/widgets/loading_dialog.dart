import 'package:alma_chat/Service/Config/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

showLoadingDialog({String? message}) {
  Get.dialog(
    Dialog(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: message == null || message.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : Row(children: [
                      CircularProgressIndicator(
                        color: pink,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Text(message)
                    ])),
        ],
      ),
    ),
    barrierDismissible: false,
  );
}
