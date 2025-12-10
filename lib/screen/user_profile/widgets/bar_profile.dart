import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/screen/user_profile/profile/controller/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:alma_chat/widgets/image_preview.dart';
import '../../../Service/Router/routes.dart';
import '../../../Service/util.dart';
import '../../../app_controller.dart';
import '../../../widgets/profile_image_with_gif_fram.dart';
import '../../home/controller/bottom_bar_controller.dart';


class BarProfile extends GetView<ProfileController> {
  final bottomController = Get.find<BottomController>();
 final appcontroller = Get.find<AppController>();

  BarProfile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        width: Get.width,
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      showImageView(controller.user.value.profileImage ?? '');
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: ProfileImageWithGifFrame(
                        width: 35,
                        height: 35,
                        user: controller.user.value,
                        ifEdited: controller.editedProfileImage.value,
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: Utils.mySize(Get.context!, 280, height: false),
                        height: Utils.mySize(Get.context!, 50, height: false),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () {
                                // Get.toNamed(AppRoute.EDIT_PROFILE);
                                Get.back();
                                bottomController.selectedIndex.value = 4;
                              },
                              child: Text(
                                  overflow: TextOverflow.fade,
                                  style: text_style_profile_name.copyWith(
                                      fontSize: 12),
                                  '${Utils.fullName(user: controller.user.value)} '),
                            ),
                            GestureDetector(
                              onTap: () {
                                // Get.toNamed(AppRoute.EDIT_PROFILE);
                                Get.back();
                                bottomController.selectedIndex.value = 4;
                              },
                              child: SizedBox(
                                height: Utils.iphoneSize(30, height: true),
                                width: Utils.iphoneSize(30, height: true),
                                child: const Image(
                                  image: AssetImage(
                                    'assets/homecats/Out.png',
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                              style: text_style_profile_name.copyWith(
                                  fontSize: 12),
                              'iD: ${controller.user.value.uID}'),
                          Utils.copyId(
                              child: Container(
                                height: Utils.iphoneSize(
                                  23,
                                  height: true,
                                ),
                                width: Utils.iphoneSize(
                                  23,
                                  height: true,
                                ),
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image:
                                        AssetImage("assets/homecats/copy2.png"),
                                  ),
                                ),
                              ),
                              text: controller.user.value.uID.toString()),
                        ],
                      ),
                      SizedBox(
                        height: Utils.iphoneSize(10, height: false),
                      ),
                      //UserBadges(user: controller.user.value)
                      Row(children: [
                        Container(
                          width: 59.64,
                          height: 21,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment(0.71, -0.71),
                              end: Alignment(-0.71, 0.71),
                              colors: [Color(0xFFFFE5FB), Color(0xFFFA75E6)],
                            ),
                            borderRadius: BorderRadius.circular(41),
                          ),
                          child: _diamonds(
                              diamonds:
                                  controller.appController.user?.diamonds ?? 0),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Container(
                            width: 71.39,
                            height: 21,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment(0.80, -0.10),
                                end: Alignment(-0.10, 0.80),
                                colors: [
                                  Color(0xFFB7FDB1),
                                  Color(0xFF0D7B18),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(41),
                            ),
                            child: _coins(
                                coins:
                                    controller.appController.user?.coins ?? 0)),
                        FittedBox(
                          child: InkWell(
                            onTap: () {
                              Get.toNamed(AppRoute.Trophy);
                            },
                            child: Column(
                              children: [
                                Image.asset('assets/mic-trophy/img.png',
                                    width: 30, height: 30),
                              ],
                            ),
                          ),
                        ),
                        FittedBox(
                          child: InkWell(
                            onTap: () {
                              Get.toNamed(AppRoute.VipScreen);
                            },
                            child: Column(
                              children: [
                                Image.asset('assets/images/vipp.png',
                                    width: 30, height: 30),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 5,),
                        FittedBox(
                          child: InkWell(
                            onTap: () {
                              Get.toNamed(AppRoute.MainLevel);
                            },
                            child: Column(
                              children: [
                                Container(
                                  alignment: Alignment.center,
                                  padding: EdgeInsets.all(2),
                                  height:30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(50),
                                      gradient: const LinearGradient(
                                          colors: [
                                            Color.fromARGB(255, 238, 94, 142),
                                            Color.fromARGB(255, 215, 173, 187),
                                          ],
                                          begin: Alignment.bottomLeft,
                                          end: Alignment.topRight)),
                                          child: Text("LV ${appcontroller.user!.attractionProgress?.currentLevel}",style: const TextStyle(color: Colors.white,fontSize: 7,fontWeight: FontWeight.bold),),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ])
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 30,
            ),
            Text(
                style: text_style_page_title.copyWith(
                    fontSize: 13, fontWeight: FontWeight.w400),
                controller.user.value.bio ?? ''),
            SizedBox(
              height: 30,
            ),
            SizedBox(
              height: Get.height / 15,
              child: GetBuilder<ProfileController>(builder: (logic) {
                return _friendsBar();
              }),
            ),
          ],
        ),
      ),
    );
  }

  _friendsBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      // crossAxisAlignment: CrossAxisAlignment.,
      children: [
        SizedBox(
          width: Get.width / 20,
        ),
        InkWell(
          onTap: () {
            controller.friendsIndexer.value = 1;
            controller.filterFriends.value = 0;
          },
          child: _textInfo(controller.follows.length, 'Following'.tr),
        ),
        const VerticalDivider(
          thickness: 2,
          color: Colors.white,
        ),
        InkWell(
          onTap: () {
            controller.friendsIndexer.value = 2;
            controller.filterFriends.value = 0;
          },
          child: _textInfo(controller.followers.length, 'Followers'.tr),
        ),
        const VerticalDivider(
          thickness: 2,
          color: Colors.white,
        ),
        InkWell(
          onTap: () {
            controller.friendsIndexer.value = 3;
            controller.filterFriends.value = 0;
          },
          child: _textInfo(controller.visitors.length, 'visitors'.tr),
        ),
        const VerticalDivider(
          thickness: 2,
          color: Colors.white,
        ),
        InkWell(
          onTap: () {
            controller.friendsIndexer.value = 4;
            controller.filterFriends.value = 0;
          },
          child: _textInfo(controller.friends.length, 'friends'.tr),
        ),
        SizedBox(
          width: Get.width / 20,
        ),
      ],
    );
  }

  _textInfo(textNumber, textInfo) {
    return Column(
      children: [
        Text(
            style: text_style_profile_details.copyWith(
                fontSize: 16, fontWeight: FontWeight.w700),
            '$textNumber'),
        const SizedBox(
          height: 2,
        ),
        SizedBox(
          width: Utils.iphoneSize(70, height: false),
          // color: Colors.red,
          child: Center(
            child: FittedBox(
              child: Text(
                style: text_style_profile_details,
                '$textInfo',
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _coins({required coins}) {
    String temp = Utils.moneyFormatter(coins);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Padding(
          padding: EdgeInsets.all(4),
          child: Image(image: AssetImage('assets/wallet/coins-in-banner.gif')),
        ),
        FittedBox(
            child: Text(
          temp,
          style: TextStyle(
              color: Colors.white,
              fontSize: temp.length > 5
                  ? 8
                  : temp.length > 4
                      ? 12
                      : 15),
        )),
      ],
    );
  }

  Widget _diamonds({required diamonds}) {
    // Utils.moneyFormatter(diamonds)
    String temp = Utils.moneyFormatter(diamonds);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Padding(
          padding: const EdgeInsets.all(4),
          child: const Image(
              image: AssetImage('assets/wallet/daiamonds-in-banner.gif')),
        ),
        FittedBox(
            child: Text(
                maxLines: 1,
                style: TextStyle(
                    fontSize: temp.length > 5
                        ? 8
                        : temp.length > 4
                            ? 12
                            : 15,
                    color: Colors.white),
                temp)),
      ],
    );
  }
}
