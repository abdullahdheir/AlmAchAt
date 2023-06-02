// ignore_for_file: prefer_const_constructors

import 'package:alma_chat/Model/message_text.dart';
import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/screen/room/widgets/room_app_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:marquee/marquee.dart';

import '../../../Model/user.dart';
import '../widgets/comment_view.dart';
import '../widgets/exit_room.dart';
import '../widgets/gif_entrance_screen.dart';
import '../widgets/gif_gifts_screen.dart';
import '../widgets/gift_banner.dart';
import '../widgets/level_up_gif.dart';
import '../widgets/mic_seat.dart';
import '../widgets/mic_settings_drop_down.dart';
import '../widgets/room_bottem_bar.dart';
import '../widgets/show_members.dart';

//^ room screen

class RoomChatView extends StatefulWidget {
  const RoomChatView({Key? key}) : super(key: key);

  @override
  State<RoomChatView> createState() => _RoomChatViewState();
}

class _RoomChatViewState extends State<RoomChatView> {
  late final RoomChatController controller;
  late final ScrollController scrollController;
  late final AppController appController;

  @override
  void initState() {
    try {
      controller = Get.find<RoomChatController>();
      appController = Get.find<AppController>();
      scrollController =
          ScrollController(initialScrollOffset: controller.lastScrollPostion);
      controller.messages.listen((p0) {
        if ((scrollController.hasClients && appController.activeRoom) ||
            (scrollController.hasClients &&
                (scrollController.position.atEdge ||
                    (scrollController.offset <
                            scrollController.position.maxScrollExtent &&
                        scrollController.offset >
                            scrollController.position.maxScrollExtent -
                                200)))) {
          SchedulerBinding.instance.addPostFrameCallback((_) {
            Utils.maxScrollController(scrollController);
          });
        }
      });
      scrollController.addListener(() {
        if (scrollController.hasClients) {
          controller.lastScrollPostion = scrollController.offset;
        }
      });
    } catch (e) {}
    super.initState();
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (controller.showEmoji.value) {
          controller.showEmoji.value = false;
          return false;
        } else if (controller.showEditBox) {
          log('hidding edit box');
          controller.hideBottomBox(context);
          return false;
        } else {
          Get.dialog(exitRoom(controller.room.value, true));
          return true;
        }
      },
      child: GestureDetector(
        onTap: () {
          if (controller.showEditBox) {
            controller.hideBottomBox(context);
          }
        },
        child: GetBuilder<RoomChatController>(
          builder: (RoomChatController controller) => Obx(
            () => Stack(
              children: [
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Container(
                    decoration: BoxDecoration(
                        image: controller.room.value!.bgImage != null
                            ? DecorationImage(
                                image: NetworkImage(
                                    controller.room.value!.bgImage!),
                                fit: BoxFit.cover,
                                opacity: 0.5)
                            : const DecorationImage(
                                image: AssetImage(
                                    'assets/rooms/default_background.png'),
                                fit: BoxFit.cover,
                                opacity: 0.5)),
                    child: Scaffold(
                      resizeToAvoidBottomInset: true,
                      // floatingActionButtonLocation:
                      //     FloatingActionButtonLocation.endFloat,
                      // floatingActionButton:
                      //     MediaQuery.of(context).viewInsets.bottom == 0
                      //         ? GestureDetector(
                      //             onTap: () {
                      //               controller.disabledGifs.value =
                      //                   !controller.disabledGifs.value;
                      //               controller.update();
                      //             },
                      //             child: Container(
                      //                 margin: const EdgeInsets.only(bottom: 70),
                      //                 height: 40,
                      //                 width: 40,
                      //                 decoration: BoxDecoration(
                      //                     shape: BoxShape.circle,
                      //                     color: Colors.black45,
                      //                     border: Border.all(
                      //                         width: 1,
                      //                         color:
                      //                             controller.disabledGifs.value
                      //                                 ? Colors.white
                      //                                 : Colors.white30)),
                      //                 child: Center(
                      //                     child: Icon(
                      //                   FontAwesomeIcons.wandMagicSparkles,
                      //                   color: Colors.white,
                      //                   size: 18,
                      //                 ))),
                      //           )
                      //         : const SizedBox(),
                      backgroundColor: Colors.transparent,
                      appBar: const PreferredSize(
                          preferredSize: Size.fromHeight(120),
                          child: RoomAppBar(
                            dummy: false,
                          )),
                      body: controller.isBlocked.value
                          ? (Center(
                              child: Text(
                                  style: text_style_vsmall,
                                  'Blocked From this room'.tr),
                            ))
                          : SizedBox(
                              height: MediaQuery.of(context).size.height,
                              child: Stack(
                                children: [
                                  // Positioned(
                                  //     left: 0,
                                  //     top: 35,
                                  //     child: GestureDetector(
                                  //       onTap: () {
                                  //         //^ show memebers in chat
                                  //      //  showMembers(context, controller);
                                  //       },
                                  //       child: Container(
                                  //         padding: const EdgeInsets.symmetric(
                                  //             horizontal: 5, vertical: 5),
                                  //         decoration: BoxDecoration(
                                  //             color:
                                  //                 Colors.black.withOpacity(0.7),
                                  //             borderRadius:
                                  //                 const BorderRadius.only(
                                  //                     topRight:
                                  //                         Radius.circular(30),
                                  //                     bottomRight:
                                  //                         Radius.circular(30)),
                                  //             border: Border.all(
                                  //                 width: 1,
                                  //                 color: Colors.white)),
                                  //         child: Row(children: [
                                  //           const SizedBox(
                                  //             width: 5,
                                  //           ),
                                  //           Text(
                                  //               '${controller.room.value?.members?.length}',
                                  //               style: const TextStyle(
                                  //                   color: Colors.white)),
                                  //           const SizedBox(
                                  //             width: 5,
                                  //           ),
                                  //           const Icon(
                                  //             CupertinoIcons.person_2,
                                  //             color: Colors.white,
                                  //             size: 15,
                                  //           ),
                                  //         ]),
                                  //       ),
                                  //     )),
                                  Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        if (!controller.showEditBox)
                                          SizedBox(
                                            height: Utils.iphoneSize(110,
                                                height: true),
                                            width: Utils.iphoneSize(110,
                                                height: false),
                                            child: _micSeat(context, 0),
                                          ),
                                        if (!controller.showEditBox)
                                        GridView.builder(
                                              physics:
                                                  const NeverScrollableScrollPhysics(),
                                              shrinkWrap: true,
                                              itemCount:
                                                  controller.room.value?.mics ??
                                                      0,
                                              padding: controller
                                                          .room.value?.mics ==
                                                      8
                                                  ? const EdgeInsets.symmetric(
                                                      horizontal: 5,
                                                      vertical: 0)
                                                  : EdgeInsets.symmetric(
                                                      horizontal:
                                                          Get.width / 10,
                                                      vertical: 0),
                                              gridDelegate: controller
                                                          .room.value?.mics ==
                                                      8
                                                  ? const SliverGridDelegateWithFixedCrossAxisCount(
                                                      crossAxisCount: 4,
                                                      childAspectRatio: 1.0,
                                                    )
                                                  : const SliverGridDelegateWithFixedCrossAxisCount(
                                                      crossAxisCount: 2,
                                                      childAspectRatio: 1.6,
                                                    ),
                                              itemBuilder: (context, index) {
                                                return _micSeat(
                                                    context, index + 1);
                                              }),
                                        _clearButton(),
                                        Expanded(
                                            //^ room chat event
                                            child: ListView.builder(
                                                controller: scrollController,
                                                scrollDirection: Axis.vertical,
                                                shrinkWrap: true,
                                                itemCount:
                                                    controller.messages.length,
                                                itemBuilder: (context, index) {
                                                  scrollController;
                                                  MessageText? message =
                                                      controller
                                                          .messages[index];
                                                  return Row(children: [
                                                    RoomComment(
                                                        message,
                                                        index > 0
                                                            ? controller
                                                                .messages[
                                                                    index - 1]
                                                                ?.sender
                                                                ?.uID
                                                            : -1),
                                                  ]);
                                                })),
                                        RoomBottomBar(
                                            dummy: false,
                                            onTap: () {
                                              SchedulerBinding.instance
                                                  .addPostFrameCallback((_) {
                                                Utils.maxScrollController(
                                                    scrollController);
                                              });
                                            }),
                                      ]),
                                ],
                              ),
                            ),
                    ),
                  ),
                ),
                //_clearButton(),
                if (!controller.disabledGifs.value) ...[
                  GifGiftsScreen(),
                  GifEntranceScreen(),
                  if (controller.showLevelUp) const LevelUpGif()
                ],
                GiftBanner(),
              ],
            ),
          ),
        ),
      ),
    );
  }
