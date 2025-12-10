import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/user_profile/profile/controller/profile_controller.dart';
import 'package:alma_chat/screen/user_profile/styles.dart';
import 'package:alma_chat/widgets/my_elevated_btn.dart';
import 'package:alma_chat/widgets/profile_image_with_gif_fram.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:alma_chat/screen/room/widgets/user_badges.dart';
import '../../../../Model/user.dart';

class FriendsDetails extends GetView<ProfileController> {
  final String name;
  final LinearGradient gradient;
  final bool ifVisitors;

  // final int index;
  final List<User?> listUser;

  const FriendsDetails(
      {Key? key,
      required this.listUser,
      required this.name,
      required this.gradient,
      required this.ifVisitors})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        padding: const EdgeInsets.only(top: 20, right: 10, left: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              height: Get.height / 14.1,
              width: Get.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: gradient,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(style: btn_text_style, name),
                  SizedBox(
                    width: Get.width / 4.6,
                  ),
                  Row(
                    children: [
                      Text(style: btn_text_style, '${listUser.length}'),
                      const VerticalDivider(
                          thickness: 1.2,
                          indent: 15,
                          endIndent: 15,
                          color: Colors.white),
                      SizedBox(
                        height: Get.height / 28.2,
                        width: Get.width / 13.8,
                        child:
                            Image.asset('assets/homecats/friend-list-icon.png'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: Get.height / 84.6,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _filterButtons(0, controller, 'all'.tr),
                _filterButtons(1, controller, 'new'.tr),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
              child: Divider(
                thickness: 1,
                color: whiteDivider,
              ),
            ),
            _listFriends(),
          ],
        ),
      ),
    );
  }

  _listFriends() {
    List<User?> list;
    if (controller.filterFriends.value == 1) {
      list = controller.newestUserList;
    } else {
      list = listUser;
    }
    print(list);
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      itemCount: list.length,
      itemBuilder: (BuildContext context, index) {
     
        return _friendInListDetails(list, index);
      },
    );
  }

  _friendInListDetails(List<User?> userList, int idx) {
    print(userList[idx]);
    return userList[idx]!=null? Container(
      margin: const EdgeInsets.symmetric(vertical: 7),
      height: Get.height / 10,
      width: Get.width,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(11),
          color: whiteContainerProfile,
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              offset: Offset(-2, -2),
              blurRadius: 3,
            ),
          ]),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Row(
          children: [
            Expanded(
              flex: 4,
              child: InkWell(
                onTap: () async {
                  if (userList[idx]?.id == null) {
                    return;
                  }
                  Get.toNamed(AppRoute.VisitUser,
                      arguments: (userList[idx]?.id)!);
                },
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.only(left: 10, right: 10),
                      // child: Utils.containerToTest(
                      //     Get.width / 6, Get.height / 12, Colors.black),
                      child: Transform.scale(
                        scale: 0.8,
                        child: ProfileImageWithGifFrame(
                          ifEdited: false,
                          user: userList[idx],
                        ),
                      ),
                      // child: const ProfileImageWithGifFrame(),
                    ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Text(
                              style: text_style_medium_black.copyWith(
                                  fontWeight: FontWeight.w500),
                              Utils.fullName(user: userList[idx]),
                            ),
                          ),
                          UserBadges(user: userList[idx]),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: Utils.iphoneSize(
                    5,
                    height: true,
                  ),
                  vertical: Utils.iphoneSize(
                    5,
                    height: false,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Text(
                                style: text_style_vsmall_black.copyWith(
                                    fontSize: 11),
                                'iD: ${userList[idx]?.uID}'),
                          ),
                          Utils.copyId(
                              child: const Image(
                                color: Colors.black,
                                image: AssetImage(
                                    'assets/homecats/copy-black.png'),
                              ),
                              text: '${userList[idx]?.uID}'),
                        ],
                      ),
                    ),
                    _followButton(userList[idx]?.id),
                    SizedBox(
                      height: Utils.iphoneSize(10, height: true),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ):SizedBox();
  }

  _followButton(int? id) {
    return GestureDetector(
      onTap: () {
        if (controller.chkIfFollowedUser(id)) {
          controller.unFollowUser(id!);
        } else {
          controller.followUser(id!);
        }
      },
      child: Container(
        height: Get.height / 28,
        width: Get.width / 4.6,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7),
          gradient: gradient,
        ),
        child: Center(
          child: Obx(
            () => Text(
                style: text_style_vsmall_black.copyWith(color: Colors.white),
                controller.chkIfFollowedUser(id) ? 'unfollow'.tr : 'follow'.tr),
          ),
        ),
      ),
    );
  }

  _filterButtons(int selected, ProfileController controller, text) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: MyElevatedButton(
            onPressed: () {
              controller.filterFriends.value = selected;
              if (selected == 1) {
                controller.getNewestUsers(
                    controller.allLists[controller.friendsIndexer.value - 1],
                    size: 10);
              }
            },
            borderRadius: BorderRadius.circular(10),
            color: controller.filterFriends.value != selected
                ? whiteDivider
                : null,
            gradient: gradient,
            child: Text('$text')),
      ),
    );
  }
}
