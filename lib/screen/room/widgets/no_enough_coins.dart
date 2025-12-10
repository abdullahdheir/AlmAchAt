import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Service/Debug/print.dart';
import '../../../Service/util.dart';
import '../../wallet/bindings/wallet_binding.dart';
import '../../wallet/controllers/wallet_controller.dart';
import '../../wallet/screens/wallet_screen.dart';
import '../style.dart';

class NoEnoughCoin extends StatelessWidget {
  NoEnoughCoin({super.key});

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(builder: (context, state) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: Container(
          color: Colors.transparent,
          margin: EdgeInsets.symmetric(
            horizontal: 15,
            vertical: Utils.iphoneSize(222, height: true) + 60,
          ),
          child: Stack(
            children: [
              Align(
                alignment: Alignment.center,
                child: Card(
                  color: Colors.transparent,
                  child: Container(
                    decoration: BoxDecoration(
                      boxShadow: const [
                        BoxShadow(
                          blurRadius: 3,
                          color: Color.fromRGBO(235, 0, 255, 0.13),
                        )
                      ],
                      borderRadius: BorderRadius.circular(23),
                      gradient: const LinearGradient(
                          colors: [
                            Color.fromRGBO(60, 9, 99, 1),
                            Color.fromRGBO(28, 12, 67, 1),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter),
                    ),
                    child: SizedBox(
                      height: Utils.iphoneSize(225, height: true),
                      width: Utils.iphoneSize(350, height: false),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              log('back');
                              Get.back();
                            },
                            child: Container(
                              margin: EdgeInsets.only(
                                  top: 20,
                                  right: Utils.iphoneSize(265, height: false)),
                              child: Container(
                                height: Utils.iphoneSize(15, height: false),
                                width: Utils.iphoneSize(15, height: false),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100),
                                    image: const DecorationImage(
                                        image: AssetImage(
                                            'assets/rooms/close.png'))),
                                // child:const Icon(Icons.close_sharp),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child:
                                Text('dear user'.tr, style: textNoEnoughCoins),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Text(
                              'you don\'t have enough coins to send gifts'.tr,
                              style: textNoEnoughCoins,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: InkWell(
                              onTap: () {
                                log('go to wallet');
                                Get.delete<WalletController>(force: true);
                                Get.back();
                                Get.off(
                                  () => const WalletScreen(),
                                  binding: WalletBinding(),
                                );
                                state(() => log('refresh'));
                              },
                              child: Container(
                                height: Utils.iphoneSize(33, height: true),
                                width: Utils.iphoneSize(191, height: false),
                                decoration: BoxDecoration(
                                  border:
                                      Border.all(color: Colors.white, width: 3),
                                  borderRadius: BorderRadius.circular(11),
                                  gradient: const LinearGradient(colors: [
                                    Color.fromRGBO(253, 235, 113, 1),
                                    Color.fromRGBO(248, 179, 0, 1),
                                  ]),
                                ),
                                child: Center(
                                  child: Text('click to charge coins'.tr,
                                      style: textNoEnoughCoins.copyWith(
                                          fontSize: 15,
                                          color: const Color.fromRGBO(
                                              41, 18, 98, 1))),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Text(
                                'when charge your account you can send gifts'
                                    .tr,
                                style: textNoEnoughCoins),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.center,
                child: IgnorePointer(
                  child: Opacity(
                    opacity: 0.3,
                    child: Container(
                      height: Utils.iphoneSize(200, height: true),
                      width: Utils.iphoneSize(320, height: false),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(23),
                        color: const Color.fromRGBO(217, 217, 217, 1),
                        boxShadow: const [
                          BoxShadow(
                            blurRadius: 3,
                            color: Color.fromRGBO(235, 0, 255, 0.13),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.topCenter,
                child: Container(
                  margin: const EdgeInsets.only(top: 10),
                  height: Utils.iphoneSize(95, height: false),
                  width: Utils.iphoneSize(95, height: false),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    image: DecorationImage(
                        fit: BoxFit.cover,
                        image: const MyImage(
                          defaultPath: 'assets/rooms/no-coins.gif',
                        ).myImageProvider()),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
