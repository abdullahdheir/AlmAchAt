import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Model/user.dart';
import '../Service/Config/widgets.dart';
import '../Service/util.dart';
import '../screen/home/screens/party/controller/party_controller.dart';
import '../screen/user_profile/styles.dart';
import 'package:intl/intl.dart' as intl;

import 'my_image.dart';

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
                  'LV .${levelNumber ?? 1}'),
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
      width: Get.width / 5.5,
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
    height: 25,
    alignment: Alignment.center,
    padding: const EdgeInsets.only(right: 10, left: 10, bottom: 5),
    decoration: const BoxDecoration(
      image: DecorationImage(
          fit: BoxFit.fill, image: AssetImage("assets/images/specs_back.png")),
    ),
    child: Text(
      '$spec',
      style: const TextStyle(fontSize: 13, color: Colors.white),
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
  return controller.isFollowedRoom(roomId)
      ? GestureDetector(
          onTap: () {
            Get.back();
            controller.unFollowRoom(roomId);
          },
          child: Container(
            width: 54,
            height: 22,
            decoration: ShapeDecoration(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5)),
            ),
            child: Center(
              child: Text(
                'unfollow'.tr,
                style: const TextStyle(
                  fontSize: 9,
                  color: Colors.red,
                  fontFamily: 'Tajawal',
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
              ),
            ),
          ),
        )
      : GestureDetector(
          onTap: () {
            Get.back();
            controller.followRoom(roomId);
          },
          child: Container(
            alignment: Alignment.center,
            width: 54,
            height: 24,
            padding: EdgeInsets.only(bottom: 3),
            decoration: ShapeDecoration(
              color: Color(0xFF369427),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5)),
            ),
            child: Text(
              'follow room'.tr,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.white,
                fontFamily: 'Tajawal',
                fontWeight: FontWeight.w600,
              ),
            ),
          ));
}

Widget getRoomAvatars(numberOfMics, List<User>? list, int? count, {bool isManagmentRoom = false}) {
  int idx;
  if ((list?.length ?? 0) > 3) {
    idx = 3;
  } else {
    idx = list?.length ?? 0;
  }
  return isManagmentRoom? Row(children: [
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
  ]): Column(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
    Container(
      padding: EdgeInsets.symmetric(horizontal: 3,vertical: 1),

      decoration: BoxDecoration(
         border: Border.all(width: 1,color: Colors.white),
        color: const Color.fromARGB(255, 120, 218, 123),
        borderRadius: BorderRadius.circular(5)
      ),
      child: Row(
        children: [
          Text(
            numberOfMics,
            style: const TextStyle(
                fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(width: 5,),
          const Image(
            height: 15,
            width: 10,
            image: AssetImage(
              'assets/homecats/mic.png',
            ),
          )
        ],
      ),
    ),
    
    SizedBox(
      height:5,
    ),
    Row(
      children: [Text(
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
    ),],
    )
  ]);
}
