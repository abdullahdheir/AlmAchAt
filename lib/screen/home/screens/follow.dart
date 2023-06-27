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
      () => Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height - 345,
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
            // : SingleChildScrollView(
            //     // scrollDirection: Axis.vertical,
            //     child: ,
            //   ),
          ),
        ],
      ),
    );
  }

  _listFollowCards() {
    return ListView.builder(
      // physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      // controller: controller.followingController,
      padding: EdgeInsets.zero,
      itemCount: controller.followingRooms.length,
      itemBuilder: (BuildContext context, index) {
        return InkWell(
            key: UniqueKey(),
            onTap: () {
              log('join to room ');
              log(controller.followingRooms[index]?.toJson());
              controller.joinToRoom(room: controller.followingRooms[index]);
            },
            child: FollowCard(
              room: controller.followingRooms[index],
            ));
      },
    );
  }
}
