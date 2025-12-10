// ignore_for_file: must_be_immutable

import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/posts/controller/posts_controller.dart';
import 'package:alma_chat/screen/room/controller/gifts_room_controller.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/screen/room/widgets/custom_dialog.dart';
import 'package:alma_chat/widgets/profile_image_with_gif_fram.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:marquee/marquee.dart';

import '../../../Model/room_gifts.dart';
import '../../../Model/user.dart';
import '../../../Service/Debug/print.dart';
import '../../../widgets/my_image.dart';
import 'confirm_send_gift.dart';

class GiftsBottomSheet extends GetView<GiftsRoomController> {
  bool? singleUser;
  bool? isPostGifts;
  GiftsBottomSheet({this.singleUser, this.isPostGifts = false, super.key});

  @override
  Widget build(BuildContext context) {
    controller.updateUser();
    return Obx(
      () => controller.isLoading.value
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    height: Utils.iphoneSize(10, height: true),
                  ),
                  //current coins
                  _getAppBar(),
                  //users listView
                  if (!isPostGifts!) _getUsersList(),
                  SizedBox(
                    height: Utils.iphoneSize(10, height: true),
                  ),
                  if (controller.giftsCategories.isEmpty)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text('no gifts yet'.tr,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 17)),
                      ),
                    ),
                  if (controller.giftsCategories.isNotEmpty) _getCategories(),
                  SizedBox(
                    height: Utils.iphoneSize(10, height: true),
                  ),
                  if (controller.allGifts.isNotEmpty)
                    SizedBox(
                      height: Utils.iphoneSize(200, height: true),
                      width: Get.width,
                      child: _getGifts(gifts: controller.allGifts),
                    ),
                  if (controller.allGifts.isNotEmpty) _getBottomBar(),
                ],
              ),
            ),
    );
  }

  _getGifts({required List<RoomGifts?> gifts}) {
    return controller.giftsLoading.value
        ? const Center(
            child: CircularProgressIndicator(),
          )
        : gifts.isEmpty
            ? Center(
                child: Text(
                  style: const TextStyle(color: Colors.white),
                  'no gifts'.tr,
                ),
              )
            : GridView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 2,
                    crossAxisSpacing: 7,
                    childAspectRatio: 0.9),
                itemCount: gifts.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                      onTap: () {
                        controller.updateSelectedGift(gift: gifts[index]!);
                      },
                      child: Obx(
                        () => Container(
                          // height: 120,
                          // width: Get.width,

                          decoration: BoxDecoration(
                            // color: Colors.red,
                            shape: BoxShape.rectangle,
                            border: Border.all(
                                color: controller.selectedGift.value?.id ==
                                        gifts[index]?.id
                                    ? Colors.green
                                    : Colors.transparent),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              MyImage(
                                height: Utils.iphoneSize(50, height: false),
                                width: Utils.iphoneSize(50, height: false),
                                path: gifts[index]?.image,
                              ),
                              SizedBox(
                                width: 35,
                                height: 15,
                                child: Marquee(
                                  blankSpace: 5,
                                  text: Utils.crossLang(
                                      ar: gifts[index]?.nameAr,
                                      en: gifts[index]?.nameEn),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                  ),
                                  scrollAxis: Axis.horizontal,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  velocity: 3.0,
                                  pauseAfterRound: const Duration(seconds: 2),
                                  startPadding: 3.0,
                                  accelerationDuration:
                                      const Duration(milliseconds: 100),
                                  accelerationCurve: Curves.linear,
                                  decelerationDuration:
                                      const Duration(milliseconds: 500),
                                  decelerationCurve: Curves.easeOut,
                                ),
                              ),
                              // FittedBox(
                              //   child: Text(
                              //       style: const TextStyle(
                              //         color: Colors.white,
                              //         fontSize: 10,
                              //       ),
                              //       Utils.crossLang(ar: gifts[index]?.nameAr, en: gifts[index]?.nameEn)),
                              // ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  FittedBox(
                                    child: Text(
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                        ),
                                        '${gifts[index]?.price}'),
                                  ),
                                  SizedBox(
                                    height: Utils.iphoneSize(10, height: false),
                                    width: Utils.iphoneSize(10, height: false),
                                    child: const Image(
                                        image: AssetImage(
                                            'assets/homecats/coins-charge-sys.png')),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      ));
                },
              );
  }

  _getAppBar() {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // SizedBox(
          //   width: Utils.iphoneSize(
          //     120,
          //     height: false,
          //   ),
          //   height: Utils.iphoneSize(
          //     57,
          //     height: true,
          //   ),
          //   child: Image.asset(
          //     'assets/images/bag.png',
          //   ),
          // ),
          _getCoinsContainer(),

          Container(
            width: Utils.iphoneSize(120, height: false),
            height: Utils.iphoneSize(57, height: true),
            decoration: const BoxDecoration(
              //shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage(
                  'assets/images/gift_image.png',
                ),
              ),
            ),
          ),
          if (!isPostGifts!)
            GestureDetector(
              onTap: () {
                controller.roomController!.onMicUsers.refresh();
                if (controller.selectedUsersUid.isNotEmpty) {
                  controller.unSelectAllUsers();
                } else {
                  controller.selectAllUsers();
                }
              },
              child: Column(
                children: [
                  Container(
                    width: Utils.iphoneSize(50, height: false),
                    height: Utils.iphoneSize(50, height: true),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/all_members.png'),
                      ),
                    ),
                  ),
                  Text(
                    'all'.tr,
                    style: const TextStyle(color: Colors.white, fontSize: 8),
                  )
                ],
              ),
            ),
        ],
      ),
    );
  }

  _getCoinsContainer() {
    return InkWell(
      onTap: () {
        Get.toNamed(AppRoute.WALLET);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 5,
        ),
        width: Utils.iphoneSize(167, height: false),
        height: Utils.iphoneSize(40, height: true),
        decoration: BoxDecoration(
          color: const Color(0xffF8B300),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.white, width: 4),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              width: Utils.iphoneSize(70, height: false),
              height: Utils.iphoneSize(16, height: true),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(11),
              ),
              child: FittedBox(
                child: Obx(() {
                  return Text(
                    Utils.moneyFormatter(
                        controller.appController.user?.coins ?? 0),
                    style: const TextStyle(
                      color: Color(0xffB55F11),
                    ),
                  );
                }),
              ),
            ),
            SizedBox(
              width: Utils.iphoneSize(6, height: false),
            ),
            Flexible(
              child: FittedBox(
                child: Text(
                  'current balance'.tr,
                  style: const TextStyle(color: Color(0xffB55F11)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _getUsersList() {
    RoomChatController roomChatCont = Get.find<RoomChatController>();
    if ((singleUser ?? false) && controller.selectedUsersUid.isNotEmpty) {
      User? tempUser = roomChatCont.room.value?.members!.firstWhereOrNull(
          (element) => element.uID == controller.selectedUsersUid.last);
      if (tempUser != null) {
        if (roomChatCont.onMicUsers
                .indexWhere((element) => element.uID == tempUser.uID) ==
            -1) {
          roomChatCont.onMicUsers.add(tempUser);
        }
      }
    }
    return Container(
      constraints: BoxConstraints(
          minHeight: 0, maxHeight: Utils.iphoneSize(110, height: true)),
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          shrinkWrap: true,
          itemCount: roomChatCont.onMicUsers.length,
          itemBuilder: (context, index) {
            if (roomChatCont.onMicUsers[index].uID == null) {
              return const SizedBox();
            }
            return InkWell(
              onTap: () {
                log('user selected: ${roomChatCont.onMicUsers[index].uID}');
                controller.updateSelectedUser(
                    userUid: roomChatCont.onMicUsers[index].uID);
              },
              child: Obx(
                () => Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 3, vertical: 3),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: controller.selectedUsersUid
                                .contains(roomChatCont.onMicUsers[index].uID)
                            ? Colors.green
                            : Colors.transparent),
                    // border: Border.all(color: Colors.green),
                  ),
                  child: SizedBox(
                    width: 50,
                    child: Column(
                      children: [
                        ProfileImageWithGifFrame(
                          width: 45,
                          height: 45,
                          user: roomChatCont.onMicUsers[index],
                          ifEdited: false,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
    );
  }

  _getCategories() {
    return SizedBox(
      height: Utils.iphoneSize(35, height: true),
      child: Center(
        child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.giftsCategories.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: InkWell(
                  onTap: () {
                    controller.selectedCategory.value = index;
                    controller.getRoomGifts(
                        idx: controller.selectedCategory.value);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: controller.selectedCategory.value == index
                              ? const Color(0xffF9BE16)
                              : Colors.white),
                    ),
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            height: Utils.iphoneSize(20, height: false),
                            width: Utils.iphoneSize(20, height: false),
                            padding: const EdgeInsets.only(left: 3),
                            child: MyImage(
                              path: controller.giftsCategories[index]?.icon,
                              defaultPath: 'assets/rooms/cat-gift-def.png',
                            ),
                          ),
                          Text(
                            Utils.crossLang(
                              ar: controller.giftsCategories[index]?.nameAr,
                              en: controller.giftsCategories[index]?.nameEn,
                            ),
                            style: const TextStyle(
                              color: Color(0xffF9BE16),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
      ),
    );
  }

  _getBottomBar() {
    final bool = !isPostGifts! ? controller.checkIfCanShowSend() : true;
    RoomChatController? roomChatCont =
        !isPostGifts! ? Get.find<RoomChatController>() : null;
    PostsController? postsController =
        !isPostGifts! ? null : Get.find<PostsController>();
    return bool
        ? Container(
            // width: Utils.iphoneSize(381, height: false),
            height: Utils.iphoneSize(50, height: true),
            padding: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              boxShadow: const [
                BoxShadow(
                  // color: Colors.white,
                  color: Color(0xffDFD6F8),
                ),
              ],
              color: const Color.fromRGBO(40, 0, 60, 1).withOpacity(0.8),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Image.asset('assets/temp/image 7.png'),
                  MyImage(
                    height: Utils.iphoneSize(50, height: true),
                    width: Utils.iphoneSize(60, height: true),
                    path: controller.selectedGift.value?.image,
                    defaultPath: 'assets/temp/image 7.png',
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        Utils.crossLang(
                            ar: controller.selectedGift.value?.nameAr,
                            en: controller.selectedGift.value?.nameEn),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                      ),
                      Row(
                        children: [
                          FittedBox(
                            child: RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'price'.tr,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                    ),
                                  ),
                                  TextSpan(
                                    text: controller.allPrice.value.toString(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Image.asset(
                            'assets/wallet/coins-in-banner.gif',
                            width: 20,
                            height: 20,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const VerticalDivider(
                    color: Colors.white,
                    indent: 3,
                    endIndent: 3,
                    width: 1,
                  ),
                  const Text(
                    'حـــدد العــدد \n المراد إرساله',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: Utils.iphoneSize(38, height: true),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(
                          15,
                        ),
                      ),
                      child: Directionality(
                        textDirection: TextDirection.rtl,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            SizedBox(
                              width: Utils.iphoneSize(30, height: false),
                            ),
                            Center(
                              child: Text(
                                '${controller.giftsCounter.value}',
                              ),
                            ),
                            SizedBox(
                              width: 20,
                              height: 30,
                              child: Column(
                                children: [
                                  const SizedBox(
                                    height: 2,
                                  ),
                                  Expanded(
                                    child: Container(
                                      //padding:EdgeInsets.all(2),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(5),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Colors.black,
                                          ),
                                        ],
                                      ),
                                      child: IconButton(
                                        padding: EdgeInsets.zero,
                                        onPressed: controller.increaseCounter,
                                        icon: const Icon(
                                          Icons.upload_rounded,
                                          size: 15,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 2,
                                  ),
                                  Expanded(
                                    child: Container(
                                      //padding:EdgeInsets.all(2),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(5),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Colors.black,
                                          ),
                                        ],
                                      ),
                                      child: IconButton(
                                        padding: EdgeInsets.zero,
                                        onPressed: controller.decreaseCounter,
                                        icon: const Icon(
                                          Icons.download_rounded,
                                          size: 15,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 2,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Get.dialog(isPostGifts!
                          ? InfoDialog(
                              makeButtons: true,
                              onPressed: ()async {
                                controller.isLoading.value=true;
                            await    postsController!.sendGift(
                                    controller.selectedGift.value!.id!,
                                    controller.giftsCounter.value);
                               await     controller.updateUser();
                                      controller.isLoading.value=false;
                              },
                              text: "هل انتا متأكد من ارسال الهدية")
                          : confirmSendGift(roomChatCont!.room.value));
                    },
                    child: Container(
                      width: MediaQuery.of(Get.context!).size.width / 11,
                      height: MediaQuery.of(Get.context!).size.width / 11,
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle, color: Colors.green),
                      child: const Icon(
                        Icons.send,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        : Container();
  }
}
