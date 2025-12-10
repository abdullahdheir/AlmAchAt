import 'package:flutter/material.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:get/get.dart';

showInAppNotification({String? message, Function()? action}) {
  showSimpleNotification(
      Text(
        message ?? '',
        style: const TextStyle(
          fontSize: 17,
        ),
      ),
      position: NotificationPosition.top,
      slideDismissDirection: DismissDirection.horizontal,
      duration: const Duration(seconds: 3),
      foreground: Colors.white,
      trailing: action != null
          ? InkWell(
              onTap: action,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(35),
                    gradient: const LinearGradient(
                      colors: [Colors.pink, Colors.purple],
                    )),
                child: Text(
                  'go'.tr,
                  style: const TextStyle(color: Colors.white, fontSize: 17),
                ),
              ),
            )
          : null,
      contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      background: Colors.black54);
}

showMessageNotification({String? message, Function()? action}) {
  showSimpleNotification(
      Text(
        message ?? '',
        style: const TextStyle(
          fontSize: 17,
        ),
      ),
      position: NotificationPosition.top,
      foreground: Colors.white,
      duration: const Duration(seconds: 3),
      slideDismissDirection: DismissDirection.horizontal,
      trailing: action != null
          ? InkWell(
              onTap: action,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(35),
                    gradient: const LinearGradient(
                      colors: [Colors.pink, Colors.purple],
                    )),
                child: Text(
                  'reply'.tr,
                  style: const TextStyle(color: Colors.white, fontSize: 17),
                ),
              ),
            )
          : null,
      contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      background: Colors.black54);
}

showNotificationWithTitleAndMessage(
    {required String title, required String message, Function()? action}) {
  showSimpleNotification(
      Text(
        title,
        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        message,
        style: const TextStyle(fontSize: 15),
      ),
      position: NotificationPosition.top,
      foreground: Colors.black,
      trailing: action != null
          ? InkWell(
              onTap: action,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(35),
                    gradient: const LinearGradient(
                      colors: [Colors.pink, Colors.purple],
                    )),
                child: Text(
                  'go'.tr,
                  style: const TextStyle(color: Colors.white, fontSize: 17),
                ),
              ),
            )
          : null,
      contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      background: Colors.white);
}

showNotificationWithMessage({required String message, Function()? action}) {
  showSimpleNotification(
      Text(
        message,
        style: const TextStyle(
          fontSize: 17,
        ),
      ),
      position: NotificationPosition.top,
      foreground: Colors.black,
      trailing: action != null
          ? InkWell(
              onTap: action,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(35),
                    gradient: const LinearGradient(
                      colors: [Colors.pink, Colors.purple],
                    )),
                child: Text(
                  'go'.tr,
                  style: const TextStyle(color: Colors.white, fontSize: 17),
                ),
              ),
            )
          : null,
      contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      background: Colors.white);
}
