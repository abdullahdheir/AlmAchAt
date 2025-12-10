import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../Service/Debug/print.dart';
import '../../../Service/util.dart';
import '../controller/deep_link_shared.dart';

enum ShareType {
  facebook,
  whatsapp,
  message,
  copyLink,
}

class ShareRoom extends GetView<DeepLinkShared> {
  // final Room? room;

  const ShareRoom({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        color: Colors.transparent,
        margin: EdgeInsets.symmetric(
          horizontal: 15,
          vertical: Utils.iphoneSize(222, height: true) + 60,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Card(
              color: Colors.transparent,
              child: Container(
                height: Utils.iphoneSize(222, height: true),
                width: Utils.iphoneSize(387, height: false),
                decoration: BoxDecoration(
                  boxShadow: const [
                    BoxShadow(
                      blurRadius: 3,
                      color: Color.fromRGBO(235, 0, 255, 0.13),
                    )
                  ],
                  borderRadius: BorderRadius.circular(23),
                  gradient: const LinearGradient(colors: [
                    Color.fromRGBO(74, 96, 182, 1),
                    Color.fromRGBO(140, 23, 195, 1),
                  ], begin: Alignment.topCenter, end: Alignment.bottomCenter),
                ),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 33),
                            child: Text(
                                style:
                                    text_style_vvsmall.copyWith(fontSize: 10),
                                'iD R:${controller.room.value.uID}'),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(style: text_style_vvsmall, 'close'.tr),
                              InkWell(
                                onTap: () => Get.back(),
                                child: Padding(
                                  padding:
                                      const EdgeInsets.only(left: 22, right: 6),
                                  child: Container(
                                    height: Utils.iphoneSize(22, height: false),
                                    width: Utils.iphoneSize(22, height: false),
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius:
                                            BorderRadius.circular(100),
                                        image: const DecorationImage(
                                            image: AssetImage(
                                                'assets/rooms/share/close.gif'))),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: FittedBox(
                              child: Text(
                                  style: text_style_medium_not_weighted,
                                  'you can share room using'.tr),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: Utils.iphoneSize(97, height: true),
                            width: Utils.iphoneSize(347, height: false),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(17),
                              color: const Color.fromRGBO(73, 73, 73, 0.3),
                              boxShadow: const [
                                BoxShadow(
                                  offset: Offset(4, 4),
                                  blurRadius: 5,
                                  spreadRadius: 1,
                                  color: Colors.black54,
                                ),
                                BoxShadow(
                                  offset: Offset(20, 20),
                                  blurRadius: 30,
                                  color: Color.fromRGBO(235, 0, 255, 0.13),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                _shareTo(
                                    type: ShareType.copyLink,
                                    name: 'copy link'.tr,
                                    imagePath: 'assets/rooms/share/link.png'),
                                _shareTo(
                                    type: ShareType.message,
                                    name: 'private messages'.tr,
                                    imagePath: 'assets/rooms/share/msg.png'),
                                _shareTo(
                                    type: ShareType.whatsapp,
                                    name: 'whatsapp',
                                    imagePath:
                                        'assets/rooms/share/Whatsapp.png'),
                                _shareTo(
                                    type: ShareType.facebook,
                                    name: 'Facebook',
                                    imagePath:
                                        'assets/rooms/share/Facebook.png'),
                              ],
                            ),
                          ),
                        ],
                      )
                    ]),
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: Container(
                height: Utils.iphoneSize(92, height: false),
                width: Utils.iphoneSize(92, height: false),
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  gradient: borderGradInRoom,
                  borderRadius: BorderRadius.circular(29),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(29),
                    image: DecorationImage(
                        opacity: 0.7,
                        fit: BoxFit.cover,
                        image: MyImage(
                          path: controller.room.value.image,
                          // defaultPath:
                          //     'assets/images/avatars-VZBmfBVVvZAOF2zi-NyxezQ-t500x500.jpg',
                        ).myImageProvider()),
                  ),
                  child: Container(
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        opacity: 0.6,
                        image: AssetImage('assets/rooms/share/share-icon.png'),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _shareTo(
      {required ShareType type,
      required String name,
      required String imagePath}) {
    return InkWell(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: Utils.iphoneSize(50, height: false),
            width: Utils.iphoneSize(50, height: false),
            child: Image.asset(imagePath),
          ),
          Text(style: text_style_vvsmall, name),
        ],
      ),
      onTap: () async {
        String? generatedLinked = await controller.generateDeepLink();
        if (generatedLinked == null) {
          Utils.openSnackBar(
            title: 'error',
            message: 'error in generating link'.tr,
          );
          return;
        }
        log(generatedLinked);
        switch (type) {
          case ShareType.facebook:
            controller.launchSMSUrl(sharedLink: generatedLinked);
            break;
          case ShareType.whatsapp:
            controller.whatsappShare(sharedLink: generatedLinked);
            break;
          case ShareType.message:
            controller.launchSMSUrl(sharedLink: generatedLinked);
            break;
          case ShareType.copyLink:
            Clipboard.setData(ClipboardData(text: generatedLinked));
            Get.back();
            Utils.openSnackBar(
              title: 'copied',
              message: generatedLinked,
            );
            break;
        }
      },
    );
  }
}
