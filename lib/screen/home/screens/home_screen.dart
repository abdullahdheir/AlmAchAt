import 'package:alma_chat/screen/home/controller/home_controller.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../widgets/management_room.dart';
import '../widgets/custem_button.dart';
import '../widgets/home_appBar.dart';
import '../widgets/room_type.dart';

class HomeScreen extends GetView<HomeController> {
  HomeScreen({Key? key}) : super(key: key);
  final partyController = Get.find<PartyController>();
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: homeAppBar(context, controller.appController.user!),
          extendBody: true,
          backgroundColor: Color.fromRGBO(249, 164, 216, 1),
          body: Column(

            children: [
                const SizedBox(
                  height: 20,
                ),
               const  RoomTypeWidget(),
              const SizedBox(
                  height: 20,
                ),
              if (partyController.adminRoomIndex.value != -1) ...[
                ManagementRoom(
                  idx: partyController.adminRoomIndex.value,
                ),
                const SizedBox(
                  height: 20,
                ),
              ],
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

                          controller.btnColorSelect(0);
                          controller.tabController.index = 0;
                        },
                       
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      CustomButton(
                        index: 1,
                        txt: 'following'.tr,
                        onTap: () {
                          //Get.to(()=>const Follow());

                          controller.btnColorSelect(1);
                          controller.tabController.index = 1;
                        },
                       
                      ),
                    ],
                  );
                },
              ),
              SizedBox(height: 20,),
              Container(
                height: 145,
                child: TabBarView(
                  physics: const NeverScrollableScrollPhysics(),
                  controller: controller.tabController,
                  children: controller.tabPages,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
