import 'dart:ui';

import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/screen/search/controller/search_controller.dart';
import 'package:flutter/material.dart' hide SearchController;
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../Model/frequent_gifts.dart';
import '../Model/room.dart';
import '../Model/user.dart';
import '../Service/Debug/print.dart';
import '../Service/util.dart';
import '../app_controller.dart';
import '../screen/user_profile/profile/binding/visit_profile_binding.dart';
import '../screen/user_profile/profile/screens/visit_user.dart';
import 'my_image.dart';

class CardInProfileDetails extends StatelessWidget {
  final String name;
  final String image;
  final LinearGradient linearGradient;
  final Color colorForShadow;
  final Color textColor;
  final List<User?>? userItems;
  final List<Room?>? roomsItems;
  final List<FrequentGifts?>? giftsItems;

  const CardInProfileDetails({
    Key? key,
    this.userItems,
    this.roomsItems,
    this.giftsItems,
    required this.name,
    required this.image,
    required this.linearGradient,
    required this.colorForShadow,
    required this.textColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: colorForShadow,
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              height: Get.height / 18,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(13),
                gradient: linearGradient,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(
                    width: 10,
                  ),
                  InkWell(
                      // onTap: () {
                      //   log('double item');
                      //   List<FrequentGifts?> temp = [];
                      //   temp.addAll(giftsItems!);
                      //   giftsItems!.addAll(temp);
                      //   log(giftsItems!.length);
                      //   giftsItems?.clear();
                      // },
                      child: SvgPicture.asset(color: Colors.white, image)),
                  const SizedBox(
                    width: 6,
                  ),
                  Text(
                      style: text_style_vsmall.copyWith(
                          fontWeight: FontWeight.bold),
                      name),
                ],
              ),
            ),
            SizedBox(
              height: Get.height / 40,
            ),
            key != Utils.ke(3)
                ? (key == Utils.ke(1) && userItems!.isEmpty) ||
                        (key == Utils.ke(2) && roomsItems!.isEmpty)
                    ? SizedBox(
                        height: Utils.iphoneSize(40, height: true),
                        child: Center(
                          child: Text('no items to show'.tr),
                        ))
                    : SizedBox(
                        height: Utils.iphoneSize(175, height: true),
                        // width: Utils.iphoneSize(300, height: false),
                        child: ListView.builder(
                          shrinkWrap: true,
                          // physics: const NeverScrollableScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          itemCount: key == Utils.ke(1)
                              ? userItems?.length
                              : roomsItems?.length,
                          itemBuilder: (context, index) {
                            return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  _item(index: index),
                                  const SizedBox(
                                    width: 5,
                                  ),
                                ]);
                          },
                        ),
                      )
                : giftsItems!.isEmpty
                    ? SizedBox(
                        height: Utils.iphoneSize(40, height: true),
                        child: Center(
                          child: Text('no items to show'.tr),
                        ))
                    : _mostGiftedWidget(),
            // : _gift(),
          ],
        ),
      ),
    );
  }

  _item({required int index}) {
    return GestureDetector(
      onTap: () {
        log('click on user or room');
        if (key == Utils.ke(1)) {
          AppController appController = Get.find<AppController>();
          if (appController.user?.id != userItems?[index]?.id) {
            // Get.offNamed(AppRoute.VisitUser, arguments: userItems?[index]?.id);
            // Get.back();
            Get.off(() => const VisitUser(),
                binding: VisitProfileBinding(),
                arguments: userItems?[index]?.id);
          }
        } else {
          SearchPageController searchController = SearchPageController();
          searchController
              .searchRoomById(roomsItems?[index]?.uID?.toString() ?? '0');
        }
      },
      child: Column(
        children: [
          _circlePhoto(key == Utils.ke(1)
              ? (userItems?[index]?.profileImage)
              : roomsItems?[index]?.image),
          const SizedBox(
            height: 10,
          ),
          Flexible(
            child: Text(
                style: text_style_profile_details.copyWith(
                    fontSize: 11, color: textColor),
                key == Utils.ke(1)
                    ? Utils.fullName(user: (userItems?[index])!)
                    : (roomsItems?[index]?.name)!),
          ),
          SizedBox(height: Get.height / 30),
        ],
      ),
    );
  }

  _mostGiftedWidget() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      child: GridView.builder(
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          scrollDirection: Axis.vertical,
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            crossAxisCount: 4,
            mainAxisExtent: Utils.iphoneSize(170, height: true),
          ),
          itemCount: giftsItems!.length,
          itemBuilder: (context, index) {
            return _oneGiftDetails(giftItem: giftsItems![index]);
          }),
    );
  }

  _oneGiftDetails({required FrequentGifts? giftItem}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _glass(Utils.crossLang(ar: giftItem?.nameAr, en: giftItem?.nameEn)),
        const SizedBox(
          height: 3,
        ),
        // SvgPicture.asset(
        //     height: Get.height / 13,
        //     // fit: BoxFit.scaleDown,
        //     'assets/homecats/gift-recived.svg'),
        MyImage(
          path: giftItem?.image,
          height: Get.height / 14,
          width: Get.width / 7,
        ),
        const SizedBox(
          height: 3,
        ),
        Center(
          child: _glass('المجموع'.tr),
        ),
        const SizedBox(
          height: 4,
        ),
        Text(
            style: text_style_profile_details.copyWith(color: Colors.black),
            '${giftItem?.count}'),
      ],
    );
  }

  _glass(String text) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade200.withOpacity(0.2),
            borderRadius: BorderRadius.circular(5),
          ),
          height: Get.height / 45,
          width: Get.width / 6,
          child: Center(
            child: FittedBox(
              child: Text(
                  style: text_style_profile_details.copyWith(
                      color: Colors.black, fontSize: 10),
                  text),
            ),
          ),
        ),
      ),
    );
  }

  _circlePhoto(String? myImage) {
    return Container(
      width: Get.width / 4.4,
      height: Get.height / 8.5,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        boxShadow: const [
          BoxShadow(
            color: Colors.white38,
          )
        ],
        borderRadius: BorderRadius.circular(100),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(100),
        child: Image(
            fit: BoxFit.fill, image: MyImage(path: myImage).myImageProvider()),
      ),
    );
  }
}

