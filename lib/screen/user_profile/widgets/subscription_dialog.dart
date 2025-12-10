import 'package:alma_chat/Service/util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/subscription.dart';
import '../../room/widgets/custom_dialog.dart';
import '../create room/controller/create_room_controller.dart';

class SubscriptionDialog extends GetView<CreateRoomController> {
  const SubscriptionDialog({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      margin: EdgeInsets.only(
        left: Utils.mySize(context, 20, height: false),
        right: Utils.mySize(context, 20, height: false),
        bottom: Utils.mySize(context, 100, height: true),
        top: Utils.mySize(context, 100, height: true),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Card(
            color: Colors.white,
            shadowColor: Colors.white,
            child: Container(
              padding: const EdgeInsets.all(20),
              height: Utils.mySize(context, 480, height: true),
              width: Utils.mySize(context, 380, height: false),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Center(
                      child: Text(
                    "subscription".tr,
                    style: const TextStyle(
                        fontSize: 17, fontWeight: FontWeight.w600),
                  )),
                   const SizedBox(
                    height: 5,
                  ),
                   const Center(
                      child: Text(

                    "اذا كنت مشترك VIP لا تحتاج الى شراء باقة",
                    textAlign: TextAlign.justify,
                    style: TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w400),
                  )),
                  const SizedBox(
                    height: 5,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _custemSubsriptionContainer(controller.subscriptions[0]),
                      _custemSubsriptionContainer(controller.subscriptions[1])
                    ],
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Center(
                    child: Row(
                      children: [
                        OutlinedButton(
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20)), backgroundColor: const Color.fromARGB(255, 172, 80, 190),
                            ),
                            onPressed: () {
                              Get.back();
                            },
                            child: Text(
                              "cancel".tr,
                              style: const TextStyle(color: Colors.white),
                            )),
                        const SizedBox(
                          width: 5,
                        ),
                        ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(255, 172, 80, 190),
                            ),
                            onPressed: () {},
                            child: Text(
                              "ok".tr,
                              style: const TextStyle(color: Colors.white),
                            )),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _custemSubsriptionContainer(Subscription subscription) {
    return InkWell(
      onTap: () {
        Get.dialog(InfoDialog(
          text: "هل تريد الاشتراك بالعرض",
          makeButtons: true,
          onPressed: () {
            controller.subscribe(subscription.id);
          },
        ));
      },
      child: Container(
        padding: EdgeInsets.all(15),
        height: 300,
        width: 150,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
              colors: [
                Color(0xcd7a05f8),
                Color(0xcddf02f8),
              ]),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              subscription.type == 1 ? "Monthly subscription".tr : "Weekly subscription".tr,
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 20,
            ),
             Text(
              "Price".tr,
              style: TextStyle(
                color: Colors.white,
              ),
            ),
            Text(
              "${subscription.price.toString()} ${"conis".tr}",
              style: const TextStyle(
                color: Colors.white,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
             Text(
              "Special price".tr,
              style: TextStyle(
                color: Colors.white,
              ),
            ),
            Text(
              subscription.discount > 0
                  ? "${subscription.priceAfterDiscount.toString()} ${"conis".tr}"
                  : "It's not available".tr,
              style: const TextStyle(
                color: Colors.white,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
             Text(
              "Days left".tr,
              style: TextStyle(color: Colors.white, fontSize: 10),
            ),
            Text(
              subscription.discount > 0
                  ? " ${subscription.expiredAt} ${"day".tr}"
                  : "no offer".tr,
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
