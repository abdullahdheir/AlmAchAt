
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/user.dart';
import '../../../Service/util.dart';
import '../../../widgets/room_sub_content.dart';
import '../../settings/widgets/black_list_item.dart';
import '../../store/widgets/app_bar.dart';
import '../../wallet/style.dart';
import '../controller/room_chat_controller.dart';
import '../controller/user_list_controller.dart';

class RoomBlackListScreen extends GetView<UserListController> {
   RoomBlackListScreen({Key? key}) : super(key: key);
 RoomChatController roomChatController = Get.find<RoomChatController>();
  @override
  Widget build(BuildContext context) {
return Scaffold(
    backgroundColor: const Color(0xff310B4F),
  appBar: const PreferredSize(
    preferredSize: Size.fromHeight(
      200,
    ),
    child: AppBarWidget(),
  ),
    body: RommContectPage(
    hight: 600,
    childToRight: 15,
    childToTop: MediaQuery.of(context).size.height/3,
    lable: "قائمة الحظر",
    useRoomImage: true,
    imgPath:"",
        child: Obx(
          () => controller.loadingBlocked.value
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : Column(
                    children: [
                      Center(child: Text(roomChatController.room.value!.name??"",style: const TextStyle(color: Colors.white),)),
                       const SizedBox(height: 10,),
                       Center(child: Text("::::::::::::::: ID ROOM :${roomChatController.room.value!.id} ::::::::::::",style: const TextStyle(color: Color(0xffE371BC)),)),
                  const SizedBox(height: 15,),
                  controller.blockedList.isNotEmpty
                  ?     Container(
                        height: 300,
                        child: GridView.builder(
                          padding: EdgeInsets.all(5),
                                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    crossAxisSpacing: 10,
                                    mainAxisSpacing: 10,
                                    childAspectRatio: 4/5
                                  ),
                                  itemCount: controller.blockedList.length,
                                  itemBuilder: (context, index) {
                                    return BlackListTile(
                                      user: controller.blockedList[index] ?? User(),
                                      unBlockFunction: controller.unBlockUser,
                                    );
                                  },
                                ),
                      ):  Center(
                  child: Text(
                    'no blocked users'.tr,
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                      const SizedBox(height: 30,),
                  if(   controller.blockedList.isNotEmpty)    InkWell(
                        onTap: () {
                          controller.unBlockAllUser();
                        },
                        child: Container(
                          width: 300,
                          decoration: BoxDecoration(
                            color: Color(0xff763A6C),
                            borderRadius: BorderRadius.circular(15)
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                          child:  const Center(child: Text("ازالة الجميع من القائمة",style: TextStyle(color: Colors.white),)),
                        ),
                      )
                    ],
                  )

             
        ),
      ),
    );
  }

  _widgetWithPadding(Widget child) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 8,
      ),
      child: child,
    );
  }
}
