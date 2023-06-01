import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RoomTypeWidget extends GetView<PartyController> {
  const RoomTypeWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        width: Get.width,
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 10,
           // vertical: 10
        ),

        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10,),
          decoration: BoxDecoration(
              color: const Color(0xffD656BA),
            borderRadius: BorderRadius.circular(30),

                  boxShadow: const [
                    BoxShadow(offset: Offset(0,2),
                        color: Colors.black26,
                        blurRadius: 5)
                  ],

            border: Border.all(color: Colors.white,width: 4)
          ),
          child: Row(
            //mainAxisAlignment: MainAxisAlignment.spaceAround,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              //const SizedBox(width: 2,),
              _titleText(),
              const SizedBox(width: 8,),
              _categories(),
              const SizedBox(width: 20,),
              Row(
                children: [
                  _search(), _notifications()
                ],
              )],
          ),
        ),
      ),
    );
  }

  // _notifications() {
  //   return IconButton(
  //       onPressed: () {
  //         Get.toNamed(
  //           AppRoute.NOTIFICATIONS,
  //         );
  //       },
  //       icon: const Icon(
  //         CupertinoIcons.bell,
  //       ));
  // }
  _notifications() {
    return InkWell(
        onTap: () {
          Get.toNamed(
            AppRoute.NOTIFICATIONS,
          );
        },
        child: Container(
          margin: const EdgeInsets.only(top: 6),
          child: Image.asset('assets/images/notify.png',
          alignment: Alignment.center,
          width: 52,
          height: 52,),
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
        child: Image.asset('assets/images/search.png',
        width: 22,
        height: 22,
        ),);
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
    return  OutlineInputBorder(
        borderSide:const  BorderSide(width: 1, color: Colors.white),
    borderRadius: BorderRadius.circular(11));
  }
  _categories() {
    return SizedBox(
      width: Get.width - 225,
      height: 30,
      child:DropdownButtonFormField<String>(
              borderRadius: BorderRadius.circular(15),
            value: controller.selectedRoomTypeId.toString(),
            
            icon: Container(

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: LinearGradient(
                  colors: [
                    Colors.yellow.shade200,
                    Colors.yellow.shade700
                  ]
                )
              ),
              child: const Icon(
                Icons.arrow_drop_down,

              ),
            ),
            decoration: InputDecoration(contentPadding: const EdgeInsets.symmetric(horizontal: 7),
                enabledBorder: _outlinedBorder(), focusedBorder: _outlinedBorder(),
                fillColor: Colors.white,
                filled: true
            ),
            items: controller.allRoomTypes
                .map(
                  (item) => DropdownMenuItem<String>(

                    value: item.id!.toString(),
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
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
    return  SizedBox(
     // width: Get.width - 180,
      height: 21,

      child: Text('choose type'.tr,
      style: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w600,
        fontSize: 13
      ),),
    );
  }
}
