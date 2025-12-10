import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/widgets/my_elevated_btn.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constants.dart';
import '../controller/trophy_controller.dart';
import '../style.dart';


// ignore: must_be_immutable
class MainButton extends GetView<TrophyController> {
  int idx;

  MainButton({required this.idx, super.key});

  @override
  Widget build(BuildContext context) {
    return MyElevatedButton(
      onPressed: () => controller.updateSelectedTab(idx),
      borderRadius: BorderRadius.circular(9),
      border:
          Border.all(color: const Color.fromRGBO(249, 205, 242, 1), width: 1),
      width: Utils.iphoneSize(123, height: false),
      height: Utils.iphoneSize(36, height: false),
      color: idx == controller.selectedTab.value
          ? selectedButtonColor[controller.selectedTab.value]
          : buttonColor[controller.selectedTab.value],
      child: FittedBox(child: Text(style: mainButtonText, namesButton[idx])),
    );
  }
}
