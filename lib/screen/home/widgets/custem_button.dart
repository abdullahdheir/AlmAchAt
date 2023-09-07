import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/home_controller.dart';

class CustomButton extends GetView<HomeController> {
  final String txt;
  final int index;
  void Function()? onTap;

  CustomButton({required this.index, required this.txt, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        width: 82,
        height: 30,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            border: index == controller.tabController.index
                ? null
                : Border.all(width: 2, color: Color(0xffDB449F)),
            color: index == controller.tabController.index
                ? Color(0xffDB449F)
                : Colors.white,
            borderRadius: BorderRadius.circular(15)),
        child: Text(
          txt,
          style:  TextStyle(
              color:index == controller.tabController.index
                ? Colors.white:Colors.black, fontSize: 14, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
