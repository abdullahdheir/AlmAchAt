import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../../Model/music.dart';
import '../controller/music_library_controller.dart';
//  "حجز المقعد\n Seat reservation"
//"assets/images/armchair.gif"
/*
 ListView.builder(
                            itemCount:controller.MicRequests.length ,
                            itemBuilder:(ctx,inx){
                              return MicRequestCard(micRequest: controller.MicRequests[inx]!,);
                            } )

*/
import '../../../widgets/room_sub_content.dart';
import '../widgets/audio_slider.dart';

class MusicScreen extends GetView<MusicLibraryController> {
  const MusicScreen({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff310B4F),
      body: RommContectPage(
        hight: 600,
        childToRight: 10,
        childToTop: 170,
        lable: "الموسيقى\n Music",
        imgPath: "assets/rooms/music/music_gif.gif",
        child: GetBuilder<MusicLibraryController>(
            builder: (controller) => Center(
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      SingleChildScrollView(
                        child: Container(
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(36),
                          ),
                          child:
                              Column(mainAxisSize: MainAxisSize.min, children: [
                            SizedBox(
                              height: Utils.mySize(context, 100, height: true),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text(
                                  'your music'.tr,
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            SizedBox(
                              height: Utils.mySize(context, 200, height: true),
                              child: ListView.builder(
                                  scrollDirection: Axis.vertical,
                                  shrinkWrap: true,
                                  itemCount: controller.music.length,
                                  itemBuilder: (context, index) {
                                    return musicItem(controller.music[index]);
                                  }),
                            ),
                            SizedBox(
                              height: Utils.mySize(context, 300, height: true),
                            ),
                          ]),
                        ),
                      ),
                      const Positioned(
                          bottom: 3, right: 4, child: AudioSlider()),
                      Positioned(
                        top: 20,
                        right: 20,
                        child: addToMusicButton(),
                      ),
                      // Positioned(
                      //   top: 20,
                      //   right: 20,
                      //   child: addToMusicButton(),
                      // ),
                      Positioned(
                        top: 20,
                        left: -5,
                        child: volumeButton(),
                      )
                    ],
                  ),
                )),
      ),
    );
  }

  Widget volumeButton() {
    return Obx(() {
      return controller.music.isNotEmpty && controller.playingNow != null
          ? SizedBox(
              width: 120,
              child: Column(
                children: [
                  Text(
                    'volume'.tr,
                    style: const TextStyle(color: Colors.white),
                  ),
                  Slider(
                    activeColor: const Color.fromARGB(255, 221, 48, 207),
                    min: 0,
                    max: 1.0,
                    onChanged: (double value) {
                      controller.changeVolume(value);
                    },
                    value: controller.soundVolume.value,
                  ),
                ],
              ),
            )
          : const SizedBox();
    });

    // return  Row(
    //   children: [
    //      CircleAvatar(
    //       child: IconButton(onPressed: (){
    //         controller.player.setVolume(controller.player.volume+0.5);

    //       }, icon: Icon(Icons.add)),
    //      ),
    //        CircleAvatar(
    //       child: IconButton(onPressed: (){
    //         controller.player.setVolume(controller.player.volume-0.5);

    //       }, icon: Icon(Icons.dashboard)),
    //      )
    //   ],
    // );
  }

  musicItem(Music item) {
    log('playing now ${controller.playingNow?.name}');
    return GetBuilder<MusicLibraryController>(
      initState: (_) {},
      builder: (_) {
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: const Color(0xffD9D9D9).withOpacity(0.2)),
          child: Row(
            children: [
              if (item.loading != true)
                CircleAvatar(
                  radius: 20,
                  backgroundColor: const Color(0xffCF2AA1),
                  child: controller.playingNow?.id == item.id &&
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
                            Future.delayed(const Duration(seconds: 1))
                                .then((value) {});
                          },
                          icon: const Icon(CupertinoIcons.play_arrow_solid,
                              color: Colors.white)),
                ),
              const SizedBox(
                width: 10,
              ),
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
              if (item.loading ?? false)
                SizedBox(
                  height: 45,
                  width: 45,
                  child: CircularPercentIndicator(
                    backgroundColor: Colors.blue,
                    progressColor: Colors.white,
                    radius: 20,
                    lineWidth: 5,
                    center: Text((controller.uploadProgress).toStringAsFixed(1),
                        style:
                            const TextStyle(color: Colors.white, fontSize: 10)),
                    circularStrokeCap: CircularStrokeCap.round,
                    percent: controller.uploadProgress / 100,
                  ),
                )
              else
                InkWell(
                  onTap: () {
                    controller.deleteMusic(item.id);
                  },
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle, color: Color(0xffCF2AA1)),
                    child: ClipOval(
                      child: Image.asset(
                        "assets/images/delete.gif",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  addToMusicButton() {
    return ElevatedButton(
        onPressed: () {
          controller.pickMp3();
        },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 15), backgroundColor: const Color(0xffCF2AA1),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          elevation: 0.0,
        ),
        child: Text(
          'click to add to music'.tr,
          style: const TextStyle(color: Colors.white),
        ));
  }
}
