import 'package:alma_chat/screen/home/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widgets/home_appBar.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: homeAppBar(context, controller.appController.user!),
          extendBody: true,
          backgroundColor: Color.fromARGB(255, 232, 118, 186),
          body: TabBarView(
            physics: const NeverScrollableScrollPhysics(),
            controller: controller.tabController,
            children: controller.tabPages,
          ),
        ),
      ),
    );
  }
}
