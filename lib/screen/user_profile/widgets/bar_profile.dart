import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/screen/room/widgets/user_badges.dart';
import 'package:alma_chat/screen/user_profile/profile/controller/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:alma_chat/widgets/image_preview.dart';
import '../../../Service/util.dart';
import '../../../widgets/profile_image_with_gif_fram.dart';
import '../../home/controller/bottom_bar_controller.dart';

class BarProfile extends GetView<ProfileController> {
  final bottomController = Get.find<BottomController>();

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
                            Flexible(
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
                                bottomController.selectedIndex.value = 5;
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
                      UserBadges(user: controller.user.value)
                    ],
                  ),
                ],
              ),
            ),
            Text(
                style: text_style_page_title.copyWith(
                    fontSize: 13, fontWeight: FontWeight.w400),
                controller.user.value.bio ?? ''),
            SizedBox(
              height: Get.height / 17,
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
}
