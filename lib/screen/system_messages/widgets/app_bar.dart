import 'package:flutter/material.dart';
import 'package:get/get.dart';

systemMessageAppBar(BuildContext context) {
  return AppBar(
    backgroundColor: Colors.white,
    automaticallyImplyLeading: false,
    leading: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Image.asset(
        'assets/images/main.png',
        width: 30,
        height: 30,
      ),
    ),
    leadingWidth: 50,
    elevation: 0,
    title: Text(
      'system messages'.tr,
      style: const TextStyle(
        fontSize: 16,
      ),
    ),
  );
}
