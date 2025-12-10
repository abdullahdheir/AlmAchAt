import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/host_management/controllers/show_orders_controller.dart';
import 'package:alma_chat/widgets/profile_image_with_gif_fram.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/request.dart';

class OrderItem extends StatelessWidget {
  final Request? request;
  final ShowOrdersController controller;

  const OrderItem({required this.request, required this.controller, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    print(request);
    return request!.user==null? SizedBox():  Container(
      width: Utils.iphoneSize(400, height: false),
      height: Utils.iphoneSize(133, height: true),
      decoration: BoxDecoration(
        color: const Color(0xffF3F0F0),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(
              width: Utils.iphoneSize(3, height: false),
            ),
            Stack(
              children: [
                Container(
                  width: Utils.iphoneSize(102, height: false),
                  height: Utils.iphoneSize(189, height: true),
                  color: Colors.transparent,
                ),
                Align(
                  alignment: Alignment.center,
                  child: Container(
                    width: Utils.iphoneSize(102, height: false),
                    height: Utils.iphoneSize(119, height: true),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SizedBox(
                          //color: Colors.blue,
                          height: Utils.iphoneSize(90, height: true),
                          child: Transform.scale(
                            scale: 0.9,
                            child: ProfileImageWithGifFrame(
                              user: request?.user,
                              ifEdited: false,
                            ),
                          ),
                        ),
                        Flexible(
                          child: FittedBox(
                            child: Text(
                              'iD :${request?.user?.uID}',
                              style: const TextStyle(
                                color: Color(
                                  0xff595959,
                                ),
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        Flexible(
                          child: FittedBox(
                            child: Text(
                              Get.locale == const Locale('ar')
                                  ? Utils.dateFormatterWithWeekDayAr(
                                      request!.createdAt!)
                                  : Utils.dateFormatterWithWeekDay(
                                      request!.createdAt!),
                              style: const TextStyle(
                                color: Color(
                                  0xff595959,
                                ),
                                fontSize: 8,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: Utils.iphoneSize(
                            8,
                            height: true,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Positioned(
                //   //top: -1 * Utils.iphoneSize(10, height: true),
                //   child: Transform.scale(
                //     scale: 0.9,
                //     child: ProfileImageWithGifFrame(
                //       user: request!.user!,
                //       ifEdited: false,
                //     ),
                //   ),
                // ),
              ],
            ),
            const SizedBox(
              width: 5,
            ),
            Expanded(
              child: SizedBox(
                width: MediaQuery.of(context).size.width / 1.5,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Flexible(
                      child: RichText(
                        maxLines: 2,
                        text: TextSpan(
                            children: Get.locale == const Locale('ar')
                                ? [
                                    const TextSpan(
                                      text: 'أرسل إليك ',
                                      style: TextStyle(
                                          color: Color(
                                            0xff595959,
                                          ),
                                          fontSize: 10),
                                    ),
                                    TextSpan(
                                      text:
                                          '${request!.user!.firstName} ${request!.user!.lastName}',
                                      style: const TextStyle(
                                          color: Color(
                                            0xff595959,
                                          ),
                                          fontSize: 10),
                                    ),
                                    const TextSpan(
                                      text: ' طلب يريد الإنضمام إلى وكالتك',
                                      style: TextStyle(
                                          color: Color(
                                            0xff595959,
                                          ),
                                          fontSize: 10),
                                    )
                                  ]
                                : [
                                    TextSpan(
                                      text:
                                          '${request!.user!.firstName} ${request!.user!.lastName} ',
                                      style: const TextStyle(
                                          color: Color(
                                            0xff595959,
                                          ),
                                          fontSize: 10),
                                    ),
                                    const TextSpan(
                                      text:
                                          'sent you a request to join your agency',
                                      style: TextStyle(
                                          color: Color(
                                            0xff595959,
                                          ),
                                          fontSize: 10),
                                    )
                                  ]),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        InkWell(
                          onTap: () {
                            controller
                                .declineOrder(request!.user!.uID.toString());
                          },
                          child: Container(
                            width: Utils.iphoneSize(
                              100,
                              height: false,
                            ),
                            height: Utils.iphoneSize(
                              33,
                              height: true,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(
                                0xffd32626,
                              ),
                              borderRadius: BorderRadius.circular(
                                6,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                'decline'.tr,
                                style: const TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        InkWell(
                          onTap: () {
                            controller
                                .acceptOrder(request!.user!.uID.toString());
                          },
                          child: Container(
                            width: Utils.iphoneSize(
                              100,
                              height: false,
                            ),
                            height: Utils.iphoneSize(
                              33,
                              height: true,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(
                                0xff1CAE3C,
                              ),
                              borderRadius: BorderRadius.circular(
                                6,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                'accept'.tr,
                                style: const TextStyle(
                                  color: Colors.white,
                                ),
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
          ],
        ),
      ),
    );
  }
}
