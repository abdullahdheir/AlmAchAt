import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/private_messages/outer/controller/chats_controller.dart';
import 'package:alma_chat/screen/room/widgets/user_badges.dart';
import 'package:alma_chat/screen/user_profile/profile/controller/visit_profile_controller.dart';
import 'package:alma_chat/widgets/image_preview.dart';
import 'package:alma_chat/widgets/loading_screen.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:alma_chat/widgets/profile_image_with_gif_fram.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../Model/user.dart';
import '../../../../Service/Config/widgets.dart';
import '../../../../widgets/card_in_profile_details.dart';

class VisitUser extends GetView<VisitProfileController> {
  const VisitUser({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isLoading.value
          ? Scaffold(
              body: LoadingScreen(
                message: 'loading...'.tr,
                messageColor: Colors.black87,
                backGroundColor: Colors.transparent,
              ),
            )
          : Scaffold(
              backgroundColor: Colors.white,
              appBar: PreferredSize(
                preferredSize: const Size.fromHeight(200),
                child: Container(
                  padding: EdgeInsets.only(
                    top: Utils.iphoneSize(40, height: true),
                  ),
                  height: Utils.iphoneSize(100, height: true),
                  color: Colors.white10,
                  child: Center(
                    child: Text(
                      'profile'.tr,
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              body: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: _getProfileBar(controller.reqUser.value),
                  ),
                  SizedBox(
                    height: Utils.iphoneSize(40, height: true),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                        child: Column(
                      children: [
                        _friendsBar(),
                        SizedBox(
                          height: Utils.iphoneSize(20, height: true),
                        ),
                        Container(
                          height: Get.height / 1.5,
                          width: Get.width,
                          decoration: const BoxDecoration(
                            // color: Colors.red,
                            borderRadius: BorderRadius.vertical(
                                bottom: Radius.circular(30)),
                          ),
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                CardInProfileDetails(
                                  userItems:
                                      controller.fullReqUser.value.friends,
                                  textColor: const Color(0xffBC853E),
                                  key: const ValueKey('1'),
                                  name: 'friends'.tr,
                                  image: 'assets/homecats/special-guest.svg',
                                  linearGradient: specialGuestBar,
                                  colorForShadow:
                                      const Color.fromRGBO(230, 185, 128, 0.22),
                                  // moreCounted: 5,
                                ),
                                CardInProfileDetails(
                                  roomsItems:
                                      controller.fullReqUser.value.rooms,
                                  textColor: const Color(0xff5D40A0),
                                  key: const ValueKey('2'),
                                  name: 'rooms joined to'.tr,
                                  image: 'assets/homecats/room-iv-joined.svg',
                                  linearGradient: roomIJoinedBar,
                                  colorForShadow:
                                      const Color.fromRGBO(161, 140, 209, 0.22),
                                  // moreCounted: 25,
                                ),
                                CardInProfileDetails(
                                  giftsItems: controller.frequentGifts,
                                  textColor: Colors.white,
                                  key: const ValueKey('3'),
                                  name: 'most received gifts'.tr,
                                  image: 'assets/homecats/gift-recived.svg',
                                  linearGradient: giftReceivedBar,
                                  colorForShadow:
                                      const Color.fromRGBO(255, 154, 158, 0.22),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )),
                  ),
                ],
              ),
            ),
    );
  }

  _getProfileBar(User? user) {
    // log('length settings:${user?.settings?[0].key}');
    return Container(
      width: Utils.iphoneSize(
        401,
        height: false,
      ),
      height: Utils.iphoneSize(
        155,
        height: true,
      ),
      decoration: BoxDecoration(
        image: DecorationImage(
            fit: BoxFit.cover,
            image: MyImage(
              path: user!.coverImage,
              defaultPath: 'assets/images/home_card_back.png',
            ).myImageProvider()),
        borderRadius: BorderRadius.circular(
          18,
        ),
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Flexible(
              flex: 1,
              fit: FlexFit.tight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      showImageView(user.profileImage ?? '');
                    },
                    child: ProfileImageWithGifFrame(
                      
                      user: user,
                      ifEdited: false,
                    ),
                  ),
                  SizedBox(
                    height: Utils.iphoneSize(7, height: true),
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: Utils.iphoneSize(6, height: false),
                      ),
                      Flexible(
                        child: FittedBox(
                          child: Text(
                            'iD :${user.uID}',
                            style: const TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                          child: Container(
                            height: 20,
                            width: 20,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                // scale: 0.8,
                                image: AssetImage(
                                  "assets/homecats/copy.png",
                                ),
                              ),
                            ),
                          ),
                          onTap: () {
                            Clipboard.setData(
                                ClipboardData(text: user.uID.toString()));
                            Utils.openSnackBar(
                                title: 'copied'.tr,
                                message: user.uID.toString());
                          }),
                    ],
                  ),
                ],
              ),
            ),
            const VerticalDivider(
              color: Colors.white,
              width: 10,
              indent: 20,
              endIndent: 20,
              thickness: 1.4,
            ),
            Expanded(
              flex: 2,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${user.firstName} ${user.lastName}',
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15),
                  ),
                  SizedBox(
                    height: Utils.iphoneSize(10, height: true),
                  ),
                  UserBadges(user: user),
                  SizedBox(
                    height: Utils.iphoneSize(
                      10,
                      height: true,
                    ),
                  ),
                  Text(
                    user.bio ?? '',
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                !controller.profileController
                        .chkIfFollowedUser(controller.reqUser.value.id)
                    ? InkWell(
                        onTap: () {
                          controller.followUser(controller.reqUser.value.id!);
                        },
                        child: SizedBox(
                          width: Utils.iphoneSize(
                            45,
                            height: false,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.white,
                                child: Image.asset(
                                  'assets/user_profile/add_friend.png',
                                ),
                              ),
                              FittedBox(
                                child: Text(
                                  'follow'.tr,
                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : InkWell(
                        onTap: () {
                          controller.profileController
                              .unFollowUser(controller.reqUser.value.id!);
                        },
                        child: SizedBox(
                          width: Utils.iphoneSize(
                            45,
                            height: false,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.white,
                                child: Image.asset(
                                  'assets/user_profile/add_friend.png',
                                ),
                              ),
                              FittedBox(
                                child: Text(
                                  'unfollow'.tr,
                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                InkWell(
                  onTap: () {
                    Get.toNamed(AppRoute.INNER_CHAT);
                  },
                  child: SizedBox(
                    width: Utils.iphoneSize(
                      45,
                      height: false,
                    ),
                    child: !controller.chatOpened
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              InkWell(
                                onTap: () {
                                  ChatsController chatCont =
                                      Get.find<ChatsController>();
                                  chatCont.openOuterChatButton(receiver: user);
                                },
                                child: CircleAvatar(
                                  backgroundColor: Colors.white,
                                  child: Image.asset(
                                    'assets/user_profile/send_msg.png',
                                  ),
                                ),
                              ),
                              FittedBox(
                                child: Text(
                                  'message'.tr,
                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          )
                        : const SizedBox(),
                  ),
                ),
              ],
            ),
            SizedBox(
              width: Utils.iphoneSize(
                15,
                height: false,
              ),
            ),
          ],
        ),
      ),
    );
  }

  _friendsBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: Get.width / 20,
        ),
        _textInfo(controller.reqUser.value.followings, 'Following'.tr),
        Container(
          color: Colors.black26,
          width: 3,
          height: Utils.iphoneSize(
            40,
            height: true,
          ),
        ),
        _textInfo(controller.reqUser.value.followers, 'Followers'.tr),
        Container(
          color: Colors.black26,
          width: 3,
          height: Utils.iphoneSize(
            40,
            height: true,
          ),
        ),
        _textInfo(controller.reqUser.value.visitors, 'visitors'.tr),
        Container(
          color: Colors.black26,
          width: 3,
          height: Utils.iphoneSize(
            40,
            height: true,
          ),
        ),
        _textInfo(controller.fullReqUser.value.friends.length, 'friends'.tr),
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
                fontSize: 16, fontWeight: FontWeight.w700, color: Colors.black),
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
                style: text_style_profile_details.copyWith(
                  color: Colors.black,
                ),
                '$textInfo',
              ),
            ),
          ),
        ),
      ],
    );
  }
}
