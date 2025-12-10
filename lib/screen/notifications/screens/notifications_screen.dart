import 'package:alma_chat/screen/notifications/controller/notifications_controller.dart';
import 'package:alma_chat/screen/notifications/screens/no_notifications_screen.dart';
import 'package:alma_chat/screen/notifications/widgets/notification_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Service/Config/widgets.dart';
import '../widgets/app_bar.dart';

class NotificationsScreen extends GetView<NotificationsController> {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.loading.value
          ? Scaffold(
              body: SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Column(
                  children: const [
                    NotificationsAppBar(),
                    Padding(
                      padding: EdgeInsets.all(25.0),
                      child: CircularProgressIndicator(),
                    ),
                  ],
                ),
              ),
            )
          : controller.showedNotifications.isNotEmpty
              ? Scaffold(
                  body: SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: Column(
                      children: [
                        const NotificationsAppBar(),
                        Expanded(
                          child: SingleChildScrollView(
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: 12,
                                right: 12,
                                top: 15,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  controller.newShowedNotifications.isNotEmpty
                                      ? Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                right: 15.0,
                                                bottom: 6,
                                              ),
                                              child: Text(
                                                'new'.tr,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                ),
                                              ),
                                            ),
                                            ListView.builder(
                                              padding: EdgeInsets.zero,
                                              physics: const NeverScrollableScrollPhysics(),
                                              shrinkWrap: true,
                                              itemCount: controller.newShowedNotifications.length,
                                              scrollDirection: Axis.vertical,
                                              itemBuilder: (context, index) {
                                                var item = controller.newShowedNotifications[index];
                                                return NotificationItem(
                                                  item?.message ?? "",
                                                  controller.formatDate(item?.createdAt ?? DateTime.now().toString()),
                                                  controller.timeFormat(item?.createdAt ?? DateTime.now().toString()),
                                                  item?.image ?? "",
                                                );
                                              },
                                            ),
                                          ],
                                        )
                                      : controller.newShowedNotifications.isEmpty && controller.onlyNewNotifications.value
                                          ? Column(
                                              children: [
                                                SizedBox(
                                                  height: MediaQuery.of(context).size.height / 6.5,
                                                ),
                                                Image.asset(
                                                  'assets/images/اشعارات-الداخلية.png',
                                                ),
                                                Text(
                                                  'no new notifications'.tr,
                                                  style: text_style_page_content_grey,
                                                ),
                                              ],
                                            )
                                          : const SizedBox(),
                                  controller.oldShowedNotifications.isNotEmpty && !controller.onlyNewNotifications.value
                                      ? Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                right: 15.0,
                                                bottom: 6,
                                                top: 15,
                                              ),
                                              child: Text(
                                                'old'.tr,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                ),
                                              ),
                                            ),
                                            ListView.builder(
                                              padding: EdgeInsets.zero,
                                              physics: const NeverScrollableScrollPhysics(),
                                              shrinkWrap: true,
                                              itemCount: controller.oldShowedNotifications.length,
                                              scrollDirection: Axis.vertical,
                                              itemBuilder: (context, index) {
                                                var item = controller.oldShowedNotifications[index];
                                                return NotificationItem(
                                                  item?.message ?? "",
                                                  controller.formatDate(item?.createdAt ?? DateTime.now().toString()),
                                                  controller.timeFormat(item?.createdAt ?? DateTime.now().toString()),
                                                  item?.image ?? "",
                                                );
                                              },
                                            ),
                                          ],
                                        )
                                      : const SizedBox(),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : const NoNotificationsScreen(),
    );
  }
}
