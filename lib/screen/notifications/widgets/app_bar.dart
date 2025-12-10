import 'dart:math';

import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/screen/notifications/controller/notifications_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationsAppBar extends GetView<NotificationsController> {
  const NotificationsAppBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height / 8.4,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(
              217,
              217,
              217,
              1,
            ),
            offset: Offset(
              0,
              1,
            ),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            height: 30,
          ),
          Directionality(
            textDirection: TextDirection.rtl,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: const Icon(
                        Icons.arrow_back_ios_rounded,
                        color: Color(0XFF7C7C7C),
                      ),
                    ),
                    Image.asset(
                      'assets/images/اشعارات0.png',
                      width: 40,
                      height: 40,
                    ),
                    Text(
                      'notifications'.tr,
                      style: text_style_medium_black,
                    ),
                  ],
                ),
                Transform.rotate(
                  angle: pi / 2,
                  child: PopupMenuButton(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        11,
                      ),
                      side: const BorderSide(
                        width: 0.5,
                        color: Colors.black54,
                      ),
                    ),
                    padding: const EdgeInsets.all(
                      0,
                    ),
                    elevation: 0.5,
                    offset: const Offset(
                      40,
                      40,
                    ),
                    color: Colors.white,
                    itemBuilder: (context) {
                      return [
                        PopupMenuItem(
                          onTap: null,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'only new notifications'.tr,
                                style: const TextStyle(
                                  fontSize: 10,
                                ),
                              ),
                              Obx(
                                () => Switch(
                                  value: controller.onlyNewNotifications.value,
                                  onChanged: (value) {
                                    controller.showOnlyNewNotifications(value);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          onTap: null,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'only unread notifications'.tr,
                                style: const TextStyle(
                                  fontSize: 10,
                                ),
                              ),
                              Obx(
                                () => Switch(
                                  value:
                                      controller.onlyUnreadNotifications.value,
                                  onChanged: (value) {
                                    controller
                                        .showOnlyUnreadNotifications(value);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          onTap: null,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'mark all as read'.tr,
                                style: const TextStyle(
                                  fontSize: 10,
                                ),
                              ),
                              Obx(
                                () => Switch(
                                  value: controller.markAllAsRead.value,
                                  onChanged: (value) {
                                   controller.markAllNotificationsAsRead();
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ];
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
