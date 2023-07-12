import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/widgets/profile_image_with_gif_fram.dart';
import 'package:flutter/material.dart';
import 'package:simple_ripple_animation/simple_ripple_animation.dart';

import '../../../Model/user.dart';

class MicSeat extends StatelessWidget {
  final User? user;
  final bool? muted;
  final double height;
  final double width;
  final bool? speaking;

  const MicSeat({
    this.user,
    this.muted,
    this.speaking,
    required this.height,
    required this.width,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Align(
            child: Transform.scale(
          scale: 0.8,
          child: (speaking != null && speaking == true)
              ? RippleAnimation(
                  color: Colors.lightBlue,
                  repeat: true,
                  minRadius: 20,
                  ripplesCount: 13,
                  duration: const Duration(milliseconds: 1200),
                  child: ProfileImageWithGifFrame(findRoomController: true,
                      width: 40, height: 40, user: user!, ifEdited: false),
                )
              : ProfileImageWithGifFrame(findRoomController: true,
                  width: 40, height: 40, user: user!, ifEdited: false),
        )),
        (muted ?? false)
            ? Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: EdgeInsets.only(
                      right: Utils.iphoneSize(85, height: false)),
                  child: const Icon(
                    color: Colors.redAccent,
                    Icons.mic_off_rounded,
                  ),
                ),
              )
            : Container(),
      ],
    );
  }

  Widget freeMic({required bool ifLocked, required int number}) {
    return Stack(
      children: [
        Positioned(
          bottom: 20,
          right: 0,
          left: 0,
          child: Align(
            alignment: Alignment.center,
            child: Text(
              number.toString(),
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
        ifLocked
            ? Positioned(
                bottom: 40,
                right: 17,
                top: 10,
                left: 17,
                child: Container(
                  width: height,
                  height: width,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.5),
                      ),
                  child: Stack(
                    children: [
   Center(child: Image.asset("assets/images/newmic.gif",fit: BoxFit.contain,)),

                       Positioned(
                        left: 0,
                        child: Image.asset("assets/images/lock21.png",fit: BoxFit.contain,width: 30,height: 30,))
                    ],
                  ),
                ),
              )
            : Positioned(
                bottom: 40,
                right: 17,
                top: 10,
                left: 17,
                child: Container(
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.5),
                      ),
                  child:  Image.asset("assets/images/newmic.gif",fit: BoxFit.contain,),
                ),
              ),
      ],
    );
  }
}
