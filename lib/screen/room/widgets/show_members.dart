import 'package:alma_chat/screen/room/controller/user_list_controller.dart';
import 'package:alma_chat/screen/room/screens/room_black_list.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../widgets/my_image.dart';
import '../../../Service/Config/widgets.dart';
import '../controller/room_chat_controller.dart';
import 'members_list.dart';

showAdminMembers(BuildContext context, RoomChatController chatController) {
  showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.black.withOpacity(0.9),
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15), topRight: Radius.circular(15))),
      context: context,
      builder: (context) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          height: Get.height / 1.4,
          child: Column(
            children: [
              const SizedBox(
                height: 5,
              ),
              Container(
                width: Get.width / 4,
                height: 10,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: Colors.white24),
              ),
              const SizedBox(
                height: 15,
              ),
              Container(
                width: Get.width,
                height: 61,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: const Color(0xffE118A9),
                ),
                child: Center(
                  child: Text(
                    'Admins'.tr,
                    style: const TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Divider(),
              const SizedBox(height: 14),
              Flexible(
                child: MembersList(type: 'admin'),
              ),
            ],
          ),
        );
      });
}

showUserMembers(BuildContext context, RoomChatController chatController) {
  showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.black.withOpacity(0.9),
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15), topRight: Radius.circular(15))),
      context: context,
      builder: (context) {
        return Container(
          height: Get.height / 1.4,
          margin: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(
                height: 5,
              ),
              Container(
                width: Get.width / 4,
                height: 10,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: Colors.white24),
              ),
              const SizedBox(
                height: 15,
              ),
              Container(
                width: Get.width,
                height: 61,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: const Color(0xffE118A9),
                ),
                child: Center(
                  child: Text(
                    'Users'.tr,
                    style: const TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Divider(),
              const SizedBox(height: 14),
              Flexible(
                child: MembersList(type: 'users'),
              ),
            ],
          ),
        );
      });
}

showMembers(BuildContext context, RoomChatController chatController) {
  showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.black.withOpacity(0.9),
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15), topRight: Radius.circular(15))),
      context: context,
      builder: (context) {
        return SizedBox(
          height: Get.height / 1.4,
          child: Column(
            children: [
              const SizedBox(
                height: 5,
              ),
              Container(
                width: Get.width / 4,
                height: 10,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: Colors.white24),
              ),
              const SizedBox(
                height: 15,
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 15, horizontal: 8),
                child: Text('Admins'.tr),
              ),
              Flexible(
                child: MembersList(type: 'admin'),
              ),
            ],
          ),
        );
      });
}

inviteMemberToMic(BuildContext context, int micIndex) {
  showModalBottomSheet(
      backgroundColor: Colors.black.withOpacity(0.9),
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15), topRight: Radius.circular(15))),
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return MembersList(
          micIndex: micIndex,
          shoudInvite: true,
        );
      });
}

class RoomDetalis extends GetView<RoomChatController> {
  const RoomDetalis({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: [
              MyImage(
                width: 50,
                path: controller.room.value?.image,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    '${controller.room.value?.name}',
                    style: text_style_big,
                  ),
                ),
              ),
            ],
          ),
          if (isAdmin())
            ListTile(
              title: Text(
                'block list'.tr,
                style: text_style_big,
              ),
              leading: const Icon(
                Icons.block,
                size: 35,
                color: Colors.red,
              ),
              onTap: () {
                UserListController userListCont =
                    Get.find<UserListController>();
                userListCont.loadingBlocked.value = true;
                userListCont.getBlockedUsers();

                Get.to(() =>  RoomBlackListScreen());
              },
            )
        ],
      ),
    );
  }

  isAdmin() {
    final member = controller.room.value?.members?.firstWhereOrNull(
        (element) => element.id == controller.appController.user?.id);
    print('user role ${member?.role}');
    if (member?.role == 'admin' || member?.role == 'owner') return true;
    return false;
  }
}
