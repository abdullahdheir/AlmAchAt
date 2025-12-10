import 'package:alma_chat/Service/Router/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../system_messages/screen/system_messages_screen.dart';

outerAppBar(BuildContext context) {
  return AppBar(
    automaticallyImplyLeading: false,
    title: Text('private messages'.tr),
    elevation: 0,
    actions: [
      InkWell(
         onTap: () => Get.toNamed(AppRoute.systemMessages),
        child: SizedBox(
         
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              border: Border.all(width: 2, color: Colors.white),
              color: Colors.purple,
              borderRadius: const BorderRadius.all(
                Radius.circular(
                  100,
                ),
              ),
            ),
          
            child: Row(
              children: [
                ClipRect(
                  child: Image.asset(
                    "assets/images/system.png",
                   
                    fit: BoxFit.fill,
                  ),
                ),
                const SizedBox(
            width: 5,
          ),
          Text("رسائل النظام",style: TextStyle(fontSize: 10 , color: Colors.white),),
              ],
            ),
          ),
        ),
      )
    ],
  );
}
