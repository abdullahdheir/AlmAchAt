// ignore_for_file: prefer_const_constructors

import 'package:alma_chat/Model/message_text.dart';
import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/app_controller.dart';

import 'package:alma_chat/screen/room/controller/music_library_controller.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';

import 'package:alma_chat/screen/room/widgets/room_app_bar.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:marquee/marquee.dart';

import '../../../Model/user.dart';
import '../../../Service/Router/routes.dart';
import '../../../widgets/my_image.dart';
import '../../home/screens/party/controller/party_controller.dart';
import '../../vip/screens/vip_message.dart';
import '../controller/vip_controller.dart';
import '../widgets/comment_view.dart';
import '../widgets/exit_room.dart';
import '../widgets/gif_entrance_screen.dart';
import '../widgets/gif_gifts_screen.dart';
import '../widgets/gift_banner.dart';
import '../widgets/level_up_gif.dart';
import '../widgets/mic_seat.dart';
import '../widgets/mic_settings_drop_down.dart';
import '../widgets/room_bottem_bar.dart';
import 'music_screen.dart';

//^ room screen

class RoomChatView extends StatefulWidget {
  const RoomChatView({Key? key}) : super(key: key);

  @override
  State<RoomChatView> createState() => _RoomChatViewState();
}

class _RoomChatViewState extends State<RoomChatView> {
  RoomChatController controller = Get.find<RoomChatController>();
  // late final ScrollController scrollController;
  AppController appController = Get.find<AppController>();
  final VipController vipController = Get.find<VipController>();
  @override
  void initState() {
    try {
      controller = Get.find<RoomChatController>();
      appController = Get.find<AppController>();
      controller.scrollController =
          ScrollController(initialScrollOffset: controller.lastScrollPostion);
      controller.messages.listen((p0) {
        if (controller.scrollController != null) {
          if ((controller.scrollController!.hasClients &&
                  appController.activeRoom) ||
              (controller.scrollController!.hasClients &&
                  (controller.scrollController!.position.atEdge ||
                      (controller.scrollController!.offset <
                              controller
                                  .scrollController!.position.maxScrollExtent &&
                          controller.scrollController!.offset >
                              controller.scrollController!.position
                                      .maxScrollExtent -
                                  200)))) {
            SchedulerBinding.instance.addPostFrameCallback((_) {
              Utils.maxScrollController(controller.scrollController!);
            });
          }
        }
      });
      controller.scrollController?.addListener(() {
        if ((controller.scrollController?.hasClients) ?? false) {
          controller.lastScrollPostion = controller.scrollController!.offset;
        }
      });
    } catch (e) {}
    super.initState();
  }

