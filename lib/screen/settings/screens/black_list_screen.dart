import 'package:alma_chat/screen/settings/controller/settings_controller.dart';
import 'package:alma_chat/screen/settings/widgets/black_list_item.dart';
import 'package:alma_chat/screen/store/widgets/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/user.dart';

class BlackListScreen extends GetView<SettingsController> {
  const BlackListScreen({Key? key}) : super(key: key);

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
              : controller.blockedUsers.isNotEmpty
                  ? ListView.separated(
                      itemCount: controller.blockedUsers.length,
                      itemBuilder: (context, index) {
                        return BlackListTile(
                          user: controller.blockedUsers[index] ?? User(),
                          unBlockFunction: controller.unblockUser,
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
