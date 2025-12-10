import 'dart:async';

import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/room/widgets/room_app_bar.dart';
import 'package:alma_chat/screen/room/widgets/room_bottem_bar.dart';
import 'package:alma_chat/widgets/emojis.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../room/widgets/mic_seat.dart';
import '../../room/widgets/room_middle_screen.dart';

class DummyRoom extends StatefulWidget {
  final String? bgImage;
  final String? entrance;

  const DummyRoom({this.bgImage, this.entrance, super.key});

  @override
  State<DummyRoom> createState() => _DummyRoomState();
}

class _DummyRoomState extends State<DummyRoom> {
  int duration = 0;

  @override
  void initState() {
    Timer(const Duration(seconds: 2), () {
      setState(() {
        duration = 2;
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
            image: MyImage(
              path: widget.bgImage,
              defaultPath: 'assets/rooms/default_background.jpg',
            ).myImageProvider(),
            fit: BoxFit.cover,
            opacity: 0.9),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: PreferredSize(
            preferredSize:
                Size.fromHeight(MediaQuery.of(context).size.height / 6),
            child: const RoomAppBar(
              dummy: true,
            )),
        body: Stack(
          children: [
            SingleChildScrollView(
              // physics: const NeverScrollableScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.only(
                  top: 20,
                  left: 0,
                  right: 0,
                ),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height / 1.28,
                  child: Column(children: [
                    // SizedBox(
                    //   height: Get.height / 9,
                    //   child: _micOwnerDetails(
                    //       context, controller.room.value?.owner,
                    //       ownerOnMic: controller.ownerOnMic.value),
                    // ),
                    // : ,

                    Column(
                      children: [
                        GridView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: 8,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 1),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 4,
                              childAspectRatio: 0.9,
                              crossAxisSpacing: 1,
                              mainAxisSpacing: 5,
                            ),
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {},
                                child: Column(
                                  children: [
                                    // SizedBox(
                                    //   height: 1,
                                    //   width: 1,
                                    //   child: RTCVideoView(controller
                                    //       .mics[index].renderer),
                                    // ),
                                    Expanded(
                                      flex: 1,
                                      child: MicSeat(
                                        
                                        userUid: null,
                                        height: Utils.mySize(context, 80,
                                            height: true),
                                        width: Utils.mySize(context, 80,
                                            height: false),
                                      ).freeMic(number: -1, ifLocked: false),
                                    ),
                                  ],
                                ),
                              );
                            }),
                      ],
                    ),

                    const RoomMiddleScreen(
                      dummy: true,
                    ),
                    Expanded(
                        child: Container(
                      height: Get.height,
                    )),
                    SizedBox(
                      height: Get.height / 13,
                      child: RoomBottomBar(
                        dummy: true,
                      ),
                    ),
                    buildEmojis(true, TextEditingController()),
                  ]),
                ),
              ),
            ),
            Visibility(
              visible: widget.entrance != null && duration == 0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Opacity(
                  opacity: 0.8,
                  child: Center(
                    child: Container(
                      margin: EdgeInsets.only(
                        top: Utils.iphoneSize(130, height: true),
                      ),
                      color: Colors.transparent,
                      child: MyImage(
                        path: widget.entrance,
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
}
