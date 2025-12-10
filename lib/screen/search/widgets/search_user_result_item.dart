import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/screen/search/controller/search_controller.dart';
import 'package:flutter/material.dart' hide SearchController;
import 'package:get/get.dart';

import '../../../Model/user.dart';
import '../../../Service/Debug/print.dart';
import '../../../Service/util.dart';
import '../../../widgets/profile_online_flag.dart';

class SearchUserResultItem extends GetView<SearchPageController> {
  final User? user;

  const SearchUserResultItem({required this.user, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 12.0, right: 12.0, bottom: 12.0),
      child: Container(
        width: Get.width,
        height: Get.height / 9,
        decoration: BoxDecoration(
          color: const Color(0XFFD9D9D9),
          borderRadius: BorderRadius.circular(21),
        ),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    log('get profile');
                    AppController appCont = Get.find<AppController>();
                    if (user?.id != appCont.user?.id) {
                      Get.toNamed(AppRoute.VisitUser, arguments: user?.id);
                    }
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(
                        height: Utils.iphoneSize(70, height: false),
                        width: Utils.iphoneSize(70, height: false),
                        child: ProfileOnlineFlag(user: user),
                      ),
                      SizedBox(
                        width: Utils.iphoneSize(10, height: false),
                      ),
                      Expanded(
                        child: SizedBox(
                          width: Get.width / 3,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: FittedBox(
                                      child: Text(
                                        '${user?.firstName} ${user?.lastName}',
                                        textAlign: TextAlign.start,
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          color: Color(0XFF696969),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'iD :${user?.uID}',
                                textAlign: TextAlign.end,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: const TextStyle(
                                    fontSize: 15,
                                    color: Color(0XFF696969),
                                    fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: Get.width / 6,
                child: Row(
                  children: [
                    controller.room.value?.id != null
                        ? PopupMenuButton(itemBuilder: (context) {
                            return [
                              PopupMenuItem(
                                child: Text('go to room'.tr),
                                onTap: () async {
                                  await Get.closeCurrentSnackbar();
                                  controller.searchRoomById(
                                      controller.room.value!.uID.toString());
                                },
                              )
                            ];
                          })
                        : const SizedBox(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
