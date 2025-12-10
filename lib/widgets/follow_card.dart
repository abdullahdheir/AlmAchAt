import 'package:alma_chat/Model/room.dart';
import 'package:alma_chat/Service/Config/theme.dart';
import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:alma_chat/widgets/multi_widget.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:alma_chat/widgets/profile_online_flag.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class FollowCard extends GetView<PartyController> {
  final Room? room;

  const FollowCard({required this.room, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: InkWell(
            key: UniqueKey(),
        onTap: () {
           
             
              controller.joinToRoom(room: room);
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: Container(
            height: Utils.mySize(context, 125, height: true),
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: grey, width: 5),
                borderRadius: const BorderRadius.all(Radius.circular(15))),
            child: Stack(children: [
              Container(
                height: Utils.mySize(context, 70, height: true),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                    gradient: followCardBGImage,
                    borderRadius: BorderRadius.circular(16),
                    image: DecorationImage(
                      opacity: 0.3,
                      fit: BoxFit.cover,
                      image: MyImage(path: room?.cover).myImageProvider(),
                    )),
              ),
              Positioned(
                  left: 20,
                  top: 10,
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: Row(
                      children: [
                        getOnlineCard(room?.live == 1 ? true : false),
                        SizedBox(
                          width: Utils.mySize(context, 10, height: false),
                        ),
                        getSpecsCard(
                            controller.getRoomTypeNameById(room?.type ?? 1)),
                        SizedBox(
                          width: Utils.mySize(context, 50, height: false),
                        ),
                        SizedBox(
                          width: Utils.mySize(context, 80, height: false),
                          height: Utils.mySize(context, 20, height: true),
                          child: Directionality(
                              textDirection: TextDirection.rtl,
                              child: getCoinW(room?.coins ?? 0.00)),
                        ),
                      ],
                    ),
                  )),
              Positioned(
                left: 20,
                top: 40,
                child: Row(
                  children: [
                    getRoomAvatars('${(room?.mics ?? 0) + 1}', room?.members,
                        room?.activeCount)
                  ],
                ),
              ),
              Positioned(
                right: 15,
                top: 35,
                child: SizedBox(
                  height: Utils.iphoneSize(70, height: false),
                  width: Utils.iphoneSize(70, height: false),
                  child: ProfileOnlineFlag(
                    user: room?.owner,
                  ),
                ),
              ),
              Positioned(
                right: 100,
                bottom: 7,
                child: SizedBox(
                  height: Utils.mySize(context, 35, height: true),
                  width: Utils.mySize(context, 200, height: false),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Flexible(
                        child: FittedBox(
                          child: Text(
                            '${room?.name}',
                            maxLines: 1,
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.black.withOpacity(0.7)),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: Utils.mySize(context, 5, height: true),
                      ),
                      Flexible(
                        child: FittedBox(
                          child: Text(
                            room?.pinnedMessage ?? "اهلا وسهلا",
                            maxLines: 1,
                            style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomLeft,
                child: followOptionButton(roomId: room?.id),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