_micSeat(context, index) {
    User? user = controller.getUserByUid(uid: controller.mics[index].userUid);

    return GestureDetector(
      onTap: () async {
        if (controller.allMacTap) {
          controller.allMacTap = false;
          if (!(controller.mics[index].isLockedFromOwner ?? false)) {
            if (controller.mics[index].userUid == null) {
              controller.jumpOnMic(micIndex: index);
            } else {
              controller.checkSelfJumpOnMicsView(micIndex: index);
            }
          } else {
            Utils.showToast('locked mic'.tr);
          }
          await Future.delayed(
            Duration(seconds: 1),
            () => controller.allMacTap = true,
          );
        }
      },
      onTapDown: (TapDownDetails details) {
        controller.tapDownPosition.value = details.globalPosition;
        controller.tapDownPosition.refresh();
      },
      onLongPress: () {
        micSettingDropDown(
            controller: controller,
            index: index,
            context: context,
            tapDownPosition: controller.tapDownPosition.value);
      },
      child: Obx(() => controller.chkFreeMic(index)
          ? MicSeat(
              height: Utils.mySize(context, 80, height: true),
              width: Utils.mySize(context, 80, height: false),
            ).freeMic(
              number: index,
              ifLocked: controller.mics[index].isLockedFromOwner ?? false)
          : Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                if (controller.mics[index].userUid != null)
                  Obx(() => 
                    SizedBox(
                      child: !(controller.mics[index].isLockedFromOwner ?? false)
                          ? MicSeat(
                              speaking: controller.mics[index].speaking,
                              muted: controller.mics[index].muted,
                              height: Utils.mySize(context, 80, height: true),
                              width: Utils.mySize(context, 80, height: false),
                              user: user)
                          : MicSeat(
                              height: Utils.mySize(context, 100, height: true),
                              width: Utils.mySize(context, 100, height: false),
                            ).freeMic(
                              number: index,
                              ifLocked:
                                  controller.mics[index].isLockedFromOwner ??
                                      false),
                    ),
                  ),
                const SizedBox(
                  height: 5,
                ),
                if (controller.mics[index].userUid != null)
                  Expanded(
                    child: Marquee(
                      blankSpace: 20,
                      text: controller
                          .getFullNameByUid(controller.mics[index].userUid),
                      style: text_style_vsmall,
                      scrollAxis: Axis.horizontal,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      velocity: 10.0,
                      pauseAfterRound: const Duration(seconds: 2),
                      startPadding: 10.0,
                      accelerationDuration: const Duration(milliseconds: 100),
                      accelerationCurve: Curves.linear,
                      decelerationDuration: const Duration(milliseconds: 500),
                      decelerationCurve: Curves.easeOut,
                    ),
                  ),
              ],
            )),
    );
  }
