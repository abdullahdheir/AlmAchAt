import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';

class ProfileImageWithGender extends StatelessWidget {
  final double size;

  // final String profileUserImage;
  // final String gender;
  final User? user;

  const ProfileImageWithGender(
      {required this.size, required this.user, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size,
      width: size,
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color.fromRGBO(220, 220, 220, 1),
            ),
            child: Container(
              height: Utils.iphoneSize(83, height: false),
              width: Utils.iphoneSize(83, height: false),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                    color: const Color.fromRGBO(148, 148, 148, 1), width: 2),
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: MyImage(path: user?.profileImage).myImageProvider(),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Container(
              height: Utils.iphoneSize(30, height: false),
              width: Utils.iphoneSize(30, height: false),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                color: user?.gender == 'male'
                    ? const Color.fromRGBO(217, 217, 217, 1)
                    : const Color.fromRGBO(248, 111, 146, 1),
              ),
              child: user?.gender == 'male'
                  ? const Icon(Icons.male_rounded)
                  : const Icon(color: Colors.white, Icons.female_rounded),
            ),
          )
        ],
      ),
    );
  }
}
