import 'package:flutter/material.dart';
import 'package:get/get.dart';

systemMessageAppBar(BuildContext context) {
  return AppBar(
    backgroundColor: Colors.white,
    automaticallyImplyLeading: false,
    leading:BackButton(),
    leadingWidth: 50,
    elevation: 0,
    title: Row(
      children: [
         Padding(
      padding: const EdgeInsets.all(8.0),
      child: Image.asset(
        'assets/images/main.png',
        width: 30,
        height: 30,
      ),
    ),
    SizedBox(width: 10,),
        Text(
          
          'system messages'.tr,
          style: const TextStyle(
            fontSize: 16,
          ),
        ),
      ],
    ),
  );
}
