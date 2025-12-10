import 'package:alma_chat/Service/util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../style.dart';

class GuestWorking extends StatelessWidget {
  final bool working;

  const GuestWorking({required this.working, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      margin:
          EdgeInsets.only(right: Utils.mySize(Get.context!, 50, height: false)),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color.fromRGBO(241, 247, 255, 1),
      ),
      child: Container(
        height: Utils.iphoneSize(49, height: false),
        width: Utils.iphoneSize(49, height: false),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: working
                ? const Color.fromRGBO(1, 165, 76, 1)
                : const Color.fromRGBO(218, 32, 32, 1),
            width: 5,
          ),
          gradient: working ? borderWorkTrue : borderWorkFalse,
        ),
        child: Center(
          child: FittedBox(
            child: Text(
                style: guestRemoveButton.copyWith(fontSize: 11),
                working ? 'working'.tr : 'not working'.tr),
          ),
        ),
      ),
    );
  }
}
