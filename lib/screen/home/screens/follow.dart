import 'package:alma_chat/Service/Config/theme.dart';
import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:alma_chat/widgets/follow_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Follow extends GetView<PartyController> {
  const Follow({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        height: controller.followingListViewHight.value,
        child: controller.isLoadingFollowingRooms
          ? Center(
              child: CircularProgressIndicator(
                color: pink,
              ),
            )
          : controller.followingRooms.isEmpty
              ? Center(
                  child: Text(
                    'no following rooms'.tr,
                    style: text_style_page_title_black,
                  ),
                )
              : _listFollowCards(),
      )
    );
  }

  _listFollowCards() {
    return ListView.builder(
      // physics: const NeverScrollableScrollPhysics(),
       shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
      // controller: controller.followingController,
      padding: EdgeInsets.zero,
      itemCount: controller.followingRooms.length,
      itemBuilder: (BuildContext context, index) {
        return FollowCard(
          room: controller.followingRooms[index],
        );
      },
    );
  }
}
