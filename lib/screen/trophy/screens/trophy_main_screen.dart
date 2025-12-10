import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/trophy/controller/trophy_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/loading_screen.dart';
import '../constants.dart';
import '../widgets/mainButton.dart';
import '../widgets/trophy_app_bar.dart';

class TrophyMainScreen extends GetView<TrophyController> {
  const TrophyMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    controller.selectedTab.value = 0;
    return Obx(
      () => controller.loadingPage.value
          ? Scaffold(
              body: LoadingScreen(
                message: 'loading...'.tr,
                messageColor: Colors.black87,
                backGroundColor: Colors.transparent,
              ),
            )
          : Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  opacity: 0.7,
                  image: AssetImage(bgAssetImage[controller.selectedTab.value]),
                ),
              ),
              child: Scaffold(
                backgroundColor: const Color.fromRGBO(255, 199, 199, 0.39),
                body: Column(
                  children: [
                    const Flexible(flex: 1, child: TrophyAppBar()),
                    Flexible(
                      flex: 9,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: Utils.iphoneSize(
                            20,
                            height: false,
                          ),
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  MainButton(idx: 0),
                                  MainButton(idx: 1),
                                  MainButton(idx: 2),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 9,
                              child: controller.pagesList[controller.selectedTab.value],
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
