import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../Model/user.dart';
import '../../../../Service/util.dart';

class ChatAppBar extends StatelessWidget {
  final User user;

  const ChatAppBar({required this.user, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: MediaQuery.of(context).size.height / 8.4,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(217, 217, 217, 1),
            offset: Offset(0, 1),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: Get.height / 25,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const SizedBox(
                    width: 5,
                  ),
                  InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: Image.asset(
                      'assets/images/Refund_Forward.png',
                      width: Get.width / 14,
                      height: Get.width / 14,
                    ),
                  ),
                  Container(
                    // width: Get.width / 7,
                    // height: Get.width / 7,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    child: CircleAvatar(
                      radius: Utils.iphoneSize(20, height: false),
                      backgroundImage: MyImage(
                        path: user.profileImage,
                      ).myImageProvider(),
                    ),
                  ),
                  SizedBox(
                    width: Get.width / 3,
                    height: MediaQuery.of(context).size.height / 24,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            Utils.fullName(user: user),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Color(
                                0XFF696969,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          user.status == 'online'
                              ? 'active now'.tr
                              : 'offline'.tr,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(
                              0XFF696969,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                width: Get.width / 2.5,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'ID:${user.uID}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(
                          0XFF696969,
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 5,
                    ),
                    InkWell(
                      onTap: () async {
                        await Clipboard.setData(
                            ClipboardData(text: user.uID.toString()));
                      },
                      child: Utils.copyId(
                          child: Opacity(
                            opacity: 0.4,
                            child: Image.asset(
                              'assets/images/نسخ.png',
                              width: 20,
                              height: 20,
                            ),
                          ),
                          text: '${user.uID}'),
                    ),
                    const SizedBox(
                      width: 5,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
