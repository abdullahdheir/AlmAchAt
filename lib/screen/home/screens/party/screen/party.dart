import 'package:alma_chat/Service/Config/theme.dart';
import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';

import 'package:alma_chat/widgets/party_grid_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../../../widgets/management_room.dart';

class Party extends GetView<PartyController> {
  const Party({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        height: controller.gridHight.value,
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: controller.isLoadingLiveRoom
              ? Center(
                  child: CircularProgressIndicator(
                    color: pink,
                  ),
                )
              : controller.liveRooms.isEmpty
                  ? Center(
                      child: Text(
                        'no live rooms'.tr,
                        style: text_style_page_title_black,
                      ),
                    )
                  : SingleChildScrollView(
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      // controller: controller.followingController,
                      padding: EdgeInsets.zero,
                      itemCount: controller.liveRooms.length,
                      itemBuilder: (context, index) {
                        return PartyGridCard(
                          key: UniqueKey(),
                          idx: index,
                        );
                      },
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        childAspectRatio: 4 / 3,
                        crossAxisCount: 2,
                        crossAxisSpacing: 4,
                        mainAxisSpacing: 4,
                      ),
                      // children: _getItems(),
                    ),
                  ),
        ),
      ),
    );
  }

  _getItems() {
    List<Widget> list = [];
    for (int i = 1; i < controller.liveRooms.length; i++) {
      int count = 1;
      // if (i == 0) count = 2;
      list.add(PartyGridCard(
        key: UniqueKey(),
        idx: i,
      ));
    }
    return list;
  }
}
