import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Service/Config/theme.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/room/widgets/user_badges.dart';
import 'package:alma_chat/widgets/profile_image_with_gif_fram.dart';
import 'package:flutter/material.dart';

import '../style.dart';

class VipCartDetails extends StatelessWidget {
  final User user;

  const VipCartDetails({required this.user, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Container(
        width: Utils.iphoneSize(362, height: false),
        height: Utils.iphoneSize(200, height: true),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: cardVipDetails,
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ProfileImageWithGifFrame(
                    width: 30,
                    height: 30,
                    user: user,
                    ifEdited: false,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FittedBox(
                        child: Text(
                          style: userName,
                          Utils.fullName(user: user),
                        ),
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      UserBadges(user: user),
                    ],
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  SizedBox(
                    width: Utils.iphoneSize(100, height: false),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        SizedBox(
                          // width: Utils.iphoneSize(95, height: false),
                          child: Text(style: userName.copyWith(fontSize: 9), 'LEVEL VIP'),
                        ),
                        FittedBox(
                          child: Text(
                            'Vip ${user.vip?.priority ?? 0}',
                            style: userName.copyWith(fontSize: 29),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // SizedBox(
                  //   width: Utils.iphoneSize(100, height: false),
                  //   child: FittedBox(
                  //       child: Text(
                  //           style: userName.copyWith(fontSize: 10),
                  //           'CODE:6584512516548651548')),
                  // ),
                  const Spacer(),
                  Column(
                    children: [
                      FittedBox(
                        child: Text(textAlign: TextAlign.right, style: userName.copyWith(fontSize: 10), 'كيف تحصل عليه؟'),
                      ),
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: FittedBox(
                          child: Text(textAlign: TextAlign.left, style: userName.copyWith(fontSize: 7), 'How do you get it ?'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(
                          width: 3,
                          color: goldColor,
                        )),
                    child: const Image(image: AssetImage('assets/homecats/vip-sim.png')),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
