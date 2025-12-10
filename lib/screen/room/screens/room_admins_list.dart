import 'package:alma_chat/screen/store/widgets/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/user.dart';
import '../controller/user_list_controller.dart';
import '../widgets/admin_list_item.dart';

class RoomAdminsListScreen extends GetView<UserListController> {
  const RoomAdminsListScreen({Key? key}) : super(key: key);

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
          () => controller.loadingAdmins.value
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : controller.adminsList.isNotEmpty
                  ? ListView.separated(
                      itemCount: controller.adminsList.length,
                      itemBuilder: (context, index) {
                        return AdminListItem(
                          user: controller.adminsList[index] ?? User(),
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
                        'no admins users'.tr,
                      ),
                    ),
        ),
      ),
    );
  }
}
