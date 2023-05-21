import 'package:alma_chat/Service/Router/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Service/util.dart';

class HostManagementBanner extends StatelessWidget {
  const HostManagementBanner({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        width: Get.width,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: ElevatedButton(
          onPressed: () {
            Get.toNamed(
              AppRoute.HostList,
            );
          },
          style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
          child: Text('click to show host\'s list'.tr,
              style: const TextStyle(color: Colors.white)),
        ));
  }
}
