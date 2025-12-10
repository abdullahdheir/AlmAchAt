import 'package:alma_chat/Model/music.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/screen/host_management/style.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../controller/music_library_controller.dart';

class MusicLibrary extends GetView<MusicLibraryController> {
  const MusicLibrary({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      elevation: 0,
      child: GetBuilder<MusicLibraryController>(
          builder: (controller) => Center(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    SingleChildScrollView(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        width: MediaQuery.of(context).size.width,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(36),
                          gradient: musicLibraryGradient,
                        ),
                        child: Column(mainAxisSize: MainAxisSize.min, children: [
                          Container(
                            height: 200,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(36),
                                color: const Color(0xffD9D9D9).withOpacity(0.6),
                                backgroundBlendMode: BlendMode.overlay),
                            child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Center(
                                    child: Text(
                                      'add to music'.tr,
                                      style: const TextStyle(
                                          color: Colors.white, fontSize: 17),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 20,
                                  ),
                                  addToMusicButton(),
                                ]),
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text(
                                'your music'.tr,
                                style: const TextStyle(color: Colors.white),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Container(
                                height: 3,
                                width: MediaQuery.of(context).size.width / 2.5,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(25)),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                width: 25,
                                height: 25,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        width: 2, color: Colors.white)),
                                child: const Icon(Icons.search,
                                    color: Colors.white, size: 15),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          Container(
                            height: 500,
                            child: ListView.builder(
                                scrollDirection: Axis.vertical,
                                shrinkWrap: true,
                                itemCount: controller.music.length,
                                itemBuilder: (context, index) {
                                  return musicItem(controller.music[index]);
                                }),
                          )
                        ]),
                      ),
                    ),
                    Positioned(
                        top: -25,
                        right: 0,
                        left: 0,
                        child: Container(
                          height: 75,
                          width: 75,
                          decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                  image: AssetImage('assets/images/sasa.png'))),
                        )),
                  ],
                ),
              )),
    );
  }

  musicItem(Music item) {
    log('playing now ${controller.playingNow?.name}');
    return GetBuilder<MusicLibraryController>(
      initState: (_) {},
      builder: (_) {
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 10),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: const Color(0xffD9D9D9).withOpacity(0.2)),
          child: Row(
            children: [
              Expanded(
                flex: 6,
                child: Text(
                  '${item.name}',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              const Spacer(),
              (item.loading ?? false)
                  ? SizedBox(
                      height: 45,
                      width: 45,
                      child: CircularPercentIndicator(
                        backgroundColor: Colors.blue,
                        progressColor: Colors.white,
                        radius: 20,
                        lineWidth: 5,
                        center: Text(
                            (controller.uploadProgress).toStringAsFixed(1),
                            style: const TextStyle(
                                color: Colors.white, fontSize: 10)),
                        circularStrokeCap: CircularStrokeCap.round,
                        percent: controller.uploadProgress / 100,
                      ),
                    )
                  : Row(
                      children: [
                        IconButton(
                            onPressed: () => controller.deleteMusic(item.id),
                            icon: const Icon(CupertinoIcons.clear,
                                color: Colors.white)),
                        controller.playingNow?.id == item.id &&
                                controller.playingNow!.playing!
                            ? IconButton(
                                onPressed: () {
                                  controller.pause();
                                },
                                icon: const Icon(CupertinoIcons.pause_fill,
                                    color: Colors.white))
                            : IconButton(
                                onPressed: () {
                                  controller.playMusic(item.id!);
                                },
                                icon: const Icon(
                                    CupertinoIcons.play_arrow_solid,
                                    color: Colors.white))
                      ],
                    ),
            ],
          ),
        );
      },
    );
  }

  addToMusicButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
          color: const Color(0xffD9D9D9).withOpacity(0.6),
          borderRadius: BorderRadius.circular(12),
          backgroundBlendMode: BlendMode.overlay),
      child: ElevatedButton(
          onPressed: () {
            controller.pickMp3();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            elevation: 0.0,
          ),
          child: Text('click to add to music'.tr)),
    );
  }
}
