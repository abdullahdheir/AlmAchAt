import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Service/util.dart';
import '../../../widgets/my_image.dart';
import '../style.dart';

class ProfileItemView extends StatelessWidget {
  final String? profileImage;
  final String? frame;

  const ProfileItemView({required this.profileImage, this.frame, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return frame == null
        ? SizedBox(
            height: Utils.iphoneSize(65, height: false),
            width: Utils.iphoneSize(65, height: false),
            child: _profileImage(urlImg: profileImage),
          )
        : SizedBox(
            height: Get.width / 4.2,
            width: Get.width / 4.2,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: Get.width / 7,
                  width: Get.width / 7,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(100),
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: MyImage(
                        path: profileImage,
                      ).myImageProvider(),
                    ),
                  ),
                ),
                Positioned(
                    top: -3,
                    child: Image(
                      height: Get.width / 4.5,
                      width: Get.width / 4.5,
                      fit: BoxFit.cover,
                      //TODO add frame from controller
                      image: const AssetImage(
                        'assets/homecats/profileFrame.gif',
                      ),
                    )),
              ],
            ),
          );
  }

  _profileImage({required String? urlImg}) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.transparent,
        shape: BoxShape.circle,
        border: Border.all(color: whiteBorder, width: 3),
      ),
      child: Container(
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: whiteBorder,
        ),
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
                color: const Color.fromRGBO(148, 148, 148, 1), width: 2),
            image: DecorationImage(
              fit: BoxFit.cover,
              image: MyImage(path: urlImg).myImageProvider(),
            ),
          ),
        ),
      ),
    );
  }
}
