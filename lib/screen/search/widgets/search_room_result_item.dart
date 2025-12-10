import 'package:alma_chat/Model/room.dart';
import 'package:alma_chat/screen/search/controller/search_controller.dart';
import 'package:flutter/material.dart' hide SearchController;
import 'package:get/get.dart';

import '../../../Service/Debug/print.dart';
import '../../../Service/util.dart';
import '../../../widgets/my_image.dart';
import '../../home/screens/party/controller/party_controller.dart';

class SearchRoomResultItem extends GetView<SearchPageController> {
  final Room? room;

  const SearchRoomResultItem({required this.room, Key? key}) : super(key: key);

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
                    log('go to room');
                    PartyController partyController = Get.find<PartyController>();
                    // Get.find<AppController>().activeRoom = true;
                    partyController.joinToRoom(room: room);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(
                        height: Utils.iphoneSize(70, height: false),
                        width: Utils.iphoneSize(70, height: false),
                        child: _roomImage(imgPath: room?.image),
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
                                        '${room?.name}',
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
                                'iD :${room?.uID}',
                                textAlign: TextAlign.end,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: const TextStyle(fontSize: 15, color: Color(0XFF696969), fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _roomImage({required String? imgPath}) {
    return Container(
        height: Utils.mySize(Get.context!, 60, height: true),
        width: Utils.mySize(Get.context!, 60, height: false),
        padding: const EdgeInsets.all(2.5),
        decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.transparent, border: Border.all(width: 1, color: Colors.white)),
        child: Container(
          decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
          child: CircleAvatar(
            radius: 20,
            backgroundColor: Colors.white,
            backgroundImage: MyImage(path: imgPath).myImageProvider(),
          ),
        ));
  }
}
