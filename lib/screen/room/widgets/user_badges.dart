import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import '../../../Service/util.dart';
import '../../../widgets/multi_widget.dart';

//^ badges for level & gendre ... )

class UserBadges extends GetView<RoomChatController> {
  final User? user;
  const UserBadges({super.key, required this.user});

// constraints: const BoxConstraints(
//           maxWidth: 130,
//         ),
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 5),
      constraints: const BoxConstraints(
        maxWidth: 105,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Transform.scale(
          scale: 0.9,
          alignment: Alignment.centerRight,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: 50,
                height: 15,
                child: getLevel(
                  user?.attractionProgress?.currentLevel ?? 1,
                ),
              ),
              if (user?.vip != null)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: SizedBox(
                    width: 40,
                    height: 15,
                    child: getVipLevel(user: user),
                  ),
                ),
              //تم اخفاء ظهور الجنس و العمر اذا اردت الاظهار  الغي التعليق
              // if (user?.gender != null) _gender(),
              if (user?.agency != null) _agency()
            ],
          ),
        ),
      ),
    );
  }

  _gender() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: user?.vip != null ? 0 : 5),
      height: 16,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          gradient: const LinearGradient(colors: [Colors.pink, Colors.blue])),
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            user?.gender == 'male'
                ? const Icon(
                    FontAwesomeIcons.mars,
                    size: 10,
                    color: Colors.white,
                  )
                : const Icon(
                    FontAwesomeIcons.venus,
                    size: 10,
                    color: Colors.white,
                  ),
            const SizedBox(
              width: 5,
            ),
            Text(Utils.birthDateToAge(date: user!.birth),
                style: const TextStyle(color: Colors.white, fontSize: 10))
          ]),
    );
  }

  _agency() {
    return Container(
        width: 50,
        height: 16,
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
        margin: const EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            gradient: LinearGradient(
                colors: [Colors.yellow[900]!, Colors.green[500]!])),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
                child: FittedBox(
                    child: Text(user?.agency?.nameAr ?? '',
                        style: const TextStyle(color: Colors.white)))),
          ],
        ));
  }
}
