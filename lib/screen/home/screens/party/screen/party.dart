import 'package:alma_chat/Service/Config/theme.dart';
import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';

import 'package:alma_chat/widgets/party_grid_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class Party extends GetView<PartyController> {
  const Party({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(
              height: 30,
            ),
            //const RoomTypeWidget(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              height: MediaQuery.of(context).size.height - 335,
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: controller.isLoadingLiveRoom
                    ? Center(
                        child: CircularProgressIndicator(
                          color: pink,
                        ),
                      )
                    : SmartRefresher(
                        controller: controller.refreshController.value,
                        enablePullUp: true,
                        enablePullDown: true,
                        onLoading: controller.getLiveRoomPagination,
                        onRefresh: () async {
                          controller.pageNumber.value = 1;
                          controller.isLoadingLiveRooms = true;
                          controller.getLiveRoomPagination();
                        },
                        footer: CustomFooter(
                          builder: (context, mode) {
                            return const SizedBox(
                              height: 50,
                            );
                          },
                        ),
                        child: controller.liveRooms.isEmpty
                            ? Center(
                                child: Text(
                                  'no live rooms'.tr,
                                  style: text_style_page_title_black,
                                ),
                              )
                            : Container(
                                margin: const EdgeInsets.only(bottom: 60),
                                child: SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      const SizedBox(
                                        height: 20,
                                      ),
                                      if (controller.adminRoomIndex.value !=
                                          -1 ) ...[
                                        PartyGridCard(
                                          idx: controller.adminRoomIndex.value,
                                          isAdminRoom: true,
                                        ),
                                        const SizedBox(
                                          height: 20,
                                        ),
                                      ],
                                      StaggeredGrid.count(
                                        crossAxisCount: 2,
                                        crossAxisSpacing: 4,
                                        mainAxisSpacing: 4,
                                        children: _getItems(),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _getItems() {
    List<Widget> list = [];
    for (int i = 1; i < controller.liveRooms.length; i++) {
      int count = 1;
      // if (i == 0) count = 2;
      list.add(StaggeredGridTile.count(
        crossAxisCellCount: count,
        mainAxisCellCount: count,
        child: PartyGridCard(
          key: UniqueKey(),
          idx: i,
        ),
      ));
    }
    return list;
  }
}
