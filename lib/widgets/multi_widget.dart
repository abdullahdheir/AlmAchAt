import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Model/user.dart';
import '../Service/util.dart';
import '../screen/user_profile/styles.dart';
import 'package:intl/intl.dart' as intl;

Widget getDiamonds(diamondsNumber) {
  return Container(
    // color: Colors.blue,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      gradient: diamondsContainer,
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image(
            fit: BoxFit.fill,
            width: Utils.iphoneSize(
              23,
              height: false,
            ),
            height: Utils.iphoneSize(
              23,
              height: false,
            ),
            image: const AssetImage('assets/homecats/diamonds.png')),
        SizedBox(
          width: Utils.iphoneSize(50, height: false),
          height: Utils.iphoneSize(20, height: false),
          child: FittedBox(
            child: Text(
                style: text_style_vsmall.copyWith(fontWeight: FontWeight.w500),
                '${diamondsNumber ?? 0}'),
          ),
        ),
        SizedBox(
          width: Utils.iphoneSize(
            10,
            height: false,
          ),
        ),
      ],
    ),
  );
}

Widget onLineUser({required String onLine}) {
  return Container(
    height: Get.height / 40,
    width: Get.width / 20.5,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.white, width: 2),
      borderRadius: const BorderRadius.all(Radius.circular(100)),
      color: onLine == 'online' ? Colors.green : Colors.red,
    ),
  );
}

Widget getCoinsInProfile(coinsNumber) {
  return Container(
    // color: Colors.blue,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      gradient: coinsContainer,
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image(
            width: Utils.iphoneSize(23, height: false),
            height: Utils.iphoneSize(23, height: false),
            fit: BoxFit.fill,
            image: const AssetImage('assets/images/coin.png')),
        const SizedBox(
          width: 3,
        ),
        SizedBox(
          width: Utils.iphoneSize(35, height: false),
          height: Utils.iphoneSize(20, height: false),
          child: FittedBox(
            child: Text(
                style: text_style_vsmall.copyWith(fontWeight: FontWeight.w500),
                '${coinsNumber ?? 0}'),
          ),
        ),
        SizedBox(
          width: Utils.iphoneSize(10, height: false),
        ),
      ],
    ),
  );
}

