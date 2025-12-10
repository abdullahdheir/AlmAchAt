import 'package:alma_chat/widgets/profile_image_with_gif_fram.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:marquee/marquee.dart';

import '../../../Model/user.dart';
import '../../../Service/Config/widgets.dart';

class BlackListTile extends StatelessWidget {
  final User user;
  final Function unBlockFunction;

  const BlackListTile(
      {required this.user, required this.unBlockFunction, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width / 1.5,
       height: 180,
      padding: EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        color: Color(0xffFAEAFF).withOpacity(0.3),
       
        borderRadius: BorderRadius.circular(
          15,
        ),
      ),
     
      child: Column(
        
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 20,),
          Stack(
            children: [
              
              Align(
                alignment: Alignment.center,
                child: ProfileImageWithGifFrame(
                  user: user,
                  ifEdited: false,
                ),
              ),
              
              Positioned(
                top: 5,
                right:15,
                child: InkWell(
                  onTap: () async => await unBlockFunction(user.uID!),
                  child: Container(
                    alignment: Alignment.center,
                    width: 25,
                    height: 25,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                        color: Color.fromARGB(255, 234, 80, 69),

                    ),

              
                child: Center(child: Icon(FontAwesomeIcons.minus, color: Colors.white,)),
                  ),
                ),
              ),
              
            ],
          ),
           SizedBox(height: 5,),
            SizedBox(
              width: 60,
              height: 20,
              child: Marquee(
                blankSpace: 5,
                text: '${user.firstName} ${user.lastName}',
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
          // Text(
          //   '${user.firstName} ${user.lastName}',
          //   style: const TextStyle(fontSize: 10, color: Colors.white),
          // ),
           SizedBox(height: 5,),
          Text(
            '${user.uID}',
            style: const TextStyle(fontSize: 10, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
