import 'package:alma_chat/screen/room/controller/user_list_controller.dart';
import 'package:alma_chat/widgets/profile_image_with_gif_fram.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/user.dart';

class AdminListItem extends GetView<UserListController> {
  final User user;

  const AdminListItem({required this.user, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          width: 2,
          color: const Color.fromRGBO(120, 17, 83, 1),
        ),
        borderRadius: BorderRadius.circular(
          15,
        ),
      ),
      height: MediaQuery.of(context).size.height / 8,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: Transform.scale(
              scale: 0.8,
              child: ProfileImageWithGifFrame(
                user: user,
                ifEdited: false,
              ),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${user.firstName} ${user.lastName}',
                style: const TextStyle(),
              ),
              const SizedBox(
                height: 4,
              ),
              Text(
                '${user.uID}',
              ),
            ],
          ),
          InkWell(
            onTap: () async {
              await controller.revokeAdmin(userUid: user.uID!);
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/block.png',
                  width: 40,
                  height: 40,
                ),
                // SizedBox(height: 4,),
                Text(
                  'revoke'.tr,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