  @override
  void dispose() {
    controller.scrollController?.dispose();
    // controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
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
          init: controller,
          builder: (RoomChatController controller) => Stack(
            children: [
              Directionality(
                textDirection: TextDirection.rtl,
                child: Obx(
                  () => Container(
                    decoration: BoxDecoration(
                      image: controller.room.value!.cover != null
                          ? DecorationImage(
                              image:
                                  NetworkImage(controller.room.value!.cover!),
                              fit: BoxFit.cover,
                              opacity: 0.5,
                            )
                          : const DecorationImage(
                              image: AssetImage(
                                  'assets/rooms/default_background.png'),
                              fit: BoxFit.cover,
                              opacity: 0.5),
                    ),
                    child: Scaffold(
                      resizeToAvoidBottomInset: true,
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
                                'Blocked From this room'.tr,
                              ),
                            ))
                          : SizedBox(
                              height: MediaQuery.of(context).size.height,
                              child: Stack(
                                children: [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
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
                                        Obx(
                                          () => GridView.builder(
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
                                                    horizontal: 5, vertical: 0)
                                                : EdgeInsets.symmetric(
                                                    horizontal: Get.width / 10,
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
                                            },
                                          ),
                                        ),
                                      Align(
                                          alignment: Alignment.centerRight,
                                          child: _clearButton()),
                                      Expanded(
                                        //^ room chat event
                                        child: GestureDetector(
                                          onTap: () {
                                            // Handle onTap event for the chat section
                                            SchedulerBinding.instance
                                                .addPostFrameCallback(
                                              (_) {
                                                Utils.maxScrollController(
                                                    controller
                                                        .scrollController!);
                                              },
                                            );
                                          },
                                          child: Obx(
                                            () => controller.hideComments.value
                                                ? SizedBox.shrink()
                                                : ListView.builder(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 10),
                                                    controller: controller
                                                        .scrollController,
                                                    scrollDirection:
                                                        Axis.vertical,
                                                    shrinkWrap: true,
                                                    itemCount: controller
                                                        .messages.length,
                                                    itemBuilder:
                                                        (context, index) {
                                                      // scrollController;
                                                      MessageText? message =
                                                          controller
                                                              .messages[index];
                                                      return Row(
                                                        key: UniqueKey(),
                                                        children: [
                                                          RoomComment(
                                                            message,
                                                            index > 0
                                                                ? controller
                                                                    .messages[
                                                                        index -
                                                                            1]
                                                                    ?.sender
                                                                    ?.uID
                                                                : -1,
                                                          ),
                                                        ],
                                                      );
                                                    },
                                                  ),
                                          ),
                                        ),
                                      ),
                                      RoomBottomBar(
                                        dummy: false,
                                        onTap: () {
                                          SchedulerBinding.instance
                                              .addPostFrameCallback(
                                            (_) {
                                              Utils.maxScrollController(
                                                  controller.scrollController!);
                                            },
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                  // This is the music gif
                                  GetBuilder<MusicLibraryController>(
                                    init: controller.musicLibraryController,
                                    builder: (musicLibraryController) {
                                      return Positioned(
                                        left: 0,
                                        bottom: 220,
                                        child: GestureDetector(
                                          behavior: HitTestBehavior.translucent,
                                          onTap: () {
                                            showMusicMenu();
                                          },
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Container(
                                                    width: 35,
                                                    height: 35,
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                          color:
                                                              Color(0xffDA55B5),
                                                          width: 2),
                                                    ),
                                                    child: Stack(
                                                      children: [
                                                        AnimatedSwitcher(
                                                          duration: Duration(
                                                              milliseconds:
                                                                  300),
                                                          switchInCurve:
                                                              Curves.easeIn,
                                                          switchOutCurve:
                                                              Curves.easeOut,
                                                          transitionBuilder: (child,
                                                                  animation) =>
                                                              FadeTransition(
                                                                  opacity:
                                                                      animation,
                                                                  child: child),
                                                          child: (musicLibraryController
                                                                      .playingNow
                                                                      ?.playing ??
                                                                  false)
                                                              ? Image.asset(
                                                                  'assets/rooms/music/music_gif.gif',
                                                                  key: ValueKey(
                                                                      'music_gif'),
                                                                  width: Utils.mySize(
                                                                      context,
                                                                      50,
                                                                      height:
                                                                          false),
                                                                  height: Utils.mySize(
                                                                      context,
                                                                      50,
                                                                      height:
                                                                          true),
                                                                )
                                                              : Image.asset(
                                                                  'assets/rooms/music/music_fixed.png',
                                                                  key: ValueKey(
                                                                      'music_fixed'),
                                                                  width: Utils.mySize(
                                                                      context,
                                                                      50,
                                                                      height:
                                                                          false),
                                                                  height: Utils.mySize(
                                                                      context,
                                                                      50,
                                                                      height:
                                                                          true),
                                                                ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Container(
                                                    width: 20.33,
                                                    height: 1.33,
                                                    decoration: BoxDecoration(
                                                        color:
                                                            Color(0xFFDA55B4)),
                                                  ),
                                                  Container(
                                                    width: 8.67,
                                                    height: 17.33,
                                                    decoration: ShapeDecoration(
                                                      color: Color(0xFFDA55B4),
                                                      shape:
                                                          RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius.only(
                                                                topRight: Radius
                                                                    .circular(
                                                                        12),
                                                                bottomRight: Radius
                                                                    .circular(
                                                                        12)),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    right: 6.0),
                                                child: Text(
                                                  "الموسيقى",
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 8),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),

                                  _buildCustomFloatingButton(
                                    label: "الطلبات",
                                    fromLeft: 0,
                                    frombottom: 160,
                                    path: 'assets/images/armchair.gif',
                                    onTap: () {
                                      controller.getMicRequests().then((value) {
                                        Get.toNamed(AppRoute.seatReservation);
                                      });
                                    },
                                  ),

                                  Positioned(
                                      left: 55,
                                      bottom: 195,
                                      child: Obx(() {
                                        return CircleAvatar(
                                          backgroundColor: const Color.fromARGB(
                                              255, 203, 76, 67),
                                          radius: 11,
                                          child: Text(
                                            controller.MicRequests.isEmpty
                                                ? "0"
                                                : controller.MicRequests.length
                                                    .toString(),
                                            style:
                                                TextStyle(color: Colors.white),
                                          ),
                                        );
                                      })),

                                  _buildCustomFloatingButton(
                                      label: "الالعاب",
                                      onTap: () {
                                        // Get.to(() => GameScreen());
                                        // _showgameButtomSheet(context);
                                      },
                                      fromLeft: 0,
                                      frombottom: 105,
                                      path: 'assets/images/wheel.gif'),
                                  _buildCustomFloatingButton(
                                      label: "المزيد",
                                      onTap: () {
                                        controller.showOptionsContainer();
                                        print(controller
                                            .isoptionsContainerVisable);
                                      },
                                      fromLeft: 0,
                                      frombottom: 50,
                                      path: 'assets/images/s1.gif'),
                                  Positioned(
                                      bottom: 285,
                                      left: 20,
                                      child: addsBanner()),
                                  showoptionsContaier(context)
                                ],
                              ),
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
    );
  }

  Widget showoptionsContaier(BuildContext context) {
    final user = controller.room.value?.members
        ?.firstWhereOrNull((element) => element.id == appController.user?.id);

    return Obx(
      () {
        return Positioned(
          bottom: .13 * MediaQuery.of(context).size.height,
          left: .18 * MediaQuery.of(context).size.width,
          child: AnimatedContainer(
            duration: Duration(milliseconds: 600),
            alignment: Alignment.bottomLeft,
            curve: Curves.easeInOut,
            height: controller.isoptionsContainerVisable.value
                ? Utils.mySize(context, 300, height: true)
                : 0,
            width: controller.isoptionsContainerVisable.value
                ? Utils.mySize(context, 300, height: false)
                : 0,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Color(0xff7035A0).withOpacity(.7)),
            child: GridView.count(
              crossAxisCount: 3, // Number of items in each row
              crossAxisSpacing: 5, // Spacing between each item horizontally
              mainAxisSpacing: 20,
              // childAspectRatio: 1.5,
              padding: EdgeInsets.all(10),
              children: [
                if (!controller.showEditBox)
                  _buildCustemContainer(_imageButton(controller), 'img'),
                if (!controller.showEditBox)
                  _buildCustemContainer(_muteAllButton(controller), 'mutall'),
                _buildCustemContainer(
                    _effectBtn(context, controller), 'stopeffects'),
                _buildCustemContainer(
                    IconButton(
                        onPressed: () {
                          controller.sendDice(controller.appController,
                              controller.room.value?.uID);
                          // Get.back();
                        },
                        icon: Image.asset("assets/rooms/dice/ic_dice.png",
                            width: Utils.mySize(context, 50, height: false),
                            height: Utils.mySize(context, 50, height: true))),
                    'dice'
                    // FittedBox(child: Text('dice'.tr, style: const TextStyle(color: Colors.white)))

                    ),
                _buildCustemContainer(
                    IconButton(
                        onPressed: () {
                          controller.sendRoshambo(controller.appController,
                              controller.room.value?.uID);
                          // Get.back();
                        },
                        icon: Image.asset(
                            "assets/rooms/roshambo/ic_roshambo.png",
                            width: Utils.mySize(context, 50, height: false),
                            height: Utils.mySize(context, 50, height: true))),
                    'roshambo'
                    // Text(
                    //   'roshambo'.tr,
                    //   style: const TextStyle(
                    //     color: Colors.white,
                    //   ),
                    // )

                    ),
                _buildCustemContainer(
                    // Text('lucky numbers'.tr,
                    //     style: const TextStyle(color: Colors.white))
                    IconButton(
                        onPressed: () {
                          controller.sendLuckNumber(controller.appController,
                              controller.room.value?.uID);

                          // Get.back();
                        },
                        icon: Image.asset(
                            "assets/rooms/luck_num/ic_lucknumber.png",
                            width: Utils.mySize(context, 50, height: false),
                            height: Utils.mySize(context, 50, height: true))),
                    'lucky numbers'),
                if (user != null &&
                    (user.role == 'admin' || user.role == 'owner'))
                  _buildCustemContainer(
                      IconButton(
                          onPressed: () {
                            // Get.back();
                            showMusicMenu();
                          },
                          icon: Image.asset("assets/images/musical-note.png",
                              width: Utils.mySize(context, 50, height: false),
                              height: Utils.mySize(context, 50, height: true))),
                      'music'
                      // Text('music'.tr,
                      //     style: const TextStyle(color: Colors.white))
                      ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCustemContainer(Widget child, String label) {
    return Obx(() {
      return AnimatedContainer(
        duration: controller.isoptionsContainerVisable.value
            ? Duration(milliseconds: 700)
            : Duration(milliseconds: 400),
        alignment: Alignment.center,
        curve: Curves.easeInOut,
        width: controller.isoptionsContainerVisable.value
            ? Utils.mySize(context, 70, height: false)
            : 0,
        height: controller.isoptionsContainerVisable.value
            ? Utils.mySize(context, 80, height: true)
            : 0,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AnimatedContainer(
                duration: controller.isoptionsContainerVisable.value
                    ? Duration(milliseconds: 800)
                    : Duration(milliseconds: 400),
                alignment: Alignment.center,
                curve: Curves.easeInOut,
                padding: EdgeInsets.all(5),
                width: controller.isoptionsContainerVisable.value
                    ? Utils.mySize(context, 70, height: false)
                    : 0,
                height: controller.isoptionsContainerVisable.value
                    ? Utils.mySize(context, 60, height: true)
                    : 0,
                decoration: BoxDecoration(
                    border: Border.all(color: Color(0xffDB5DC7), width: 3),
                    borderRadius: BorderRadius.circular(
                        controller.isoptionsContainerVisable.value ? 20 : 0),
                    color: Color.fromARGB(255, 234, 177, 232)),
                child:
                    controller.isoptionsContainerVisable.value ? child : null),
            SizedBox(
              height: 3,
            ),
            AnimatedContainer(
                duration: controller.isoptionsContainerVisable.value
                    ? Duration(milliseconds: 800)
                    : Duration(milliseconds: 400),
                width: controller.isoptionsContainerVisable.value
                    ? Utils.mySize(context, 70, height: false)
                    : 0,
                height: controller.isoptionsContainerVisable.value
                    ? Utils.mySize(context, 20, height: true)
                    : 0,
                alignment: Alignment.center,
                curve: Curves.easeInOut,
                child: Text(label.tr,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: controller.isoptionsContainerVisable.value
                            ? 10
                            : 0)))
          ],
        ),
      );
    });
  }

  Widget _muteAllButton(RoomChatController controller) {
    return GestureDetector(
      onTap: () {
        controller.muteOrUnMuteAllSound(
            muteBool: !controller.muteAllSound.value);
      },
      child: Icon(
        controller.muteAllSound.value
            ? FontAwesomeIcons.volumeXmark
            : FontAwesomeIcons.volumeLow,
        color: Colors.white,
        size: 27,
      ),
    );
  }

  Widget _imageButton(controller) {
    return IconButton(
      onPressed: () {
        vipController.canSendImage()
            ? {
                log('send image'),
                controller?.pickImage(),
              }
            : Get.dialog(VipMessage());
      },
      icon: const Icon(
        FontAwesomeIcons.photoFilm,
        color: Colors.white,
        size: 20,
      ),
    );
  }

  _effectBtn(BuildContext context, RoomChatController? controller) {
    return MediaQuery.of(context).viewInsets.bottom == 0
        ? GestureDetector(
            onTap: () {
              controller.disabledGifs.value = !controller.disabledGifs.value;
              controller.update();
            },
            child: Container(
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                        width: 1,
                        color: controller!.disabledGifs.value
                            ? Colors.white
                            : Colors.white30)),
                child: const Center(
                    child: Icon(
                  FontAwesomeIcons.wandMagicSparkles,
                  color: Colors.white,
                  size: 27,
                ))),
          )
        : const SizedBox();
  }

  Widget _buildCustomFloatingButton({
    required double fromLeft,
    required double frombottom,
    required String path,
    required String label,
    void Function()? onTap,
  }) {
    return Positioned(
      left: fromLeft,
      bottom: frombottom,
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Color(0xffDA55B5), width: 2),
                    image: DecorationImage(
                      image: AssetImage(path),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Container(
                  width: 20.33,
                  height: 1.33,
                  decoration: BoxDecoration(color: Color(0xFFDA55B4)),
                ),
                Container(
                  width: 8.67,
                  height: 17.33,
                  decoration: ShapeDecoration(
                    color: Color(0xFFDA55B4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                          topRight: Radius.circular(12),
                          bottomRight: Radius.circular(12)),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(right: 6.0),
              child: Text(
                label,
                style: TextStyle(color: Colors.white, fontSize: 8),
              ),
            )
          ],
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
              controller.sendMicRequest(micIndex: index);
            } else {
              controller.checkSelfJumpOnMicsView(micIndex: index);
            }
          } else {
            Utils.showToast('locked mic'.tr);
          }
          await Future.delayed(
            Duration(milliseconds: 300),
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
                  Obx(
                    () => SizedBox(
                      child: !(controller.mics[index].isLockedFromOwner ??
                              false)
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

  Widget _clearButton() {
    return controller.showEditBox
        ? const SizedBox()
        : Container(
            margin: EdgeInsets.symmetric(horizontal: 10),
            width: 300,
            height: 30,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(11),
              color: Color(0xff3C0E61).withOpacity(0.92),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () {
                    controller.hideComments.value =
                        !controller.hideComments.value;
                  },
                  child: Row(
                    children: [
                      SizedBox(
                        width: 5,
                      ),
                      Container(
                        width: 29,
                        height: 15,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(115),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(115),
                          child: Image.asset(
                            'assets/images/comm.gif',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 5,
                      ),
                      Text(
                        'Comments wall'.tr,
                        style: TextStyle(color: Colors.white, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                InkWell(
                  onTap: () {
                    controller.messages.clear();
                  },
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'delete comments'.tr,
                        style: TextStyle(color: Colors.white, fontSize: 10),
                      ),
                      Container(
                        margin: EdgeInsets.only(bottom: 10),
                        child: Image.asset('assets/rooms/delete_icon.gif',
                            width: 25, height: 25),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
  }

  showMusicMenu() async {
    final user = controller.room.value?.members
        ?.firstWhereOrNull((element) => element.id == appController.user?.id);
    log("members ${controller.room.value?.members}");
    if (user != null && (user.role == 'admin' || user.role == 'owner')) {
      log("showMusicMenu");
      log("Is in mic: ${controller.onMic}");
      if (!controller.onMic) {
        Get.snackbar(
          'sorry'.tr,
          'only_on_mic_users_run_music'.tr,
          snackPosition: SnackPosition.TOP,
          borderRadius: 8.0,
          backgroundColor: Colors.black.withOpacity(0.7),
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );
        return;
      }
      Get.to(const MusicScreen());
    }
  }

  Widget addsBanner() {
    PartyController partyController = Get.find<PartyController>();
    return partyController.allAddsBanner.isNotEmpty
        ? Container(
            width: 55,
            height: 77,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              shape: BoxShape.rectangle,
              border: Border.all(
                width: 0,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CarouselSlider.builder(
                itemCount: partyController.allAddsBanner.length,
                itemBuilder:
                    (BuildContext context, int index, int pageViewIndex) =>
                        SizedBox(
                  width: Get.width,
                  child: GestureDetector(
                    onTap: () async => await partyController.bannerActions(
                        banner: partyController.allAddsBanner[index]),
                    child: MyImage(
                      path: partyController.allAddsBanner[index]!.image!,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                options: CarouselOptions(
                  viewportFraction: 1,
                  autoPlay: true,
                ),
              ),
            ),
          )
        : const SizedBox();
  }
  // _showgameButtomSheet(BuildContext context) {
  //   return showModalBottomSheet(
  //     isDismissible: false,
  //     enableDrag: false,

  //     constraints: BoxConstraints(
  //       maxHeight: MediaQuery.of(context).size.height / 1.2,
  //     ),
  //     showDragHandle: true,
  //     backgroundColor: const Color.fromRGBO(40, 0, 60, 1).withOpacity(0.7),
  //     shape: const RoundedRectangleBorder(
  //         borderRadius: BorderRadius.vertical(top: Radius.circular(25.0))),
  //     isScrollControlled: true,
  //     context: Get.context!,
  //     builder: (context) {
  //       return GameScreen();
  //     },
  //   );
  // }
}