_clearButton() {
  return controller.showEditBox
      ? const SizedBox()
      : Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
        InkWell(onTap: (){
          controller.messages.clear();

        }, child: Container(
          margin: EdgeInsets.only(bottom: 10),
          child: Image.asset('assets/rooms/delete_icon.gif',
                    width: 30,
                    height:30 ,
          ),
        )
        ),
        Text('Comments wall'.tr,
          style: TextStyle(
              color: Colors.white,
              fontSize: 14
          ),),
        SizedBox(width: 9,),
        Container(
          width: 150,
          child: Divider(
            color: Colors.white,
            thickness: 1,
            height:1,
          ),
        ),
        IconButton(onPressed: (){

        }, icon: Icon(
          Icons.arrow_downward,
          size: 18,
          color: Colors.white,
        ),
        ),
    ],
  ),
      ) ;
}

  // _clearButton() {
  //   return controller.showEditBox
  //       ? const SizedBox()
  //       : Positioned(
  //           bottom: 250,
  //           left: 0,
  //           child: GestureDetector(
  //             onTap: () {
  //               controller.messages.clear();
  //             },
  //             child: Material(
  //               elevation: 0,
  //               color: Colors.transparent,
  //               child: Container(
  //                   padding:
  //                       const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
  //                   decoration: BoxDecoration(
  //                       border: Border.all(width: 1, color: Colors.white54),
  //                       borderRadius: BorderRadius.only(
  //                           bottomRight: Radius.circular(35),
  //                           topRight: Radius.circular(35))),
  //                   child: Text(
  //                     'clear messages'.tr,
  //                     style: const TextStyle(color: Colors.white),
  //                   )),
  //             ),
  //           ));
  // }
}
