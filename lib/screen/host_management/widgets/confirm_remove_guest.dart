import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/host_management/controllers/hosts_list_controller.dart';
import 'package:alma_chat/widgets/curved_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../Model/user.dart';
import '../style.dart';
import 'profile_image_with_gender.dart';

Widget confirmRemoveGuest(User host) {
  double height = Utils.iphoneSize(266, height: false);
  double width = Utils.iphoneSize(274, height: false);
  return Directionality(
    textDirection: TextDirection.rtl,
    child: Stack(
      children: [
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ProfileImageWithGender(size: 90, user: host),
              ClipPath(
                clipper: ArcClipper(),
                child: Container(
                  height: height,
                  width: width,
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(241, 247, 255, 1),
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(60.0),
                        bottomRight: Radius.circular(60.0)),
                    boxShadow: [
                      BoxShadow(
                        color: Color.fromRGBO(98, 181, 255, 1),
                        blurRadius: 4,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Container(
                    padding: EdgeInsets.only(
                      top: height / 7.65,
                      bottom: height / 14,
                      left: width / 20.4,
                      right: width / 20.4,
                    ),
                    child: Material(
                        color: Colors.transparent,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            FittedBox(
                                child: Text(
                                    style: guestName,
                                    Utils.fullName(user: host))),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                    style: guestName.copyWith(fontSize: 12),
                                    'iD: ${host.uID}'),
                                const SizedBox(
                                  width: 5,
                                ),
                                Utils.copyId(
                                  text: host.uID.toString(),
                                  child: Image(
                                      color: gray,
                                      image: const AssetImage(
                                          'assets/homecats/copy.png')),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: Utils.iphoneSize(10, height: true),
                            ),
                            Text(
                                textAlign: TextAlign.center,
                                style: guestConfirmRemove,
                                'are you sure you want to remove this host'.tr),
                            SizedBox(
                              height: Utils.iphoneSize(10, height: true),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _elevatedButton(Get.context!, false, host),
                                _elevatedButton(
                                  Get.context!,
                                  true,
                                  host,
                                ),
                              ],
                            ),
                            SizedBox(
                              height: Utils.iphoneSize(10, height: true),
                            ),
                          ],
                        )),
                  ),
                ),
              ),
            ],
          ),
        ),
        Align(
          alignment: Alignment.center,
          child: GestureDetector(
            onTap: () {
              Clipboard.setData(ClipboardData(text: host.uID.toString()));
              Utils.openSnackBar(
                  title: 'copied'.tr, message: host.uID.toString());
            },
            child: Material(
              color: Colors.transparent,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // GuestWorking(working: host.ifWork == 1),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

_elevatedButton(BuildContext context, bool ifYes, User host) {
  final controller = Get.find<HostsListController>();
  return Container(
    height: Utils.iphoneSize(29, height: true),
    width: Utils.iphoneSize(98, height: false),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      shape: BoxShape.rectangle,
      color: ifYes
          ? const Color.fromRGBO(2, 154, 72, 1)
          : const Color.fromRGBO(250, 93, 131, 1),
    ),
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
      ),
      onPressed: () async {
        ifYes
            ? {
                Get.back(),
                controller.removeHost(host.uID.toString()),
              }
            : Get.back();
      },
      child: Text(
        ifYes ? 'confirm'.tr : 'go back'.tr,
        style: guestRemoveButton,
      ),
    ),
  );
}
