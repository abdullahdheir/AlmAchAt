import 'dart:developer';

import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/home/controller/home_controller.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:alma_chat/screen/posts/screen/posts_screen.dart';
import 'package:alma_chat/screen/posts/widgets/post_small_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../../Repository/room_repo.dart';
import '../../../Service/Config/theme.dart';
import '../../../widgets/management_room.dart';
import '../../posts/controller/posts_controller.dart';
import '../../room/controller/gifts_room_controller.dart';
import '../widgets/adds_banner_widget.dart';
import '../widgets/custem_button.dart';
import '../widgets/home_appBar.dart';
import '../widgets/room_type.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final partyController = Get.find<PartyController>();

    print("controller.appController.user!.dailyUserLoginDay");
    final tabList = controller.tabPages;
    final tabController = controller.tabController;

    return Obx(() => Scaffold(
          appBar: homeAppBar(context, controller.appController.user!),
          extendBody: true,
          backgroundColor: Colors.white,
          body: SmartRefresher(
              controller: partyController.refreshController.value,
              enablePullUp: true,
              enablePullDown: true,
              onLoading: partyController.getLiveRoomPagination,
              onRefresh: () async {
                partyController.pageNumber.value = 1;
                partyController.isLoadingLiveRooms = true;
                partyController.getLiveRoomPagination();
              },
              footer: CustomFooter(
                builder: (context, mode) {
                  return const SizedBox(
                    height: 1,
                  );
                },
              ), // controller.isPostsView.value?const PostsScreen() :
              child: Obx(() => controller.isPostsView.value
                  ? PostsScreen()
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 10,
                          ),
                          Obx(() => controller.postsController.isLoading
                              ? const Center(
                                  child: CircularProgressIndicator(),
                                )
                              : SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: controller
                                          .postsController.topPosts.isEmpty
                                      ? const SizedBox()
                                      : Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: controller
                                              .postsController.topPosts
                                              .map((element) =>
                                                  PostSmallCard(post: element))
                                              .toList(),
                                        ),
                                )),
                          const SizedBox(
                            height: 10,
                          ),
                          RoomTypeWidget(),
                          const SizedBox(
                            height: 10,
                          ),
                          Obx(() => partyController.isLoadingLiveRoom
                              ? const SizedBox()
                              : partyController.adminRoomIndex.value != -1
                                  ? const ManagementRoom()
                                  : const SizedBox()),
                          const SizedBox(
                            height: 10,
                          ),
                          GetBuilder<HomeController>(
                            builder: (homeController) {
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CustomButton(
                                    index: 0,
                                    txt: 'live'.tr,
                                    onTap: () {
                                      //Get.to(()=>const Party());
                                      partyController.isLive.value = true;
                                      controller.btnColorSelect(0);
                                      controller.tabController.index = 0;
                                    },
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  CustomButton(
                                    index: 2,
                                    fontSize: 10,
                                    txt: "انضممت اليها".tr,
                                    onTap: () {
                                      //Get.to(()=>const Follow());
                                      Utils.showToast("قريبا سيتم اضافتها");
                                      // controller.btnColorSelect(1);
                                      // controller.tabController.index = 1;
                                    },
                                  ),
                                  CustomButton(
                                    index: 1,
                                    fontSize: 10,
                                    txt: "المتابع لها",
                                    onTap: () {
                                      //Get.to(()=>const Follow());
                                      partyController.isLive.value = false;
                                      controller.btnColorSelect(1);
                                      controller.tabController.index = 1;
                                    },
                                  ),
                                ],
                              );
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          DefaultTabController(
                              length: 2,
                              child: Obx(() {
                                return partyController.gridHight.value == 0
                                    ? Center(
                                        child: CircularProgressIndicator(
                                          color: pink,
                                        ),
                                      )
                                    : Obx(() {
                                        return Container(
                                          margin: EdgeInsets.only(bottom: 10),
                                          height: partyController.isLive.value
                                              ? partyController.gridHight.value
                                              : partyController
                                                  .followingListViewHight.value,
                                          child: TabBarView(
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            controller: tabController,
                                            children: tabList,
                                          ),
                                        );
                                      });
                              })),
                        ],
                      ),
                    ))),
        ));
  }
}
