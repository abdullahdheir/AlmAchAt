import 'dart:convert';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';

import 'Model/outer_private_chat.dart';
import 'Service/Router/routes.dart';

class InitNotification {
  static AndroidNotificationChannel channel = const AndroidNotificationChannel(
    'chat',
    'alma_chat',
    description: '',
    importance: Importance.high,
  );

  static bool isFlutterLocalNotificationsInitialized = false;
  static FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  static InitializationSettings initializationSettings = const InitializationSettings(android: AndroidInitializationSettings('@mipmap/launcher_icon'));
  static init() async {
    flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()!.requestPermission();
    flutterLocalNotificationsPlugin.initialize(initializationSettings, onDidReceiveNotificationResponse: (detalis) {
      OuterPrivateChat outerPrivateChat = OuterPrivateChat.fromJson(jsonDecode(detalis.payload!));
      Get.toNamed(AppRoute.INNER_CHAT, arguments: outerPrivateChat);
    });

    setupFlutterNotifications();
  }

  static Future<void> setupFlutterNotifications() async {
    await flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.createNotificationChannel(channel);
    isFlutterLocalNotificationsInitialized = true;
  }

  static void showFlutterNotification(int id, int messageId, String title, String message, Map<String, dynamic> data, [bool important = true]) {
    flutterLocalNotificationsPlugin.show(
        id,
        title,
        message,
        NotificationDetails(
          android: AndroidNotificationDetails(channel.id, channel.name,
              channelDescription: channel.description,
              icon: '@mipmap/launcher_icon',
              playSound: true,
              importance: important ? Importance.defaultImportance : Importance.low,
              priority: important ? Priority.defaultPriority : Priority.low,
              onlyAlertOnce: !important,
              setAsGroupSummary: true,
              groupKey: id.toString(),
              ongoing: true),
        ),
        payload: jsonEncode(data));
  }
}
