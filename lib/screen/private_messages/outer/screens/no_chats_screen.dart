import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NoChatsScreen extends StatelessWidget {
  const NoChatsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          'assets/images/sad-emoji.png',
        ),
        SizedBox(
          height: Get.height / 16,
        ),
        Text(
          'inbox is empty'.tr,
          style: text_style_page_content_grey,
        ),
      ],
    );
    // const Expanded(
    //   flex: 2,
    //   child: SizedBox(
    //       //height: MediaQuery.of(context).size.height / 6.5,
    //       ),
    // ),
  }
}
