import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/home_controller.dart';

// ignore: must_be_immutable
class CustomButton extends GetView<HomeController> {
  final String txt;
  final int index;
  final bool isRoomFiltter;
  final double fontSize;
  void Function()? onTap;

  CustomButton(
      {super.key,
      this.fontSize = 14.0,
      this.isRoomFiltter = true,
      this.index = -1,
      required this.txt,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child:isRoomFiltter? _content(context): Obx(() => _content(context)),
    );
  }
  _content(BuildContext context){
    return Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        width: isRoomFiltter? MediaQuery.of(context).size.width / 3.4: MediaQuery.of(context).size.width /5.5,
        height: 33,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            border: index == controller.tabController.index
                ? null
                : Border.all(width: 2, color: const Color(0xffDB449F)),
            color: !isRoomFiltter
                ? txt == 'agencys'.tr
                    ?controller.roomType.value==1? const Color(0xffDB449F):Colors.white
                    :  controller.roomType.value==2? const Color(0xffDB449F):Colors.white
                : index == controller.tabController.index
                    ? const Color(0xffDB449F)
                    : Colors.white,
            borderRadius: BorderRadius.circular(15)),
        child: Text(
          txt,
          style: TextStyle(
              color: !isRoomFiltter
                ? txt == 'agencys'.tr
                    ? controller.roomType.value==1?  Colors.white:Colors.black
                    : controller.roomType.value==2?  Colors.white:Colors.black
                :  index == controller.tabController.index
                  ? Colors.white
                  : Colors.black,
              fontSize: fontSize,
              fontWeight: FontWeight.w700),
        ),
      );
  }
}
