import 'package:alma_chat/Model/store_product.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/screen/bag/screen/dummy_room.dart';
import 'package:alma_chat/screen/store/controllers/store_controller.dart';
import 'package:alma_chat/screen/store/widgets/try_frame.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/user.dart';

class ConfirmBuy extends StatefulWidget {
  final StoreController controller;
  final StoreProduct product;

  const ConfirmBuy({required this.product, required this.controller, Key? key})
      : super(key: key);

  @override
  State<ConfirmBuy> createState() => _ConfirmBuyState();
}

class _ConfirmBuyState extends State<ConfirmBuy> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      margin: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height / 3.3,
        horizontal: MediaQuery.of(context).size.width / 18,
      ),
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Card(
            elevation: 0,
            color: Colors.transparent,
            child: Container(
              height: Utils.iphoneSize(350, height: true),
              decoration: BoxDecoration(
                color: const Color.fromRGBO(43, 22, 104, 0.97),
                borderRadius: BorderRadius.circular(36),
              ),
              child: Column(
                children: [
                  Stack(
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: Container(
                          padding: const EdgeInsets.only(top: 20),
                          width: MediaQuery.of(context).size.width / 1.4,
                          height: MediaQuery.of(context).size.height / 5,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: MyImage(
                              path: widget.product.icon,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: Utils.iphoneSize(
                              10,
                              height: false,
                            ),
                            top: Utils.iphoneSize(
                              18,
                              height: false,
                            ),
                          ),
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: SizedBox(
                              height: Utils.iphoneSize(
                                200,
                                height: true,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                // crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // InkWell(
                                  //   onTap: () {},
                                  //   child: Column(
                                  //     children: [
                                  //       Image.asset(
                                  //         'assets/images/bag.png',
                                  //       ),
                                  //       Text(
                                  //         'bag'.tr,
                                  //         style: const TextStyle(
                                  //           color: Colors.white,
                                  //         ),
                                  //       ),
                                  //     ],
                                  //   ),
                                  // ),
                                  InkWell(
                                    onTap: () {
                                      if (widget.product.type == 'background') {
                                        Get.to(
                                          () => DummyRoom(
                                            bgImage: widget.product.image!,
                                          ),
                                        );
                                      } else if (widget.product.type ==
                                          'enterance') {
                                        Get.to(() => DummyRoom(
                                              entrance: widget.product.image!,
                                            ));
                                      } else if (widget.product.type ==
                                          'frame') {
                                        Get.back();
                                        User? tempUser = User().deepCopy(
                                            newUser:
                                                Get.find<AppController>().user);

                                        Get.dialog(TryFrame(
                                          user: tempUser,
                                          frameToTest: widget.product.image,
                                        ));
                                      } else if (widget.product.type ==
                                          'bubble') {}
                                    },
                                    child: Row(
                                      children: [
                                        Image.asset(
                                          'assets/images/try_product.png',
                                        ),
                                        const SizedBox(
                                          width: 4,
                                        ),
                                        Text(
                                          'try product'.tr,
                                          style: const TextStyle(
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: Utils.iphoneSize(
                      10,
                      height: true,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.width / 2.5,
                        height: 30,
                        decoration: BoxDecoration(
                          color: const Color.fromRGBO(
                            189,
                            194,
                            237,
                            1,
                          ),
                          border: Border.all(
                            color: Colors.white,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(
                            17,
                          ),
                        ),
                        child: Center(
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'duration'.tr,
                                  style: const TextStyle(
                                    color: Color.fromRGBO(
                                      47,
                                      10,
                                      88,
                                      1,
                                    ),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                TextSpan(
                                  text: '${widget.product.period} ',
                                  style: const TextStyle(
                                    color: Color.fromRGBO(
                                      47,
                                      10,
                                      88,
                                      1,
                                    ),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                TextSpan(
                                  text: 'days'.tr,
                                  style: const TextStyle(
                                    color: Color.fromRGBO(
                                      47,
                                      10,
                                      88,
                                      1,
                                    ),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width / 2.5,
                        height: Utils.iphoneSize(
                          30,
                          height: true,
                        ),
                        decoration: BoxDecoration(
                          color: const Color.fromRGBO(
                            189,
                            194,
                            237,
                            1,
                          ),
                          border: Border.all(
                            color: Colors.white,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(
                            17,
                          ),
                        ),
                        // child: Center(
                        //   child: RichText(
                        //     text: TextSpan(
                        //       children: [
                        //         TextSpan(
                        //           text: '${widget.product.price}',
                        //           style: const TextStyle(
                        //             color: Color.fromRGBO(
                        //               47,
                        //               10,
                        //               88,
                        //               1,
                        //             ),
                        //             fontWeight: FontWeight.bold,
                        //           ),
                        //         ),
                        //       ],
                        //     ),
                        //   ),
                        //
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${widget.product.price}',
                              style: const TextStyle(
                                color: Color.fromRGBO(
                                  47,
                                  10,
                                  88,
                                  1,
                                ),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(
                              width: 3,
                            ),
                            Image.asset(
                              'assets/homecats/coins-charge-sys.png',
                              width: 18,
                              height: 18,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  // SizedBox(
                  //   height: Utils.iphoneSize(
                  //     10,
                  //     height: true,
                  //   ),
                  // ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Checkbox(
                        value: widget.controller.confirmBuy.value,
                        onChanged: (value) {
                          setState(() {
                            widget.controller.confirmBuy.value = value!;
                          });
                        },
                      ),
                      Flexible(
                        child: FittedBox(
                          child: Text(
                            'confirm buy'.tr,
                            style: const TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Container(
              width: Utils.iphoneSize(
                279,
                height: false,
              ),
              height: Utils.iphoneSize(
                39,
                height: true,
              ),
              decoration: BoxDecoration(
                color: const Color.fromRGBO(
                  118,
                  80,
                  171,
                  1,
                ),
                borderRadius: BorderRadius.circular(
                  12,
                ),
              ),
              child: Card(
                elevation: 0,
                color: Colors.transparent,
                child: Center(
                  child: Get.locale == const Locale('ar')
                      ? Text(
                          '${widget.product.nameAr}',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          '${widget.product.nameEn}',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),
            ),
          ),
          Visibility(
            visible: widget.controller.confirmBuy.value,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Card(
                color: Colors.transparent,
                elevation: 0,
                child: InkWell(
                  onTap: () async {
                    await widget.controller.buy(widget.product);
                  },
                  child: Container(
                    width: Utils.iphoneSize(
                      200.56,
                      height: false,
                    ),
                    height: Utils.iphoneSize(
                      39.56,
                      height: true,
                    ),
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(
                        81,
                        141,
                        3,
                        1,
                      ),
                      borderRadius: BorderRadius.circular(
                        16,
                      ),
                      border: Border.all(
                        color: Colors.white,
                        width: 1,
                      ),
                    ),
                    child: Card(
                      elevation: 0,
                      color: Colors.transparent,
                      child: Center(
                        child: Text(
                          'buy'.tr,
                          style: const TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    widget.controller.confirmBuy.value = false;
    super.dispose();
  }
}
