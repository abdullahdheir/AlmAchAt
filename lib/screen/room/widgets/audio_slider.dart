import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/room/controller/music_library_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AudioSlider extends GetView<MusicLibraryController> {
  const AudioSlider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      decoration: BoxDecoration(
        color: const Color(0xff38236D),
        borderRadius: BorderRadius.circular(30),
      ),
      width: Utils.mySize(context, 380, height: false),
      height: Utils.mySize(context, 230, height: true),
      child: GetBuilder<MusicLibraryController>(builder: (ctx) {
        return Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color.fromARGB(115, 173, 38, 162).withOpacity(0.5),
                    const Color.fromARGB(115, 220, 58, 201).withOpacity(0.5),
                  ],
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                    ),
                    child: Image.asset(
                      "assets/images/musicolaying.gif",
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Text(
                      controller.music.isEmpty
                          ? 'playsongsandenjoy'.tr
                          : controller.playingNow == null
                              ? 'playsongandenjoy'.tr
                              : controller.currentMusic.value.name ?? "",
                      style: const TextStyle(color: Colors.white),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 7,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Obx(() {
                  return Text(
                    '${controller.position.value.inMinutes.toString()}:${controller.position.value.inSeconds - (controller.player.position.inMinutes) * 60}',
                    style: const TextStyle(color: Colors.white),
                  );
                }),
                Obx(() {
                  return Expanded(
                    child: Slider(
                        activeColor: Theme.of(context).primaryColor,
                        value: controller.position.value.inSeconds.toDouble(),
                        onChangeEnd: (val) {
                          if (controller.playingNow != null) {
                            if (controller.isUser!.value) {
                              final value = Duration(seconds: val.toInt());
                              controller.player.seek(value);
                              controller.playMusic(controller.playingNow!.id!);
                            }
                          } else {
                            Utils.showUpperSnackBar("uploadsong".tr);
                          }
                        },
                        onChanged: (val) async {
                          if (controller.playingNow != null) {
                            if (controller.isUser!.value) {
                              final value = Duration(seconds: val.toInt());
                              controller.player.seek(value);
                            }
                          }

                          // await audioPlayer.resume();
                        },
                        max: controller.duration.value.inSeconds.toDouble(),
                        min: 0),
                  );
                }),
                Obx(() {
                  return Text(
                    '${controller.duration.value.inMinutes}:${controller.duration.value.inSeconds - (controller.duration.value.inMinutes) * 60}',
                    style: const TextStyle(color: Colors.white),
                  );
                }),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.17,
                ),
                InkWell(
                  onLongPress: () {
                    if (controller.playingNow != null) {
                      controller.addFiveSecondes();
                    } else {
                      Utils.showUpperSnackBar("uploadsong".tr);
                    }
                  },
                  onTap: () async {
                    controller.goNextSong();
                  },
                  child: Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                          color: Color(0xff8663DB), shape: BoxShape.circle),
                      child: const Icon(
                        Icons.keyboard_double_arrow_left_outlined,
                        color: Colors.white,
                      )),
                ),
                const SizedBox(
                  width: 10,
                ),
                IconButton(
                    onPressed: (() async {
                      if (controller.playingNow != null) {
                        if (controller.playingNow!.playing!) {
                          if (controller.isUser!.value) {
                            controller.pause();
                          }
                        } else {
                          controller.playMusic(controller.playingNow!.id!);
                        }
                      } else {
                        Utils.showUpperSnackBar("uploadsong".tr);
                      }
                    }),
                    icon: controller.playingNow != null &&
                            controller.playingNow!.playing!
                        ? const CircleAvatar(
                            backgroundColor: Color(0xff36AD3B),
                            radius: 25,
                            child: Icon(
                              Icons.pause,
                              size: 30,
                              color: Colors.white,
                            ),
                          )
                        : const CircleAvatar(
                            backgroundColor: Color(0xff36AD3B),
                            radius: 25,
                            child: Icon(
                              Icons.play_arrow,
                              size: 30,
                              color: Colors.white,
                            ))),
                const SizedBox(
                  width: 10,
                ),
                InkWell(
                  onLongPress: () {
                    if (controller.playingNow != null) {
                      controller.subFiveSecondes();
                    } else {
                      Utils.showUpperSnackBar('uploadson'.tr);
                    }
                  },
                  onTap: () async {
                    controller.goPreviosSong();
                  },
                  child: Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                          color: Color(0xff8663DB), shape: BoxShape.circle),
                      child: const Icon(
                        Icons.keyboard_double_arrow_right_outlined,
                        color: Colors.white,
                      )),
                ),
                const SizedBox(
                  width: 30,
                ),
                InkWell(
                  onTap: () async {
                    if (controller.playingNow != null) {
                      if (controller.isUser!.value) {
                        controller.changeRepeatStatus();
                      }
                    }
                  },
                  child: Container(
                      width: 50,
                      height: 50,
                      decoration: const BoxDecoration(),
                      child: Obx(() {
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 3),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                        width: 0.5, color: Colors.white)),
                                child: Icon(
                                  controller.rePlayMusic.value == "norepeat"
                                      ? Icons.stop_screen_share_outlined
                                      : controller.rePlayMusic.value ==
                                              "onerepeat"
                                          ? Icons.repeat_one
                                          : Icons.repeat,
                                  color: Colors.white,
                                )),
                            const SizedBox(
                              height: 2,
                            ),
                            Text(
                              controller.rePlayMusic.value.tr,
                              style: const TextStyle(
                                  fontSize: 8, color: Colors.white),
                            )
                          ],
                        );
                      })),
                ),
              ],
            ),
          ],
        );
      }),
    );
  }
}
