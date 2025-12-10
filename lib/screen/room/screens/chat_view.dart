// ignore_for_file: prefer_const_constructors

import 'package:alma_chat/Model/message_text.dart';
import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/app_controller.dart';

import 'package:alma_chat/screen/room/controller/music_library_controller.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/screen/room/widgets/boom_game_dialog.dart';

import 'package:alma_chat/screen/room/widgets/room_app_bar.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:marquee/marquee.dart';
import 'package:upgrader/upgrader.dart';

import '../../../Model/user.dart';
import '../../../Service/Router/routes.dart';
import '../../../widgets/enter_number_dialog.dart';
import '../../../widgets/my_image.dart';
import '../../boom_game/controller/game_controller.dart';
import '../../home/screens/party/controller/party_controller.dart';
import '../../splash/screen/splash.dart';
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
  BoomGameController boomGameController = Get.find<BoomGameController>();
  // late final ScrollController scrollController;
  AppController appController = Get.find<AppController>();
  late double sw;
  late double sh;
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
   
    sw = MediaQuery.of(context).size.width;
    sh = MediaQuery.of(context).size.height;
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return UpgradeAlert(
      upgrader: Upgrader(
          canDismissDialog: false,
          showIgnore: false,
          durationUntilAlertAgain: Duration(milliseconds: 500),
          onUpdate: () {
            // Get.off(Splash());
            return true;
          },
          showLater: false,
          messages: UpgraderMessages(
            code: "ar",
          ),
          languageCode: "ar"),
      child: WillPopScope(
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        if (!controller.showEditBox)
                                          _micsGrid(),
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
                                              () => controller
                                                      .hideComments.value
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
                                                            controller.messages[
                                                                index];
                                                        return Row(
                                                          key: ValueKey("poiu"),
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
                                                    controller
                                                        .scrollController!);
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
                                          bottom: 250,
                                          child: GestureDetector(
                                            behavior:
                                                HitTestBehavior.translucent,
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
                                                      width: 45,
                                                      height: 45,
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        border: Border.all(
                                                            color: Color(
                                                                0xffDA55B5),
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
                                                                    child:
                                                                        child),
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
                                                      width: 7.33,
                                                      height: 1.33,
                                                      decoration: BoxDecoration(
                                                          color: Color(
                                                              0xFFDA55B4)),
                                                    ),
                                                    Container(
                                                      width: 8.67,
                                                      height: 17.33,
                                                      decoration:
                                                          ShapeDecoration(
                                                        color:
                                                            Color(0xFFDA55B4),
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                                  topRight: Radius
                                                                      .circular(
                                                                          12),
                                                                  bottomRight:
                                                                      Radius.circular(
                                                                          12)),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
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
                                      frombottom: 180,
                                      path: 'assets/images/armchair.gif',
                                      onTap: () {
                                        controller
                                            .getMicRequests()
                                            .then((value) {
                                          Get.toNamed(AppRoute.seatReservation);
                                        });
                                      },
                                    ),

                                    Positioned(
                                        left: 45,
                                        bottom: 225,
                                        child: Obx(() {
                                          return CircleAvatar(
                                            backgroundColor:
                                                const Color.fromARGB(
                                                    255, 203, 76, 67),
                                            radius: 11,
                                            child: Text(
                                              controller.MicRequests.isEmpty
                                                  ? "0"
                                                  : controller
                                                      .MicRequests.length
                                                      .toString(),
                                              style: TextStyle(
                                                  color: Colors.white),
                                            ),
                                          );
                                        })),

                                    _buildCustomFloatingButton(
                                        label: "الالعاب",
                                        onTap: () {
                                          boomGameController
                                                  .showGamesContainer.value =
                                              !boomGameController
                                                  .showGamesContainer.value;
                                          controller.isoptionsContainerVisable
                                              .value = false;
                                          // Get.to(() => GameScreen());
                                          // _showgameButtomSheet(context);
                                        },
                                        fromLeft: 0,
                                        frombottom: 115,
                                        path: 'assets/images/wheel.gif'),
                                    _buildCustomFloatingButton(
                                        label: "المزيد",
                                        onTap: () {
                                          boomGameController
                                              .showGamesContainer.value = false;
                                          controller.showOptionsContainer();
                                        },
                                        fromLeft: 0,
                                        frombottom: 50,
                                        path: 'assets/images/s1.gif'),

                                    showgamesContaier(),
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
      ),
    );
  }

  Widget showgamesContaier() {
    return Obx(
      () {
        return Positioned(
          bottom: .13 * MediaQuery.of(context).size.height,
          left: .18 * MediaQuery.of(context).size.width,
          child: AnimatedContainer(
            padding: EdgeInsets.all(10),
            duration: Duration(milliseconds: 600),
            alignment: Alignment.topLeft,
            curve: Curves.easeInOut,
            height: boomGameController.showGamesContainer.value
                ? Utils.mySize(context, 300, height: true)
                : 0,
            width: boomGameController.showGamesContainer.value
                ? Utils.mySize(context, 300, height: false)
                : 0,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Color(0xff7035A0).withOpacity(.7)),
            child: _buildCustemContainer(
                InkWell(
                  onTap: () {
                    Get.dialog(EnterNumberDialog(
                      title: "start game".tr,
                      subTitle: "enter coins".tr,
                      textEditingController:
                          boomGameController.coinsCountTextController,
                      hintText: "100",
                      onPressed: () {
                        boomGameController.startBoomGame();
                      },
                    ));
                  },
                  child: Image.asset("assets/images/boom.png"),
                ),
                "لعبة القنبلة",
                isgamecontroller: true),
          ),
        );
      },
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

  Widget _buildCustemContainer(Widget child, String label,
      {bool isgamecontroller = false}) {
    return Obx(() {
      final bool check = isgamecontroller
          ? boomGameController.showGamesContainer.value
          : controller.isoptionsContainerVisable.value;
      return AnimatedContainer(
        duration:
            check ? Duration(milliseconds: 700) : Duration(milliseconds: 400),
        alignment: Alignment.center,
        curve: Curves.easeInOut,
        width: check ? Utils.mySize(context, 70, height: false) : 0,
        height: check
            ? Utils.mySize(context, isgamecontroller ? 83 : 80, height: true)
            : 0,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AnimatedContainer(
                duration: check
                    ? Duration(milliseconds: 800)
                    : Duration(milliseconds: 400),
                alignment: Alignment.center,
                curve: Curves.easeInOut,
                padding: EdgeInsets.all(5),
                width: check ? Utils.mySize(context, 70, height: false) : 0,
                height: check ? Utils.mySize(context, 60, height: true) : 0,
                decoration: BoxDecoration(
                    border: Border.all(color: Color(0xffDB5DC7), width: 3),
                    borderRadius: BorderRadius.circular(check ? 20 : 0),
                    color: Color.fromARGB(255, 234, 177, 232)),
                child: check ? child : null),
            SizedBox(
              height: 3,
            ),
            AnimatedContainer(
                duration: check
                    ? Duration(milliseconds: 800)
                    : Duration(milliseconds: 400),
                width: check ? Utils.mySize(context, 70, height: false) : 0,
                height: check ? Utils.mySize(context, 20, height: true) : 0,
                alignment: Alignment.center,
                curve: Curves.easeInOut,
                child: Text(label.tr,
                    style: TextStyle(
                        color: Colors.white, fontSize: check ? 10 : 0)))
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
                  width: 45,
                  height: 45,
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
                  width: 7.33,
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

  Widget _micSeat(context, index, freemicSize, userMicSize) {
    User? user = controller.getUserByUid(uid: controller.mics[index].userUid);

    return GestureDetector(
        onTap: () async {
          if (controller.allMacTap) {
            controller.allMacTap = false;
            if (!(controller.mics[index].isLockedFromOwner ?? false)) {
              if (controller.mics[index].userUid == null) {
                if (!boomGameController.isGameMode.value) {
                  controller.sendMicRequest(micIndex: index);
                } else {
                  if (boomGameController.boomUserId.value ==
                      appController.user!.id) {
                    Utils.showUpperSnackBar("لا يمكن نقل القنبلة لمقعد فارغ");
                  } else {
                    Utils.showUpperSnackBar(
                        "لا يمكنك الصعود الا بعد انتهاء اللعبة");
                  }
                }
              } else {
                if (boomGameController.isGameMode.value) {
                  if (boomGameController.boomUserId.value ==
                      appController.user!.id) {
                    boomGameController.changeBombLoction(index, user!.id!);
                  } else {
                    Utils.showToast("لا يمكنك نقل القنبلة الا اذا كانت لديك");
                  }
                } else {
                  controller.checkSelfJumpOnMicsView(micIndex: index);
                }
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
          if (!boomGameController.isGameMode.value) {
            controller.tapDownPosition.value = details.globalPosition;
            controller.tapDownPosition.refresh();
          }
        },
        onLongPress: () {
          if (!boomGameController.isGameMode.value) {
            micSettingDropDown(
                controller: controller,
                index: index,
                context: context,
                tapDownPosition: controller.tapDownPosition.value);
          }
        },
        child: Obx(() => controller.chkFreeMic(index)
            ? MicSeat(
                userUid: null,
                height: Utils.mySize(context, freemicSize, height: true),
                width: Utils.mySize(context, freemicSize, height: false),
              ).freeMic(
                number: index,
                ifLocked: controller.mics[index].isLockedFromOwner ?? false)
            : controller.mics[index].userUid != null
                ? Obx(
                    () => SizedBox(
                      child: !(controller.mics[index].isLockedFromOwner ??
                              false)
                          ? MicSeat(
                              speaking: controller.mics[index].speaking,
                              muted: controller.mics[index].muted,
                              height: Utils.mySize(context, userMicSize,
                                  height: true),
                              width: Utils.mySize(context, userMicSize,
                                  height: false),
                              userUid: controller.mics[index].userUid,
                              userName: controller.getFullNameByUid(
                                  controller.mics[index].userUid),
                              user: user)
                          : MicSeat(
                              userUid: null,
                              height: Utils.mySize(context, 100, height: true),
                              width: Utils.mySize(context, 100, height: false),
                            ).freeMic(
                              number: index,
                              ifLocked:
                                  controller.mics[index].isLockedFromOwner ??
                                      false),
                    ),
                  )
                : SizedBox()));
  }

  Widget _clearButton() {
    return controller.showEditBox
        ? const SizedBox()
        : Container(
            margin: EdgeInsets.symmetric(horizontal: 10),
            width: double.infinity,
            height: 30,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(11),
              color: Color(0xff3C0E61).withOpacity(0.12),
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

  // Widget addsBanner() {
  //   PartyController partyController = Get.find<PartyController>();
  //   return partyController.allAddsBanner.isNotEmpty
  //       ? Container(
  //           width: 55,
  //           height: 77,
  //           decoration: BoxDecoration(
  //             borderRadius: BorderRadius.circular(12),
  //             shape: BoxShape.rectangle,
  //             border: Border.all(
  //               width: 0,
  //             ),
  //           ),
  //           child: ClipRRect(
  //             borderRadius: BorderRadius.circular(12),
  //             child: CarouselSlider.builder(
  //               itemCount: partyController.allAddsBanner.length,
  //               itemBuilder:
  //                   (BuildContext context, int index, int pageViewIndex) =>
  //                       SizedBox(
  //                 width: Get.width,
  //                 child: GestureDetector(
  //                   onTap: () async => await partyController.bannerActions(
  //                       banner: partyController.allAddsBanner[index]),
  //                   child: MyImage(
  //                     path: partyController.allAddsBanner[index]!.image!,
  //                     fit: BoxFit.cover,
  //                   ),
  //                 ),
  //               ),
  //               options: CarouselOptions(
  //                 viewportFraction: 1,
  //                 autoPlay: true,
  //               ),
  //             ),
  //           ),
  //         )
  //       : const SizedBox();
  // }

  Widget _micsGrid() {
    return Container(
        padding: EdgeInsets.only(top: 10),
        height: 0.37 * MediaQuery.of(context).size.height,
        child: Obx(() {
          return controller.room.value!.mics! > 10
              ? mics15()
              : controller.room.value!.mics! > 6
                  ? mics9()
                  : mics6();
        }));
  }

  Widget mics15() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            _micSeat(context, 0, 55.0, 85.0),
            _micSeat(context, 1, 70.0, 100.0),
            _micSeat(context, 2, 55.0, 85.0),
          ],
        ),
        SizedBox(
          height: 15,
        ),
        Container(
          height: 80,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _micSeat(context, 3, 45.0, 75.0),
              _micSeat(context, 4, 45.0, 75.0),
              _micSeat(context, 5, 45.0, 75.0),
              _micSeat(context, 6, 45.0, 75.0),
              _micSeat(context, 7, 45.0, 75.0),
              _micSeat(context, 8, 45.0, 75.0),
            ],
          ),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _micSeat(context, 9, 45.0, 75.0),
            _micSeat(context, 10, 45.0, 75.0),
            _micSeat(context, 11, 45.0, 75.0),
            _micSeat(context, 12, 45.0, 75.0),
            _micSeat(context, 13, 45.0, 75.0),
            _micSeat(context, 14, 45.0, 75.0),
          ],
        ),

        // GridView.builder(
        //   physics: const NeverScrollableScrollPhysics(),
        //   shrinkWrap: true,
        //   itemCount: 12,
        //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        //     crossAxisCount: 6,
        //     childAspectRatio: 1.0,
        //   ),
        //   itemBuilder: (context, index) {
        //     return _micSeat(context, index + 3, 40.0, 70.0);
        //   },
        // )
      ],
    );
  }

  Widget mics9() {
    return Stack(
      children: [
        Align(
            alignment: Alignment.center,
            child: Image.asset(
              "assets/images/mics9cir.png",
            )),
        Align(
            alignment: Alignment.topCenter,
            child: _micSeat(context, 0, 80.0, 110.0)),
        Obx(
          () {
            //  803.6363636363636
            //  392.72727272727275
            return controller.chkFreeMic(1)
                ? Positioned(
                    top: .02 * sh,
                    right: .10 * sw,
                    child: _micSeat(context, 1, 55.0, 85.0))
                : Positioned(
                    top: .017 * sh,
                    right: .1 * sw,
                    child: _micSeat(context, 1, 55.0, 85.0));
          },
        ),
        Obx(
          () {
            return controller.chkFreeMic(8)
                ? Positioned(
                    top: .02 * sh,
                    left: .10 * sw,
                    child: _micSeat(context, 8, 55.0, 85.0))
                : Positioned(
                    top: .017 * sh,
                    left: .1 * sw,
                    child: _micSeat(context, 8, 55.0, 85.0));
          },
        ),
        Obx(
          () {
            return controller.chkFreeMic(2)
                ? Positioned(
                    top: 0.115 * sh,
                    right: 10,
                    child: _micSeat(context, 2, 55.0, 85.0))
                : Positioned(
                    top: 0.11 * sh,
                    right: 10,
                    child: _micSeat(context, 2, 55.0, 85.0));
          },
        ),
        Obx(
          () {
            return controller.chkFreeMic(7)
                ? Positioned(
                    top: 0.13 * sh,
                    left: 10,
                    child: _micSeat(context, 7, 55.0, 85.0))
                : Positioned(
                    top: 0.125 * sh,
                    left: 10,
                    child: _micSeat(context, 7, 55.0, 85.0));
          },
        ),
        Obx(
          () {
            return controller.chkFreeMic(3)
                ? Positioned(
                    bottom: 0.025 * sh,
                    right: 0.08 * sw,
                    child: _micSeat(context, 3, 55.0, 85.0))
                : Positioned(
                    bottom: 0.025 * sh,
                    right: 0.08 * sw,
                    child: _micSeat(context, 3, 55.0, 85.0));
          },
        ),

        Obx(
          () {
            return controller.chkFreeMic(6)
                ? Positioned(
                    bottom: 0.025 * sh,
                    left: 0.08 * sw,
                    child: _micSeat(context, 6, 55.0, 85.0))
                : Positioned(
                    bottom: 0.025 * sh,
                    left: 0.08 * sw,
                    child: _micSeat(context, 6, 55.0, 85.0));
          },
        ),
        Obx(
          () {
            return controller.chkFreeMic(5)
                ? Positioned(
                    bottom: 0,
                    left: 0.28 * sw,
                    child: _micSeat(context, 5, 55.0, 85.0))
                : Positioned(
                    bottom: 0,
                    left: 0.28 * sw,
                    child: _micSeat(context, 5, 55.0, 85.0));
          },
        ),
        Obx(
          () {
            return controller.chkFreeMic(4)
                ? Positioned(
                    bottom: 0,
                    right: 0.28 * sw,
                    child: _micSeat(context, 4, 55.0, 85.0))
                : Positioned(
                    bottom: 0,
                    right: 0.28 * sw,
                    child: _micSeat(context, 4, 55.0, 85.0));
          },
        ),

        // _micSeat(context, 1, 70.0, 100.0),
        // _micSeat(context, 2, 55.0, 85.0),
        // Container(),
        // Positioned(
        //   right: 15,
        //   child: _micSeat(context, 3, 55.0, 85.0),
        // ),
        // Positioned(
        //   top: 85,
        //   right: 40,
        //   child: _micSeat(context, 4, 55.0, 85.0),
        // ),
        // Positioned(
        //   top: 110,
        //   left: 125,
        //   child: _micSeat(context, 6, 55.0, 85.0),
        // ),
        // Positioned(
        //   top: 110,
        //   right: 125,
        //   child: _micSeat(context, 5, 55.0, 85.0),
        // ),
        // Positioned(
        //   left: 15,
        //   child: _micSeat(context, 8, 55.0, 85.0),
        // ),
        // Positioned(
        //   top: 85,
        //   left: 40,
        //   child: _micSeat(context, 7, 55.0, 85.0),
        // ),
      ],
    );
  }

  Widget mics6() {
    return Stack(
      children: [
        Container(),
        Align(
            alignment: Alignment.center, //controller.chkFreeMic(index)
            child: Image.asset("assets/images/mics6cir.png")),
        Obx(() {
          return controller.chkFreeMic(0)
              ? Positioned(
                  right: 0.37 * sw,
                  top: 1,
                  child: _micSeat(context, 0, 80.0, 120.0))
              : Positioned(
                  right: 0.36 * sw,
                  top: -3,
                  child: _micSeat(context, 0, 80.0, 120.0));
        }),
        Obx(() {
          return controller.chkFreeMic(1)
              ? Positioned(
                  right: .03 * sw,
                  top: .075 * sh,
                  child: _micSeat(context, 1, 55.0, 85.0))
              : Positioned(
                  right: .03 * sw,
                  top: .072 * sh,
                  child: _micSeat(context, 1, 55.0, 85.0));
        }),
        Obx(() {
          return controller.chkFreeMic(5)
              ? Positioned(
                  left: .03 * sw,
                  top: .072 * sh,
                  child: _micSeat(context, 5, 55.0, 85.0))
              : Positioned(
                  left: .03 * sw,
                  top: .065 * sh,
                  child: _micSeat(context, 5, 55.0, 85.0));
        }),

        Obx(() {
          return controller.chkFreeMic(2)
              ? Positioned(
                  right: .13 * sw,
                  bottom: 0.035 * sh,
                  child: _micSeat(context, 2, 55.0, 85.0))
              : Positioned(
                  right: .14 * sw,
                  bottom: 0.035 * sh,
                  child: _micSeat(context, 2, 55.0, 85.0));
        }),

        Obx(() {
          return controller.chkFreeMic(4)
              ? Positioned(
                  left: .13 * sw,
                  bottom: 0.035 * sh,
                  child: _micSeat(context, 4, 55.0, 85.0))
              : Positioned(
                  left: .14 * sw,
                  bottom: 0.035 * sh,
                  child: _micSeat(context, 4, 55.0, 85.0));
        }),
        Obx(() {
          return controller.chkFreeMic(3)
              ? Positioned(
                  right: 0.40 * sw,
                  bottom: 0.01 * sh,
                  child: _micSeat(context, 3, 55.0, 85.0))
              : Positioned(
                  right: 0.40 * sw,
                  bottom: 0.009 * sh,
                  child: _micSeat(context, 3, 55.0, 85.0));
        }),
        // Positioned(

        // Row(

        //  mainAxisAlignment: MainAxisAlignment.spaceAround,
        //   children: [

        //     _micSeat(context, 0, 55.0, 85.0),
        //       SizedBox(width: 100,),
        //     _micSeat(context, 2, 55.0, 85.0),
        //   ],
        // ),
        // SizedBox(height: 25,),
        //   Row(
        //   mainAxisAlignment: MainAxisAlignment.spaceAround,

        //   children: [
        //     _micSeat(context, 3, 55.0, 85.0),

        //     _micSeat(context, 4, 55.0, 85.0),
        //   ],
        // ),

        // Center(child:  _micSeat(context, 5, 55.0, 85.0),),
        // Expanded(
        //   child: Stack(
        //     children: [
        //       Container(),
        //       Positioned(
        //         top: 20,
        //         right: 80,
        //         child: _micSeat(context, 3, 55.0, 85.0),
        //       ),

        //       Positioned(
        //           top: 20,
        //         left: 80,
        //         child: _micSeat(context, 8, 55.0, 85.0),
        //       ),
        //       Positioned(
        //         top: 85,
        //         left: 170,
        //         child: _micSeat(context, 7, 55.0, 85.0),
        //       ),
        //     ],
        //   ),
        // )
      ],
    );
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
