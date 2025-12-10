import 'package:alma_chat/screen/system_messages/controller/system_messages_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_chat_bubble/chat_bubble.dart';
import 'system_messege_button.dart';

class SystemMessagesItem extends GetView<SystemMessagesController> {
  final String description;
  //final String image;
  const SystemMessagesItem(
      {required this.description,
      //required this.image,
      Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Image.asset(
            'assets/images/main.png',
            width: 50,
          ),
          const SizedBox(
            width: 5,
          ),
          Expanded(
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black,
                      ),
                    ),
                    // const Spacer(),
                    // const SystemMessageButton()
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
