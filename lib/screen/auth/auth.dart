import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/screen/auth/auth_controller.dart';
import 'package:alma_chat/widgets/my_elevated_btn.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Service/Router/routes.dart';

class Auth extends GetView<AuthController> {
  const Auth({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/back2.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Directionality(
          textDirection: TextDirection.ltr,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height / 2,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: MediaQuery.of(context).size.height / 6.5),
                    child: Image.asset(
                      "assets/images/logo.png",
                      fit: BoxFit.fill,
                      width: MediaQuery.of(context).size.width / 1.5,
                      height: MediaQuery.of(context).size.height / 5,
                    ),
                  ),
                ),
                MyElevatedButton(
                  height: 51,
                  width: MediaQuery.of(context).size.width - 60,
                  onPressed: () {
                    Get.toNamed("/login");
                  },
                  borderRadius: BorderRadius.circular(
                    15,
                  ),
                  child: Text(
                    'login'.tr,
                    style: btn_text_style,
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                MyElevatedButton(
                  height: 51,
                  width: MediaQuery.of(context).size.width - 60,
                  onPressed: () {
                    Get.toNamed("/register");
                  },
                  borderRadius: BorderRadius.circular(
                    15,
                  ),
                  child: Text(
                    'register'.tr,
                    style: btn_text_style,
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height / 12,
                ),
                Text(
                  "register using".tr,
                  style: text_style_big,
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () async {
                        controller.socialEntry(socialProvider: 'google');
                      },
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(
                            100.0,
                          ),
                          child: Image.asset(
                            "assets/images/google.png",
                            width: 35,
                          ),
                        ),
                      ),
                    ),
                    // const SizedBox(
                    //   width: 20,
                    // ),
                    // InkWell(
                    //   onTap: () async {
                    //     controller.socialEntry(socialProvider: 'facebook');
                    //   },
                    //   child: CircleAvatar(
                    //     backgroundColor: Colors.transparent,
                    //     child: ClipRRect(
                    //       borderRadius: BorderRadius.circular(
                    //         100.0,
                    //       ),
                    //       child: Image.asset(
                    //         "assets/images/facebook.png",
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height / 12,
                ),
               Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Get.toNamed(AppRoute.PRIVACY);
                  },
                  child: Text(
                    "privacy policy".tr,
                    style: text_style_small,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "|",
                    style: text_style_big,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.toNamed(AppRoute.SERVICE);
                  },
                  child: Text(
                    "user consent".tr,
                    style: text_style_small,
                  ),
                ),
              ],
            )
              ],
            ),
          ),
        ),
      ),
    );
  }}