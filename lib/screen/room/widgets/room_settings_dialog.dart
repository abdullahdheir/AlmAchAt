import 'package:alma_chat/screen/room/widgets/mices_number_row.dart';
import 'package:alma_chat/screen/room/widgets/room_image.dart';
import 'package:alma_chat/screen/room/widgets/share_room.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import '../../../Repository/room_repo.dart';
import '../../../Service/Router/routes.dart';
import '../../../Service/util.dart';
import '../../../app_controller.dart';
import '../../../widgets/my_image.dart';
import '../../home/screens/party/controller/party_controller.dart';
import '../../user_profile/create room/controller/create_room_controller.dart';
import '../controller/deep_link_shared.dart';
import '../controller/room_chat_controller.dart';
import '../controller/user_list_controller.dart';
import '../screens/room_black_list.dart';
import '../style.dart';

class RoomSettingsDialog extends GetView<CreateRoomController> {
  RoomSettingsDialog({super.key});
  final roomchatcontrol = Get.find<RoomChatController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      margin: EdgeInsets.only(
        left: Utils.mySize(context, 30, height: false),
        right: Utils.mySize(context, 30, height: false),
        bottom: Utils.mySize(context, 120, height: true),
        top: Utils.mySize(context, 120, height: true),
      ),
      child: Card(
        color: Colors.transparent,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              height: Utils.mySize(context, 550, height: true),
              width: Utils.mySize(context, 350, height: false),
              color: Colors.transparent,
            ),
            Container(
              padding: const EdgeInsets.all(20),
              height: Utils.mySize(context, 450, height: true),
              width: Utils.mySize(context, 350, height: false),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(32),
                  gradient: const LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Color(0xff1C0C43),
                        Color(0xff3C0963),
                      ])),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(
                    height: 50,
                  ),
                  Text(
                    '${controller.room.value?.name}',
                    maxLines: 2,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Romm id : ${controller.room.value?.id}',
                    maxLines: 2,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width:.15* MediaQuery.of(context).size.width,
                      ),
                      _custumContianer(
                          label: '${controller.room.value!.coins ?? 0}',
                          img: "assets/images/coin.png"),
                      SizedBox(
                        width:.06* MediaQuery.of(context).size.width,
                      ),
                      Visibility(
                        visible: controller.room.value?.ownerId ==
                            controller.appController.user?.id,
                        child: _iconButton(
                            onPressed: () {
                              // Get.dialog(RoomSettingsDialog());
                              Get.toNamed(AppRoute.ROOM_SETTINGS);
                            },
                            icon: FontAwesomeIcons.gear),
                      ),
                    const SizedBox(height: 10,),
                      _iconButton(
                          onPressed: () {
                            Get.put(DeepLinkShared());
                            Get.dialog(
                              const ShareRoom(),
                            );
                          },
                          icon: FontAwesomeIcons.solidShareFromSquare),const SizedBox(height: 10,),
                            Center(child: _blockButton()),
                    ],
                  ),
                  const SizedBox(height: 5,),
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(32),
                        color:const Color(0xffD9D9D9).withOpacity(0.2)),
                    child: Column(
                      children: [
                        Container(
                           padding:const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(32),
                              color: const Color(0xffD9D9D9).withOpacity(0.6)),
                          child: const Text(
                            'عدد مقاعد الغرفة',
                            maxLines: 2,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 7,),
                        MicsNumberRow()
                      ],
                    ),
                  ),
                  const SizedBox(height: 10,),
                   Text(
                            'confirm changes'.tr,
                            maxLines: 2,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                ],
              ),
            ),
             Align(
                alignment: Alignment.bottomCenter,
                child: buttonsRow(context)),
            Align(
                alignment: Alignment.topCenter,
                child: RoomImage()),
          ],
        ),
      ),
    );
  }
buttonsRow(BuildContext context){
 return Row(
  mainAxisAlignment: MainAxisAlignment.spaceAround,
  children: [
  InkWell(
    onTap: () {
      Get.back();
    },
    child: Container(
                             padding:const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(32),
                                color: const Color(0xffF4A04D)),
                            child:  Text(
                              'cancel'.tr,
                              maxLines: 2,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
  ),
InkWell(
    onTap: ()async {
    controller.updateRoomInfo(context);
                          
    },
    child: Container(
                             padding:const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(32),
                                color: const Color(0xffF4A04D)),
                            child:  Text(
                            'save changes'.tr,
                              maxLines: 2,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
  ),

 ],);

}
  _custumContianer({required String label, required String img}) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: Colors.white),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          Image.asset(img),
        ],
      ),
    );
  }
Widget _blockButton(){
  return GestureDetector(
                onTap: () {
                  UserListController userListCont =
                      Get.find<UserListController>();
                  userListCont.loadingBlocked.value = true;
                  userListCont.getBlockedUsers();
                  Get.to(() =>  RoomBlackListScreen());
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Image.asset(
                      'assets/images/block.png',
                      width: 15,
                    ),
                    Text(
                      'block list'.tr,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                      ),
                    )
                  ],
                ),
              );
}
  _iconButton({required Function() onPressed, required IconData icon}) {
    return SizedBox(
        width: 30,
        child: IconButton(
            onPressed: onPressed,
            icon: Icon(
              icon,
              color: buttonsColor,
              size: 20,
            )));
  }

  
}
