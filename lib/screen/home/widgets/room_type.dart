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
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [_categories(), _search(), _notifications()],
        ),
      ),
    );
  }

  _notifications() {
    return IconButton(
        onPressed: () {
          Get.toNamed(
            AppRoute.NOTIFICATIONS,
          );
        },
        icon: const Icon(
          CupertinoIcons.bell,
        ));
  }

  _search() {
    return IconButton(
        onPressed: () {
          Get.toNamed(
            AppRoute.SEARCH_RESULTS,
          );
        },
        icon: const Icon(
          CupertinoIcons.search_circle,
        ));
  }

  _outlinedBorder() {
    return const OutlineInputBorder(borderSide: BorderSide(width: 1, color: Colors.pink));
  }

  _categories() {
    return SizedBox(
      width: Get.width - 150,
      height: 35,
      child: DropdownButtonFormField<String>(
          value: controller.selectedRoomTypeId.toString(),
          decoration: InputDecoration(contentPadding: const EdgeInsets.symmetric(horizontal: 5), enabledBorder: _outlinedBorder(), focusedBorder: _outlinedBorder()),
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
}
