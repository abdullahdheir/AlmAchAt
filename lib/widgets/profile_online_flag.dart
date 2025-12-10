import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Model/user.dart';
import '../Service/Config/theme.dart';
import '../Service/util.dart';
import '../app_controller.dart';
import 'multi_widget.dart';
import 'my_image.dart';

class ProfileOnlineFlag extends StatelessWidget {
  final User? user;

  const ProfileOnlineFlag({this.user, super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: SizedBox(
        height: Utils.mySize(context, 70, height: false),
        width: Utils.mySize(context, 70, height: false),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.center,
              child: Container(
                height: Utils.mySize(context, 60, height: true),
                width: Utils.mySize(context, 60, height: false),
                padding: const EdgeInsets.all(2.5),
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.transparent,
                    border: Border.all(width: 1, color: Colors.white)),
                child: Container(
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2)),
                  child: CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white,
                    backgroundImage:
                        MyImage(path: user?.profileImage).myImageProvider(),
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.topRight,
              child: Container(
                height: Utils.mySize(context, 26, height: true),
                width: Utils.mySize(context, 26, height: false),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(color: blue, shape: BoxShape.circle),
                child: Container(
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 1.5),
                      image: DecorationImage(
                        fit: BoxFit.fill,
                        image: MyImage(
                          path: Get.find<AppController>()
                              .getFlagFromOwnerCountryId(user?.countryId),
                          defaultPath: 'assets/images/country/errorFlag.png',
                        ).myImageProvider(),
                      )),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: SizedBox(
                  height: Utils.mySize(context, 22, height: false),
                  width: Utils.mySize(context, 22, height: false),
                  child: onLineUser(onLine: user?.status ?? 'offline')),
            ),
          ],
        ),
      ),
    );
  }
}
