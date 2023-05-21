import 'package:alma_chat/screen/settings/widgets/black_list_item.dart';
import 'package:alma_chat/screen/store/widgets/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/user.dart';
import '../controller/user_list_controller.dart';

class RoomBlackListScreen extends GetView<UserListController> {
  const RoomBlackListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(
          200,
        ),
        child: AppBarWidget(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(
          8.0,
        ),
        child: Obx(
          () => controller.loadingBlocked.value
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : controller.blockedList.isNotEmpty
                  ? ListView.separated(
                      itemCount: controller.blockedList.length,
                      itemBuilder: (context, index) {
                        return BlackListTile(
                          user: controller.blockedList[index] ?? User(),
                          unBlockFunction: controller.unBlockUser,
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return const SizedBox(
                          height: 5,
                        );
                      },
                    )
                  : Center(
                      child: Text(
                        'no blocked users'.tr,
                      ),
                    ),
        ),
      ),
    );
  }
}
