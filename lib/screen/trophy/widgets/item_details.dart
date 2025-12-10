import 'package:flutter/material.dart';

import '../../../Service/util.dart';
import '../../../widgets/multi_widget.dart';
import '../style.dart';
import 'profile_item_view.dart';

class ItemDetails extends StatelessWidget {
  final String name;
  final int uid;
  final String? profileImg;
  final String? frame;
  final int? level;
  final int diamonds;
  final int? vipNUmber;
  final Function() onPressed;
  final int? rank;

  const ItemDetails({
    required this.rank,
    required this.name,
    required this.uid,
    required this.profileImg,
    required this.onPressed,
    required this.diamonds,
    this.frame,
    this.level,
    this.vipNUmber,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 15, left: 15, top: 10),
      height: Utils.iphoneSize(80, height: false),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(11),
        color: const Color.fromRGBO(245, 244, 244, 0.7),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.10),
            offset: Offset(2, 2),
            blurRadius: 5,
          )
        ],
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(width: 5),
            GestureDetector(
              onTap: onPressed,
              child: ProfileItemView(
                profileImage: profileImg,
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(textAlign: TextAlign.start, name),
                SizedBox(
                  width: Utils.iphoneSize(200, height: false),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text('iD: $uid'),
                          const SizedBox(
                            width: 2,
                          ),
                          Utils.copyId(
                              child: const Image(
                                color: Colors.black,
                                image: AssetImage(
                                    'assets/homecats/copy-black.png'),
                              ),
                              text: uid.toString()),
                        ],
                      ),
                      level != null
                          ? SizedBox(
                              height: Utils.iphoneSize(20, height: false),
                              width: Utils.iphoneSize(50, height: false),
                              child: getLevel(level))
                          : const SizedBox(),
                      vipNUmber != null
                          ? SizedBox(
                              height: Utils.iphoneSize(20, height: false),
                              width: Utils.iphoneSize(50, height: false),
                              child:
                                  getVipLevel(vipNumber: vipNUmber, user: null),
                            )
                          : const SizedBox(),
                    ],
                  ),
                ),
              ],
            ),
            Flexible(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 1),
                        borderRadius: BorderRadius.circular(7),
                        color: Colors.transparent,
                      ),
                      child: FittedBox(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                  style: mainButtonText.copyWith(
                                      color: Colors.black, fontSize: 12),
                                  diamonds.toString()),
                              Image(
                                  height: Utils.iphoneSize(20, height: false),
                                  width: Utils.iphoneSize(20, height: false),
                                  image: const AssetImage(
                                      'assets/homecats/diamonds.png')),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 2,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 1),
                        borderRadius: BorderRadius.circular(7),
                        color: Colors.transparent,
                      ),
                      child: FittedBox(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 7),
                          child: Text(
                              style: mainButtonText.copyWith(
                                  color: Colors.black, fontSize: 12),
                              rank.toString()),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
