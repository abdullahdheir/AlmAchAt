import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/widgets/profile_image_with_gif_fram.dart';
import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';
import 'package:simple_ripple_animation/simple_ripple_animation.dart';

import '../../../Model/user.dart';
import '../../../Service/Config/widgets.dart';

class MicSeat extends StatelessWidget {
  final User? user;
  final bool? muted;
  final double height;
  final double width;
  final bool? speaking;
  final String? userUid;
  final String? userName;
  const MicSeat({
    this.user,
    this.muted,
    this.userName,
    this.speaking,
    required this.height,
    required this.userUid,
    required this.width,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 3),
      height: height,
      width: width - 15,
      child: Column(
        children: [
          Stack(
            children: [
              Center(
                child: Transform.scale(
                  scale: 0.8,
                  child: (speaking != null && speaking == true)
                      ? RippleAnimation(
                          color: Colors.lightBlue,
                          repeat: true,
                          minRadius: 20,
                          ripplesCount: 13,
                          duration: const Duration(milliseconds: 1200),
                          child: ProfileImageWithGifFrame(
                              findRoomController: true,
                              width: width - 18,
                              height: height - 18,
                              user: user!,
                              ifEdited: false),
                        )
                      : ProfileImageWithGifFrame(
                          findRoomController: true,
                          width: width - 18,
                          height: height - 18,
                          user: user!,
                          ifEdited: false),
                ),
              ),
              if (muted ?? false)
                const Align(
                  alignment: Alignment.topLeft,
                  child: Icon(
                    color: Colors.redAccent,
                    Icons.mic_off_rounded,
                  ),
                ),
            ],
          ),
          if (userUid != null)
            SizedBox(
              width: width - 30,
              height: 20,
              child: Marquee(
                blankSpace: 5,
                text: userName!,
                style: text_style_vsmall,
                scrollAxis: Axis.horizontal,
                crossAxisAlignment: CrossAxisAlignment.start,
                velocity: 10.0,
                pauseAfterRound: const Duration(seconds: 2),
                startPadding: 5.0,
                accelerationDuration: const Duration(milliseconds: 100),
                accelerationCurve: Curves.linear,
                decelerationDuration: const Duration(milliseconds: 500),
                decelerationCurve: Curves.easeOut,
              ),
            ),
        ],
      ),
    );
  }

  Widget freeMic({required bool ifLocked, required int number}) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          ifLocked
              ? Stack(
                  children: [
                    Container(
                        width: width,
                        height: height,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.5),
                        ),
                        child: Image.asset(
                          "assets/images/newmic.gif",
                          fit: BoxFit.contain,
                        )),
                    Positioned(
                        left: 0,
                        child: Image.asset(
                          "assets/images/lock21.png",
                          fit: BoxFit.contain,
                          width: 20,
                          height: 20,
                        ))
                  ],
                )
              : Container(
                  margin: EdgeInsets.only(top: 5),
                  width: height,
                  height: width,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.5),
                  ),
                  child: Image.asset(
                    "assets/images/newmic.gif",
                    fit: BoxFit.contain,
                  ),
                ),
          SizedBox(
            height: 5,
          ),
          Align(
            alignment: Alignment.center,
            child: SizedBox(
              child: Text(
                '${number + 1}',
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
