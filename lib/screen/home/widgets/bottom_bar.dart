import 'package:alma_chat/screen/user_profile/profile/controller/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Service/util.dart';
import '../controller/bottom_bar_controller.dart';

class BottomBar extends GetView<BottomController> {
  final ProfileController profileController = Get.find<ProfileController>();

  BottomBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        alignment: Alignment.bottomCenter,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(
            18,
          ),
          gradient: const LinearGradient(
            colors: [
              Color(
                0XFFFFFFFF,
              ),
              Color(
                0XFFC500A6,
              ),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        height: Get.height / 9,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: Get.height / 9,
              color: Colors.transparent,
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: Get.height / 14.5,
                decoration: const BoxDecoration(
                  color: Colors.transparent,
                  image: DecorationImage(
                    fit: BoxFit.fill,
                    image: AssetImage(
                      "assets/images/bottom_bar_back.png",
                    ),
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(
                      20,
                    ),
                    topRight: Radius.circular(
                      20,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: -20,
              right: 0,
              left: 0,
              child: _getBottomBar(
                context,
              ),
            ),
          ],
        ),
      ),
    );
  }

  _getBottomBar(context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        InkWell(
          onTap: () => controller.selectedIndex.value = 0,
          child: SizedBox(
            height: MediaQuery.of(context).size.height / 11,
            width: MediaQuery.of(context).size.width / 7,
            child: Column(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(
                      Radius.circular(
                        100,
                      ),
                    ),
                  ),
                  height: MediaQuery.of(context).size.height / 18.5,
                  width: MediaQuery.of(context).size.height / 18.5,
                  child: ClipRect(
                    child: Image.asset(
                      "assets/images/games.png",
                      width: MediaQuery.of(context).size.height / 18.5,
                      height: MediaQuery.of(context).size.height / 18.5,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                SizedBox(
                  height: Utils.iphoneSize(10, height: true),
                ),
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      "games".tr,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        InkWell(
          onTap: () => controller.selectedIndex.value = 1,
          child: SizedBox(
            height: MediaQuery.of(context).size.height / 10,
            width: MediaQuery.of(context).size.width / 7,
            child: Column(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(
                      Radius.circular(
                        100,
                      ),
                    ),
                  ),
                  height: MediaQuery.of(context).size.height / 18.5,
                  width: MediaQuery.of(context).size.height / 18.5,
                  child: ClipRect(
                    child: Image.asset(
                      "assets/images/system_msgs.png",
                      width: MediaQuery.of(context).size.height / 18.5,
                      height: MediaQuery.of(context).size.height / 18.5,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                SizedBox(
                  height: Utils.iphoneSize(10, height: true),
                ),
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      "system messages".tr,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).size.height / 27,
          ),
          child: InkWell(
            onTap: () => controller.selectedIndex.value = 2,
            child: SizedBox(
              height: MediaQuery.of(context).size.height / 10,
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(
                        Radius.circular(
                          100,
                        ),
                      ),
                      border: Border.all(
                        color: Colors.white,
                        width: 7,
                      ),
                    ),
                    height: MediaQuery.of(context).size.height / 10,
                    width: MediaQuery.of(context).size.height / 10,
                    child: CircleAvatar(
                      child: ClipRect(
                          child: Image.asset(
                        "assets/images/main.png",
                        height: MediaQuery.of(context).size.height / 10,
                        width: MediaQuery.of(context).size.height / 10,
                        fit: BoxFit.fill,
                      )),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        InkWell(
          onTap: () => controller.selectedIndex.value = 3,
          child: SizedBox(
            height: MediaQuery.of(context).size.height / 10,
            width: MediaQuery.of(context).size.width / 7,
            child: Column(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(
                      Radius.circular(
                        100,
                      ),
                    ),
                  ),
                  height: MediaQuery.of(context).size.height / 18.5,
                  width: MediaQuery.of(context).size.height / 18.5,
                  child: ClipRect(
                    child: Image.asset(
                      "assets/images/messages.png",
                      width: MediaQuery.of(context).size.height / 18.5,
                      height: MediaQuery.of(context).size.height / 18.5,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                SizedBox(
                  height: Utils.iphoneSize(10, height: true),
                ),
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      "messages".tr,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        InkWell(
          onTap: () {
            controller.selectedIndex.value = 4;
            profileController.refreshProfile();

            ///indexer for friend list
            profileController.friendsIndexer.value = 0;
          },
          child: SizedBox(
            height: MediaQuery.of(context).size.height / 10,
            width: MediaQuery.of(context).size.width / 7,
            child: Column(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(
                      Radius.circular(
                        100,
                      ),
                    ),
                  ),
                  height: MediaQuery.of(context).size.height / 18.5,
                  width: MediaQuery.of(context).size.height / 18.5,
                  child: ClipRect(
                    child: Image.asset(
                      "assets/images/profile.png",
                      width: MediaQuery.of(context).size.height / 18.5,
                      height: MediaQuery.of(context).size.height / 18.5,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                SizedBox(
                  height: Utils.iphoneSize(10, height: true),
                ),
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      "profile".tr,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