// _gift() {
//   int line=1;
//   return Container(
//     color: Colors.black,
//     child: Column(
//       children: [
//         Container(
//           height: 100,
//           child: ListView.separated(
//               separatorBuilder: (context, index) {
//                 if((index+1)%4==0){
//                   line++;
//                 }
//                 return (index + 1) % 4 == 0 || index == 0
//                     ? Container(
//                         width: Get.width,
//                         height: 10,
//                         color: Colors.red,
//                       )
//                     : Container();
//               },
//               itemBuilder: (context, index) {
//                 return ((index != 0 &&(index +1)%4==0)||
//                     (index+1)%line*4>0)?GridView.builder(
//                   shrinkWrap: true,
//                   physics: const NeverScrollableScrollPhysics(),
//                   gridDelegate:
//                       const SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 4,
//                     childAspectRatio: 1,
//                     crossAxisSpacing: 7,
//                     mainAxisSpacing: 7,
//                         // mainAxisExtent: 10,
//                   ),
//                   itemCount: 4,
//                   itemBuilder: (context, idx) {
//                     return Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: [
//                         Container(
//                           width: 10,
//                           height: 10,
//                           color: Colors.blue,
//                         ),
//                         // Container(
//                         //   width: 10,
//                         //   height: 10,
//                         //   color: Colors.blue,
//                         // ),  Container(
//                         //   width: 10,
//                         //   height: 10,
//                         //   color: Colors.blue,
//                         // ),  Container(
//                         //   width: 10,
//                         //   height: 10,
//                         //   color: Colors.blue,
//                         // ),
//                       ],
//                     );
//                   },
//                 ):Container();
//               },
//               itemCount: 10),
//         ),
//       ],
//     ),
//   );
//
//   ClipRect(
//     child: BackdropFilter(
//       filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
//       child: Container(
//         decoration: BoxDecoration(
//           color: Colors.grey.shade200.withOpacity(0.2),
//           borderRadius: BorderRadius.circular(5),
//         ),
//         height: Get.height / 30,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: [
//             SizedBox(
//               width: Get.width / 7,
//               child: Text(
//                   textAlign: TextAlign.center,
//                   style: text_style_profile_details.copyWith(fontSize: 10),
//                   'العلم'.tr),
//             ),
//             SizedBox(
//               width: Get.width / 7,
//               child: Text(
//                   textAlign: TextAlign.center,
//                   style: text_style_profile_details.copyWith(fontSize: 10),
//                   'الكأس'.tr),
//             ),
//             SizedBox(
//               width: Get.width / 7,
//               child: Text(
//                   textAlign: TextAlign.center,
//                   style: text_style_profile_details.copyWith(fontSize: 10),
//                   'التاج الملكي'.tr),
//             ),
//             SizedBox(
//               width: Get.width / 7,
//               child: Text(
//                   textAlign: TextAlign.center,
//                   style: text_style_profile_details.copyWith(fontSize: 10),
//                   'ميدالية ذهبية'.tr),
//             ),
//           ],
//         ),
//       ),
//     ),
//   );
// }
