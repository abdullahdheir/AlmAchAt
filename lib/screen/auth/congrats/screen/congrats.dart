import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/screen/auth/congrats/controller/congrats_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Congrats extends GetView<CongratsController> {
  const Congrats({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    controller.init;
    return Scaffold(
      body: Directionality(
        textDirection: Get.locale == const Locale('ar')
            ? TextDirection.rtl
            : TextDirection.ltr,
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
            ),
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  'assets/images/pin_bg.png',
                ),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Expanded(
                  flex: 1,
                  child: SizedBox(),
                ),
                Image.asset("assets/images/a.png"),
                Image.asset(
                  "assets/images/cong.png",
                ),
                const Expanded(
                  flex: 1,
                  child: SizedBox(
                      //height: 10,
                      ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height / 3.5,
                  child: Image.asset(
                    "assets/images/congrats.png",
                    width: double.infinity,
                    fit: BoxFit.fitWidth,
                  ),
                ),
                const SizedBox(
                  height: 22,
                ),
                Text(
                  "congrats".tr,
                  style: btn_text_style,
                ),
                const Expanded(
                  flex: 2,
                  child: SizedBox(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
