import 'package:alma_chat/Service/util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InfoDialog extends StatelessWidget {
  final String text;
  final bool? makeButtons;
  final void Function()? onPressed;

  const InfoDialog(
      {super.key, this.makeButtons, this.onPressed, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      margin: EdgeInsets.only(
        left: Utils.mySize(context, 50, height: false),
        right: Utils.mySize(context, 50, height: false),
        bottom: Utils.mySize(context, 120, height: true),
        top: Utils.mySize(context, 300, height: true),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Card(
            color: Colors.white,
            shadowColor: Colors.white,
            child: Container(
              padding: const EdgeInsets.all(20),
              height: Utils.mySize(context, 250, height: true),
              width: Utils.mySize(context, 250, height: false),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Center(
                      child: Text(
                    "note".tr,
                    style: const TextStyle(
                        fontSize: 17, fontWeight: FontWeight.w600),
                  )),
                  const SizedBox(
                    height: 5,
                  ),
                  Center(child: Text(text)),
                  SizedBox(
                    height: Utils.mySize(context,makeButtons==null? 80:70, height: true),
                  ),
                if (makeButtons==null )   ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 172, 80, 190),
                      ),
                      onPressed: () {},
                      child: Text(
                        "ok".tr,
                        style: const TextStyle(color: Colors.white),
                      )),
                  if (makeButtons ?? false)
                    Row(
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
                            SizedBox(width: 5,),
                        ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(255, 172, 80, 190),
                            ),
                            onPressed: onPressed,
                            child: Text(
                              "ok".tr,
                              style: const TextStyle(color: Colors.white),
                            )),
                      ],
                    )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