Widget getLevel(int? levelNumber) {
  return Container(
    // height: Get.height / 50,
    // width: Get.width / 8,
    padding: const EdgeInsets.only(right: 4),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(5),
      gradient: mainStoreButtonProfile,
    ),
    child: Directionality(
      textDirection: TextDirection.rtl,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Flexible(
            child: FittedBox(
              child: Text(
                  style: text_style_vsmall.copyWith(
                      fontSize: 8, fontWeight: FontWeight.w700),
                  maxLines: 1,
                  'LEVEL .${levelNumber ?? 1}'),
            ),
          ),
          SizedBox(
            width: Get.width / 200,
          ),
          Container(
            padding: const EdgeInsets.only(left: 1, right: 1),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: Colors.orangeAccent,
            ),
            child: Image(
              height: Get.height / 45,
              width: Get.width / 20,
              // fit: BoxFit.contain,
              image: const AssetImage(
                'assets/homecats/level30.png',
                // _choseImageByLevel(levelNumber),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget getVipLevel({int? vipNumber, required User? user}) {
  int vipNum = user?.vip?.priority ?? 0;
  if (vipNumber != null) {
    vipNum = vipNumber;
  }
  return Container(
    // height: Get.height / 50,
    // width: Get.width / 9,
    padding: const EdgeInsets.only(right: 4),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(5),
      gradient: chargeSystemButton,
    ),
    child: Directionality(
      textDirection: TextDirection.rtl,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Flexible(
            child: FittedBox(
              child: Text(
                  style: text_style_vsmall.copyWith(
                      fontSize: 10, fontWeight: FontWeight.bold),
                  maxLines: 1,
                  'VIP .$vipNum'),
            ),
          ),
          // SizedBox(
          //   width: Get.width / 300,
          // ),
          Container(
            padding: const EdgeInsets.only(left: 1, right: 1),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: Colors.orangeAccent,
            ),
            child: Image(
              height: Get.height / 45,
              width: Get.width / 25,
              fit: BoxFit.fill,
              image: const AssetImage(
                'assets/homecats/vip-icon.png',
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

// String _choseImageByLevel(level) {
//   if (level <= 10) {
//     return 'assets/homecats/level10.png';
//   } else if (level > 10 && level <= 20) {
//     return 'assets/homecats/level20.png';
//   } else {
//     return 'assets/homecats/level30.png';
//   }
// }

Widget getOnlineCard(isOnline) {
  if (isOnline) {
    return Container(
      width: Get.width / 5.8,
      padding: const EdgeInsets.all(5),
      decoration: const BoxDecoration(
        image: DecorationImage(
            fit: BoxFit.fill, image: AssetImage("assets/images/online.png")),
      ),
      child: Text(
        "متصل الان",
        style: text_style_vsmall,
      ),
    );
  }

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 2),
    // width: 50,
    height: 20,
    decoration: BoxDecoration(
        color: Colors.red,
        border: Border.all(color: Colors.white, width: 2),
        borderRadius: const BorderRadius.all(Radius.circular(5))),
    child: const Center(
        child: Text("مغلق الان",
            style: TextStyle(color: Colors.white, fontSize: 10))),
  );
}

Widget getSpecsCard(spec) {
  return Container(
    // width: 70,
    height: 20,
    padding: const EdgeInsets.symmetric(horizontal: 10),
    decoration: const BoxDecoration(
      image: DecorationImage(
          fit: BoxFit.fill, image: AssetImage("assets/images/specs_back.png")),
    ),
    child: Center(
      child: Text(
        '$spec',
        style:
            const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
      ),
    ),
  );
}

Widget getCoinW(double count) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      Image.asset("assets/images/coin.png"),
      const SizedBox(
        width: 4,
      ),
      Expanded(
        child: Text(
          intl.NumberFormat.compactCurrency(decimalDigits: 2, symbol: '')
              .format(count),
          style: const TextStyle(
            fontSize: 14,
            color: Colors.white,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    ],
  );
}

Widget followOptionButton({required int? roomId}) {
  PartyController controller = Get.find<PartyController>();
  return SizedBox(
    height: Get.height / 26,
    width: Get.width / 13,
    child: PopupMenuButton(
        splashRadius: 0.2,
        tooltip: 'follow options',
        icon: const Icon(Icons.more_vert_outlined, color: Colors.white),
        constraints: BoxConstraints(
          maxWidth: Get.width / 2.5,
          maxHeight: Get.height / 10,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(11),
          side: const BorderSide(
            width: 0.5,
            color: Colors.white,
          ),
        ),
        padding: const EdgeInsets.all(0),
        elevation: 0.5,
        offset: const Offset(0, 30),
        color: Colors.white,
        itemBuilder: (context) {
          return [
            controller.isFollowedRoom(roomId)
                ? PopupMenuItem(
                    onTap: () {
                      Get.back();
                      controller.unFollowRoom(roomId);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          height: Get.height / 32,
                          width: Get.width / 16,
                          'assets/homecats/un-follow-room.png',
                        ),
                        Flexible(
                          child: Text(
                            'unfollow'.tr,
                            style: const TextStyle(fontSize: 14),
                            textAlign: TextAlign.right,
                            maxLines: 1,
                          ),
                        ),
                      ],
                    ),
                  )
                : PopupMenuItem(
                    onTap: () {
                      Get.back();
                      controller.followRoom(roomId);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          height: Get.height / 32,
                          width: Get.width / 16,
                          'assets/homecats/follow-room.png',
                        ),
                        Text(
                          'follow room'.tr,
                          style: const TextStyle(fontSize: 14),
                          textAlign: TextAlign.right,
                        ),
                      ],
                    )),
          ];
        }),
  );
}

Widget getRoomAvatars(numberOfMics, List<User>? list, int? count) {
  int idx;
  if ((list?.length ?? 0) > 3) {
    idx = 3;
  } else {
    idx = list?.length ?? 0;
  }
  return Row(children: [
    Text(
      '${count ?? 0}',
      style: const TextStyle(
          fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
    ),
    SizedBox(
      width: Get.width / 50,
    ),
    Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (int i = 0; i < idx; i++)
            Container(
              margin: const EdgeInsets.symmetric(vertical: 0),
              child: Align(
                widthFactor: 0.6,
                child: CircleAvatar(
                  radius: 10,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 9,
                    backgroundImage: MyImage(
                      path: list?[i].profileImage,
                    ).myImageProvider(),
                  ),
                ),
              ),
            )
        ],
      ),
    ),
    SizedBox(
      width: Get.width / 30,
    ),
    Text(
      numberOfMics,
      style: const TextStyle(
          fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
    ),
    const Image(
      height: 15,
      width: 10,
      image: AssetImage(
        'assets/homecats/mic.png',
      ),
    )
  ]);
}
