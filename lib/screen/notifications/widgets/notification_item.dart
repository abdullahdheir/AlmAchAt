import 'dart:math' as math;

import 'package:alma_chat/screen/notifications/controller/notifications_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../Model/user.dart';
import '../../../Service/util.dart';
import '../../../widgets/profile_online_flag.dart';

class NotificationItem extends GetView<NotificationsController> {
  final String mainNotification;
  final String date;
  final String time;
  final String image;

  const NotificationItem(
      this.mainNotification, this.date, this.time, this.image,
      {Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 6,
      ),
      child: Container(
        padding: const EdgeInsets.only(
          top: 15,
          bottom: 15,
          right: 10,
        ),
        decoration: BoxDecoration(
          color: const Color(
            0XFFF2F1F1,
          ),
          borderRadius: BorderRadius.circular(
            23,
          ),
        ),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: Utils.iphoneSize(70, height: false),
                width: Utils.iphoneSize(70, height: false),
                child: ProfileOnlineFlag(
                  user: User(countryId: 1),
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        // Text(
                        //   mainNotification,
                        //   style: const TextStyle(
                        //     fontSize: 13,
                        //     height: 1.6,
                        //     wordSpacing: 1.4,
                        //     fontWeight: FontWeight.bold,
                        //   ),
                        //   textAlign: TextAlign.start,
                        // ),
                        Text(
                          mainNotification,
                          style: const TextStyle(
                            fontSize: 12,
                            height: 1.4,
                            wordSpacing: 1.2,
                            fontWeight: FontWeight.normal,
                          ),
                          textAlign: TextAlign.start,
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image.asset(
                          'assets/images/Clock.png',
                          color: Colors.black,
                        ),
                        const SizedBox(
                          width: 2,
                        ),
                        Text(
                          date,
                          style: const TextStyle(
                            fontSize: 12,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(
                          width: 15,
                        ),
                        Text(
                          time,
                          style: const TextStyle(fontSize: 12),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Transform.rotate(
                angle: math.pi / 2,
                child: PopupMenuButton(itemBuilder: (context) {
                  return [];
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
