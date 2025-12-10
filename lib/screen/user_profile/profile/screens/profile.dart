import 'package:alma_chat/screen/user_profile/profile/controller/profile_controller.dart';
import 'package:alma_chat/widgets/loading_screen.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../../widgets/drag_down.dart';
import '../../widgets/bar_profile.dart';

class Profile extends GetView<ProfileController> {
  const Profile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return controller.isLoading.value
          ? LoadingScreen(
              message: 'loading...'.tr,
              messageColor: Colors.black87,
              backGroundColor: Colors.transparent,
            )
          : WillPopScope(
              onWillPop: () async {
                if (controller.friendsIndexer.value > 0) {
                  controller.friendsIndexer.value = 0;
                  // controller.friendsIndexer;
                  // // Profile().pagesFriendsList.obs;
                  // Profile().pagesFriendsList.reactive;
                  return false;
                } else {
                  return true;
                }
              },
              child: SizedBox(
                height: MediaQuery.of(context).size.height - 70,
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(30),
                          bottomRight: Radius.circular(30)),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black,
                          // borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30),bottomRight: Radius.circular(30)),
                          // border: Border(bottom: BorderSide(width: 7,color: Colors.red)),
                          image: DecorationImage(
                            fit: BoxFit.fill,
                            opacity: 0.3,
                            image: MyImage(
                              path: controller.user.value.coverImage,
                              defaultPath: 'assets/images/13_1200x630_bg.jpg',
                            ).myImageProvider(),
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black38,
                              blurRadius: 1,
                              offset: Offset(4, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            BarProfile(),
                            dragButton(2),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                          color: Colors.transparent,
                          // height: Get.height / 2.1,
                          width: Get.width,
                          child: Obx(() {
                            return SmartRefresher(
                              controller: controller.refreshController.value,
                              enablePullUp: false,
                              enablePullDown: true,
                              onRefresh: () async {
                                //controller.isLoading.value = true;
                                await controller.refreshProfile();
                              },
                              child: SingleChildScrollView(
                                child: controller.pagesFriendsList[
                                    controller.friendsIndexer.value],
                              ),
                            );
                          })),
                    ),
                  ],
                ),
              ),
            );
    });
  }
}
