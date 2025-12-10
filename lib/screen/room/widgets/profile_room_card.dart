
import 'package:alma_chat/screen/room/widgets/user_badges.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart' as intl;

import '../../../Model/user.dart';
import '../../../Service/Debug/print.dart';
import '../../../Service/Router/routes.dart';
import '../../../Service/util.dart';
import '../../../app_controller.dart';
import '../../../widgets/image_preview.dart';
import '../../../widgets/my_image.dart';
import '../../../widgets/profile_image_with_gif_fram.dart';
import '../../private_messages/outer/controller/chats_controller.dart';
import '../controller/gifts_room_controller.dart';
import '../controller/room_user_operations.dart';
import 'custom_dialog.dart';
import 'gifts_bottom_sheet.dart';

//^ show bootomsheet when tap on message chat

class ProfileRoomCard extends GetView<RoomUserOperationsController> {
  final User member;
  final int micIndex;
  final appController = Get.find<AppController>();
  ProfileRoomCard({required this.member, required this.micIndex, Key? key})
      : super(key: key) {
    controller.ifFollowed.value =
        controller.profileController.chkIfFollowedUser(member.id);
  }

  @override
  Widget build(BuildContext context) {
    controller.getMetrics(member.id!);
    if (member.uID == null) {
      return Container();
    }
    return Obx(
      () => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: 0,
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15)),
                      color: Colors.black12,
                      image: DecorationImage(
                          image: MyImage(
                            defaultPath: 'assets/homecats/defultBGUserRoom.gif',
                            path: member.coverImage ?? "",
                          ).myImageProvider(),
                          fit: BoxFit.cover)),
                ),
              ),
              Positioned(
                top: 0,
                bottom: 0,
                right: 0,
                left: 0,
                child: Opacity(
                  opacity: 0.7,
                  child: Container(
                      decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(15),
                        topRight: Radius.circular(15)),
                    gradient: LinearGradient(
                      colors: [
                        Colors.black87,
                        Colors.black45,
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  )),
                ),
              ),
              _profileFrame(),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 5,
                  ),
                  GestureDetector(
                      onTap: () {
                        showImageView(member.profileImage ?? '');
                      },
                      child: ProfileImageWithGifFrame(
                        user: member,
                        ifEdited: false,
                      )),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(
                        child: Center(
                          child: member.uID !=
                                  controller.appController.user?.uID
                              ? GestureDetector(
                                  onTap: () {
                                    ChatsController chatCont =
                                        Get.find<ChatsController>();
                                    chatCont.openOuterChatButton(
                                        receiver: member);
                                  },
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        'assets/images/message-user-room.png',
                                        width:
                                            Utils.iphoneSize(30, height: false),
                                      ),
                                      Text(
                                        'message'.tr,
                                        style: const TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : const SizedBox(),
                        ),
                      ),
                      Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              if (member.id == null) {
                                return;
                              }
                              Get.toNamed(AppRoute.VisitUser,
                                  arguments: (member.id)!);

                            },
                            child: Text(
                              Utils.fullName(user: member),
                              style: const TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Text(
                                'iD: ${member.uID}',
                                style: const TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                              Utils.copyId(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 3),
                                    child: Opacity(
                                      opacity: 0.4,
                                      child: Image.asset(
                                        'assets/images/نسخ.png',
                                        color: Colors.white,
                                        width: 15,
                                        height: 15,
                                      ),
                                    ),
                                  ),
                                  text: member.uID.toString()),
                            ],
                          ),
                        ],
                      ),
                      Obx(
                        () => SizedBox(
                          child: Center(
                            child: member.uID !=
                                    controller.appController.user?.uID
                                ? GestureDetector(
                                    onTap: () {
                                      controller.followUser(userId: member.id!);
                                    },
                                    child: Column(
                                      children: [
                                        Image.asset(
                                          'assets/images/follow-user-room.png',
                                          width: Utils.iphoneSize(30,
                                              height: false),
                                        ),
                                        Text(
                                          controller.ifFollowed.value
                                              ? 'unfollow'.tr
                                              : 'follow'.tr,
                                          style: const TextStyle(
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                : const SizedBox(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      UserBadges(user: member),
                    ],
                  ),
                  if (controller.metrics.isNotEmpty) _getStatistics(),
                  _getOptions(context),
                  const SizedBox(
                    height: 8,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  _profileFrame() {
    final check = member.settings
        ?.firstWhereOrNull((element) => element.key == 'profile_frame');
    final frame = check?.value;
    return frame == null
        ? const SizedBox()
        : Positioned(
            top: -25,
            bottom: -10,
            left: -27,
            right: -27,
            child: Container(
              decoration: BoxDecoration(
                  image: DecorationImage(
                      image: MyImage(path: frame).myImageProvider(),
                      fit: BoxFit.fill)),
            ));
  }

  _sendGift() {
    GiftsRoomController giftsCont = Get.find<GiftsRoomController>();
    if (giftsCont.selectedUsersUid
            .indexWhere((element) => element == member.uID) ==
        -1) {
      giftsCont.selectedUsersUid.add(member.uID);
    }
    return showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: Get.context!,
        builder: (context) {
          return GiftsBottomSheet(
            singleUser: true,
          );
        });
  }

  _getOptions(context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // member.uID != controller.appController.user?.uID
        //     ?
        GestureDetector(
          onTap: () {
            _sendGift();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: SizedBox(
              child: Column(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: ShapeDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment(0.00, -1.00),
                        end: Alignment(0, 1),
                        colors: [Color(0xFFE6E6E6), Color(0xFFCFCFCF)],
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(300),
                      ),
                    ),
                    child: Center(
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: ShapeDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment(0.00, -1.00),
                            end: Alignment(0, 1),
                            colors: [Color(0xFFA312D7), Color(0xFFDD33B8)],
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                        child:   Center(
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                image: AssetImage(  'assets/images/gift_image.png',),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    width: 70,
                    height: 40,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/img_11.png'),
                        fit: BoxFit.fill,
                      )),
                    child: Center(
                      child: Text(
                        'gift send'.tr,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.white, fontSize: 9),
                      ),
                    ),)

                ],
              ),
            ),
          ),
        ),
        // : const SizedBox(),
        member.uID != controller.appController.user?.uID
            ? Row(
                children: [
                  micIndex != -1 && controller.canShowButtons(role: 'all')
                      ? GestureDetector(
                          onTap: () {
                            log('kick from mic button');
                            controller.appController.kickMic(
                                micIndex: micIndex,
                                roomUid: (controller
                                    .roomController.room.value?.uID)!);
                            Get.back();
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: SizedBox(
                              child: Column(
                                children: [
                                  Container(
                                    width: 50,
                                    height: 50,
                                    decoration: ShapeDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment(0.00, -1.00),
                                        end: Alignment(0, 1),
                                        colors: [Color(0xFFE6E6E6), Color(0xFFCFCFCF)],
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(300),
                                      ),
                                    ),
                                    child: Center(
                                      child: Container(
                                        width: 40,
                                        height: 40,
                                        decoration: ShapeDecoration(
                                          gradient: const LinearGradient(
                                            begin: Alignment(0.00, -1.00),
                                            end: Alignment(0, 1),
                                            colors: [Color(0xFFA312D7), Color(0xFFDD33B8)],
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(100),
                                          ),
                                        ),
                                        child:   Center(
                                          child: Container(
                                            width: 30,
                                            height: 30,
                                            decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                              image: DecorationImage(
                                                image: AssetImage( 'assets/homecats/mickik.gif',),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 70,
                                    height: 40,
                                    decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage('assets/images/img_11.png'),
                                          fit: BoxFit.fill,
                                        )),
                                    child: Center(
                                      child: Text(
                                        'kick from mic'.tr,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                            color: Colors.white, fontSize: 9),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                      : const SizedBox(),
                  controller.canShowButtons(role: 'all')
                      ? InkWell(
                          onTap: () {
                          Get.dialog( InfoDialog(text: "هل انت متأكد من حظر المستخدم",makeButtons: true,onPressed: (){
                             log('block user button');
                            controller.appController.blockOrKickUser(
                                userUid: (member.uID)!,
                                type: 'block',
                                roomUid: (controller
                                    .roomController.room.value?.uID)!);
                            Get.back();
                             Get.back();
                           },));
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: SizedBox(
                              child: Column(
                                children: [
                                  Container(
                                    width: 50,
                                    height: 50,
                                    decoration: ShapeDecoration(
                                      gradient: const LinearGradient(
                                        begin: Alignment(0.00, -1.00),
                                        end: Alignment(0, 1),
                                        colors: [Color(0xFFE6E6E6), Color(0xFFCFCFCF)],
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(300),
                                      ),
                                    ),
                                    child: Center(
                                      child: Container(
                                        width: 40,
                                        height: 40,
                                        decoration: ShapeDecoration(
                                          gradient: const LinearGradient(
                                            begin: Alignment(0.00, -1.00),
                                            end: Alignment(0, 1),
                                            colors: [Color(0xFFA312D7), Color(0xFFDD33B8)],
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(100),
                                          ),
                                        ),
                                        child:   Center(
                                          child: Container(
                                            width: 30,
                                            height: 30,
                                            decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                              image: DecorationImage(
                                                image: AssetImage( 'assets/homecats/block4.gif',),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 70,
                                    height: 40,
                                    decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage('assets/images/img_11.png'),
                                          fit: BoxFit.fill,
                                        )),
                                    child: Center(
                                      child: Text(
                                        'block user'.tr,
                                        style: const TextStyle(
                                            color: Colors.white, fontSize: 9),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        )
                      : const SizedBox(),
                  controller.canShowButtons(role: 'owner')
                      ? InkWell(
                          onTap: () {
                            log('promote or revoke admin');
                            controller.giveUserAdmin(
                                type: member.role == null ? 'give' : 'revoke',
                                userUid: (member.uID)!,
                                roomUid: (controller
                                    .roomController.room.value?.uID)!,
                                appController: appController);
                            Get.back();
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: SizedBox(
                              child: Column(
                                children: [
                                  Container(
                                    width: 50,
                                    height: 50,
                                    decoration: ShapeDecoration(
                                      gradient: const LinearGradient(
                                        begin: Alignment(0.00, -1.00),
                                        end: Alignment(0, 1),
                                        colors: [Color(0xFFE6E6E6), Color(0xFFCFCFCF)],
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(300),
                                      ),
                                    ),
                                    child: Center(
                                      child: Container(
                                        width: 40,
                                        height: 40,
                                        decoration: ShapeDecoration(
                                          gradient: const LinearGradient(
                                            begin: Alignment(0.00, -1.00),
                                            end: Alignment(0, 1),
                                            colors: [Color(0xFFA312D7), Color(0xFFDD33B8)],
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(100),
                                          ),
                                        ),
                                        child:   Center(
                                          child: Container(
                                            width: 30,
                                            height: 30,
                                            decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                              image: DecorationImage(
                                                image: AssetImage( 'assets/homecats/Super.gif',),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 70,
                                    height: 40,
                                    decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage('assets/images/img_11.png'),
                                          fit: BoxFit.fill,
                                        )),
                                    child: Center(
                                      child: Text(
                                        member.role == null
                                            ? 'promote admin'.tr
                                            : 'revoke admin'.tr,
                                        style: const TextStyle(
                                            color: Colors.white, fontSize: 9),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        )
                      : const SizedBox(),
                  InkWell(
                    onTap: () async {
                      Get.back();
                      controller.roomController.showBottomBox();
                      await Future.delayed(const Duration(milliseconds: 100));
                      controller.roomController.mentionSomeOne(
                          '${member.firstName} ${member.lastName} ');
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: SizedBox(
                        child: Column(
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: ShapeDecoration(
                                gradient: const LinearGradient(
                                  begin: Alignment(0.00, -1.00),
                                  end: Alignment(0, 1),
                                  colors: [Color(0xFFE6E6E6), Color(0xFFCFCFCF)],
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(300),
                                ),
                              ),
                              child: Center(
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  decoration: ShapeDecoration(
                                    gradient: const LinearGradient(
                                      begin: Alignment(0.00, -1.00),
                                      end: Alignment(0, 1),
                                      colors: [Color(0xFFA312D7), Color(0xFFDD33B8)],
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(100),
                                    ),
                                  ),
                                  child:   Center(
                                    child: Container(
                                      width: 30,
                                      height: 30,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        image: DecorationImage(
                                          image: AssetImage( 'assets/homecats/shere.gif',),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              width: 70,
                              height: 40,
                              decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage('assets/images/img_11.png'),
                                    fit: BoxFit.fill,
                                  )),
                              child: Center(
                                child: Text(
                                  'mention'.tr,
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 9),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              )
            : const SizedBox(),
      ],
    );
  }

  _formatNumber(int number) {
    return intl.NumberFormat.compactCurrency(decimalDigits: 2, symbol: '')
        .format(number);
  }

  _getStatistics() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: SizedBox(
            height: Utils.iphoneSize(70, height: true),
            // color: Colors.green,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  'followings'.tr,
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
                Text(
                  '${controller.metrics['following'] ?? 0}',
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
            right: 8,
          ),
          child: Container(
            width: 1,
            height: 30,
            color: Colors.black26,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: SizedBox(
            height: Utils.iphoneSize(70, height: true),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  'Followers'.tr,
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
                Text(
                  '${controller.metrics['followers'] ?? 0}',
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
            right: 8,
          ),
          child: Container(
            width: 1,
            height: 30,
            color: Colors.black26,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: SizedBox(
            height: Utils.iphoneSize(70, height: true),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  'collect'.tr,
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
                Text(
                  controller.metrics['take'] != null
                      ? _formatNumber(
                          int.parse(controller.metrics['take'].toString()))
                      : '0',
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
            right: 8,
          ),
          child: Container(
            width: 1,
            height: 30,
            color: Colors.black26,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: SizedBox(
            height: Utils.iphoneSize(70, height: true),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  'give'.tr,
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
                Text(
                  controller.metrics['give'] != null
                      ? _formatNumber(
                          int.parse(controller.metrics['give'].toString()))
                      : '0',
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  _showOptionItem(BuildContext context, String image, String title,
      {Function()? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: SizedBox(
          child: Column(
            children: [
              Image.asset(
                image,
                width: MediaQuery.of(context).size.width / 8,
              ),
              Text(
                title,
                style: const TextStyle(color: Colors.white, fontSize: 9),
              )
            ],
          ),
        ),
      ),
    );
  }
}
