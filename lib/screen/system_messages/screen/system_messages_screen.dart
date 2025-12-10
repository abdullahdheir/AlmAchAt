import 'package:alma_chat/screen/system_messages/controller/system_messages_controller.dart';
import 'package:alma_chat/screen/system_messages/widgets/app_bar.dart';
import 'package:alma_chat/screen/system_messages/widgets/system_message_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SystemMessagesScreen extends GetView<SystemMessagesController> {
  const SystemMessagesScreen({Key? key}) : super(key: key);
   
  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      appBar: systemMessageAppBar(context),
      body: Directionality(
        textDirection: Get.locale == const Locale('ar')
            ? TextDirection.rtl
            : TextDirection.ltr,
        child: SizedBox(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height - 70,
          child: Obx(
            () => controller.loading.value
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    controller: controller.scrollController,
                    scrollDirection: Axis.vertical,
                    shrinkWrap: true,
                    itemCount: controller.allNotifications.length,
                    itemBuilder: (context, index) {
                      return SystemMessagesItem(
                          description:
                              controller.allNotifications[index]!.message!);
                    },
                  ),
          ),
        ),
      ),
    );
  }
}
