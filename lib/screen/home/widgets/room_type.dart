import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/home_controller.dart';
import 'custem_button.dart';

class RoomTypeWidget extends GetView<PartyController> {
   RoomTypeWidget({Key? key}) : super(key: key);
  final homeController = Get.find<HomeController>();
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        width: double.infinity,
        height: 50,
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
        ),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            //const SizedBox(width: 2,),

            _categories(context),
            GetBuilder<HomeController>(
              builder: (homeController) {
                return Row(
                  children: [
                    CustomButton(
                       fontSize: 11,
                      txt: 'agencys'.tr,
                      isRoomFiltter: false,
                      onTap: () {
                        //Get.to(()=>const Party());
                   controller.homeController.roomType .value=1;
                        Get.toNamed(AppRoute.Agency);
                      },
                    ),
                    CustomButton(
                      fontSize: 11,
                      txt: "المنشورات",
                      onTap: () {
                         controller.homeController.roomType .value=2;
                         homeController.isPostsView.value= true;
                        //  Utils.showToast("قريبا سيتم اضافتها");
                         
                        //Get.to(()=>const Follow());
 
                        // homeController.btnColorSelect(1);
                        // homeController.tabController.index = 1;
                      },
                      isRoomFiltter: false,
                    ),
                  ],
                );
              },
            ),
            InkWell(
              onTap: () {
                Get.toNamed(
                  AppRoute.NOTIFICATIONS,
                );
              },
              child: Image.asset(
                'assets/images/notifi.gif',
                width: MediaQuery.of(context).size.width / 11,
                height: MediaQuery.of(context).size.width / 11,
              ),
            ),
            _search()
          ],
        ),
      ),
    );
  }

  _search() {
    return InkWell(
      onTap: () {
        Get.toNamed(
          AppRoute.SEARCH_RESULTS,
        );
      },
      child: Image.asset(
        'assets/images/search.png',
        width: 40,
        height: 40,
      ),
    );
  }

  // _search() {
  //   return IconButton(
  //       onPressed: () {
  //         Get.toNamed(
  //           AppRoute.SEARCH_RESULTS,
  //         );
  //       },
  //       icon: const Icon(
  //         CupertinoIcons.search_circle,
  //       ));
  // }
  _outlinedBorder() {
    return OutlineInputBorder(
        borderSide: const BorderSide(width: 2, color: Color(0xffCF2AA1)),
        borderRadius: BorderRadius.circular(11));
  }

  _categories(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5),
      width: MediaQuery.of(context).size.width/3.1,
      height: 60,
      // decoration: BoxDecoration(
      //   border: Border.all(width: 1,color: Color(0xffCF2AA1))
      // ),
      child: DropdownButtonFormField<String>(
          borderRadius: BorderRadius.circular(15),
          value: controller.selectedRoomTypeId.toString(),
          icon: Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: LinearGradient(
                    colors: [Colors.yellow.shade200, Colors.yellow.shade700])),
            child: const Icon(
              Icons.arrow_drop_down,
            ),
          ),
          decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(horizontal: 7),
              enabledBorder: _outlinedBorder(),
              focusedBorder: _outlinedBorder(),
              fillColor: Colors.white,
              filled: true),
          items: controller.allRoomTypes
              .map(
                (item) => DropdownMenuItem<String>(
                  value: item.id!.toString(),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Image.asset("assets/images/type.png"),
                      const SizedBox(
                        width: 5,
                      ),
                      Get.locale == const Locale('ar')
                          ? Text(
                              item.nameAr!.toString(),
                              textScaleFactor: 0.8,
                              style: const TextStyle(
                                fontSize: 14,
                              ),
                            )
                          : Text(
                              item.nameEn!.toString(),
                              textScaleFactor: 0.8,
                              style: const TextStyle(
                                fontSize: 14,
                              ),
                            ),
                    ],
                  ),
                ),
              )
              .toList(),
          onChanged: (value) {
            controller.selectRoomType(value);
            if (controller.homeController.selectedTab.value == 1) {
              controller.pageNumber.value = 1;
              controller.isLoadingLiveRooms = true;
              controller.liveRooms.clear();
              controller.getLiveRoomPagination();
            } else if (controller.homeController.selectedTab.value == 2) {
              controller.fetchFollowingRooms();
              controller.countries = controller.appController.allCountries;
            }
          }),
    );
  }

  _titleText() {
    return FittedBox(
      child: Text(
        'choose type'.tr,
        style: const TextStyle(
            color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13),
      ),
    );
  }
}

class AppBarCustomButton extends StatelessWidget {
  final String txt;
  void Function()? onTap;
  final Color btnColor;

  AppBarCustomButton({required this.txt, required this.btnColor, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        width: 60,
        height: 30,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            color: btnColor, borderRadius: BorderRadius.circular(15)),
        child: Text(
          txt,
          style: const TextStyle(
              color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
