// ignore_for_file: prefer_const_constructors

import 'package:alma_chat/Model/message_text.dart';
import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/screen/room/controller/music_library_controller.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/screen/room/widgets/music_library.dart';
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
  RoomChatController controller = Get.find<RoomChatController>();
  // late final ScrollController scrollController;
  AppController appController = Get.find<AppController>();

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
                                      _clearButton(),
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
                                        left: 10,
                                        bottom: 130,
                                        child: GestureDetector(
                                          behavior: HitTestBehavior.translucent,
                                          onTap: () {
                                            showMusicMenu();
                                          },
                                          child: SizedBox(
                                            width: 48,
                                            height: 48,
                                            child: AnimatedSwitcher(
                                              duration:
                                                  Duration(milliseconds: 300),
                                              switchInCurve: Curves.easeIn,
                                              switchOutCurve: Curves.easeOut,
                                              transitionBuilder:
                                                  (child, animation) =>
                                                      FadeTransition(
                                                          opacity: animation,
                                                          child: child),
                                              child: (musicLibraryController
                                                          .playingNow
                                                          ?.playing ??
                                                      false)
                                                  ? Image.asset(
                                                      'assets/rooms/music/music_gif.gif',
                                                      key:
                                                          ValueKey('music_gif'),
                                                      width: 48,
                                                      height: 48,
                                                    )
                                                  : Image.asset(
                                                      'assets/rooms/music/music_fixed.png',
                                                      key: ValueKey(
                                                          'music_fixed'),
                                                      width: 48,
                                                      height: 48,
                                                    ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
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

  _clearButton() {
    return controller.showEditBox
        ? const SizedBox()
        : Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                InkWell(
                    onTap: () {
                      controller.messages.clear();
                    },
                    child: Container(
                      margin: EdgeInsets.only(bottom: 10),
                      child: Image.asset(
                        'assets/rooms/delete_icon.gif',
                        width: 30,
                        height: 30,
                      ),
                    )),
                Text(
                  'Comments wall'.tr,
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
                SizedBox(
                  width: 9,
                ),
                SizedBox(
                  width: 150,
                  child: Divider(
                    color: Colors.white,
                    thickness: 1,
                    height: 1,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    controller.hideComments.value =
                        !controller.hideComments.value;
                  },
                  icon: Obx(
                    () => Icon(
                      !controller.hideComments.value
                          ? Icons.arrow_downward
                          : Icons.arrow_upward,
                      size: 18,
                      color: Colors.white,
                    ),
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
      return Get.dialog(const MusicLibrary());
    }
  }
}
