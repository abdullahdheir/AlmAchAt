import 'package:alma_chat/widgets/profile_image_with_gif_fram.dart';
import 'package:flutter/material.dart';

import '../../../Model/user.dart';

class TryFrame extends StatelessWidget {
  // final User Function({User? newUser})? deepCopy;
  final User? user;
  final String? frameToTest;

  const TryFrame({required this.user, required this.frameToTest, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 100,
        height: 100,
        color: Colors.transparent,
        child: Center(
          child: Transform.scale(
            scale: 2,
            child: ProfileImageWithGifFrame(
              productFrame:frameToTest,
              user: user,
              ifEdited: false,
            ),
          ),
        ),
      ),
    );
  }
}
