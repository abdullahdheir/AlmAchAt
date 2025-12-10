import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/trophy/controller/trophy_controller.dart';
import 'package:flutter/material.dart' hide SearchController;
import 'package:get/get.dart';

import '../../../Service/Debug/print.dart';
import '../../../app_controller.dart';
import '../../search/controller/search_controller.dart';
import '../../user_profile/profile/binding/visit_profile_binding.dart';
import '../../user_profile/profile/screens/visit_user.dart';
import 'item_details.dart';
import 'noData.dart';

class ListItemView extends GetView<TrophyController> {
  final List list;

  const ListItemView({required this.list, super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        height: MediaQuery.of(context).size.height / 2.4,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
            gradient: linearGradient,
            borderRadius: BorderRadius.circular(19),
            boxShadow: const [
              BoxShadow(
                color: Color.fromRGBO(0, 0, 0, 0.12),
                offset: Offset(0, 4),
                blurRadius: 23,
                spreadRadius: 1,
              ),
            ]),
        child: Column(
          children: [
            Opacity(
              opacity: 0.5,
              child: Container(
                margin: const EdgeInsets.only(top: 10, left: 15, right: 15),
                height: Utils.iphoneSize(31, height: false),
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(241, 136, 161, 1),
                  borderRadius: BorderRadius.circular(11),
                  boxShadow: const [
                    BoxShadow(
                      color: Color.fromRGBO(0, 0, 0, 0.12),
                      offset: Offset(2, 2),
                      blurRadius: 5,
                    )
                  ],
                ),
                child: Center(
                  child: Text(
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                      ),
                      controller.selectedTab.value == 2
                          ? 'الغرف في هذه القائمة'
                          : 'الأشخاص في هذه القائمة'),
                ),
              ),
            ),
            list.isNotEmpty
                ? Expanded(
                    child: ListView.builder(
                      scrollDirection: Axis.vertical,
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      itemCount: list.length,
                      itemBuilder: (context, index) {
                        return controller.selectedTab.value == 2
                            ? ItemDetails(
                                rank: index + 1,
                                name: list[index].name,
                                uid: list[index].uID,
                                profileImg: list[index].image,
                                diamonds: list[index].totalDiamonds,
                                onPressed: () {
                                  log('go to room');
                                  SearchPageController searchController =
                                  SearchPageController();
                                  searchController.searchRoomById(
                                      list[index]?.uID?.toString() ?? '0');
                                },
                              )
                            : ItemDetails(
                                rank: index + 1,
                                name:
                                    '${list[index].firstName} ${list[index].lastName}',
                                uid: list[index].uID,
                                profileImg: list[index].profileImage ?? '',
                                frame: '',
                                level: list[index].normalLevelId ?? 1,
                                vipNUmber: list[index]?.vip?.priority ?? 0,
                                diamonds: list[index].totalDiamonds,
                                onPressed: () {
                                  log('visit user');
                                  AppController appController =
                                      Get.find<AppController>();
                                  if (appController.user?.id !=
                                      list[index]?.id) {
                                    // Get.offNamed(AppRoute.VisitUser, arguments: userItems?[index]?.id);
                                    Get.off(() => const VisitUser(),
                                        binding: VisitProfileBinding(),
                                        arguments: list[index]?.id);
                                  }
                                },
                              );
                      },
                    ),
                  )
                : noData(
                    message: controller.selectedTab.value == 2
                        ? 'لا يوجد غرف حتى الآن'
                        : 'لا يوجد مستخدمين حتى الآن'),
          ],
        ),
      ),
    );
  }
}

LinearGradient linearGradient = const LinearGradient(colors: [
  Color.fromRGBO(255, 255, 255, 0.4),
  Color.fromRGBO(224, 224, 224, 0.4),
], begin: Alignment.topLeft, end: Alignment.bottomRight);
