import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/boom_game/controller/game_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../charge_system/style.dart';

class BoomGameDialog extends GetView<BoomGameController> {
  const BoomGameDialog({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      margin: EdgeInsets.only(
        left: Utils.mySize(context, 50, height: false),
        right: Utils.mySize(context, 50, height: false),
        bottom: Utils.mySize(context, MediaQuery.viewInsetsOf(context).bottom>0?MediaQuery.viewInsetsOf(context).bottom: 120, height: true),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                      child: Text(
                    "ابدأ اللعبة",
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                  )),
                  const SizedBox(
                    height: 10,
                  ),
                  const Center(child: Text("ادخل عدد الكوينزات")),
                  const SizedBox(
                    height: 10,
                  ),
                  _numberOfConisExchange(),
                  SizedBox(
                    height: Utils.mySize(context, 30, height: true),
                  ),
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
                      SizedBox(
                        width: 5,
                      ),
                      ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 172, 80, 190),
                          ),
                          onPressed: () {
                            controller.startBoomGame();
                          },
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

  Widget _numberOfConisExchange() {
    return Container(
        height: Utils.iphoneSize(40, height: false),
        //width: Utils.iphoneSize(180, height: false),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9),
          gradient: sendCoinsNameGrad,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(9),
          ),
          child: TextField(
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              // FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
              // LengthLimitingTextInputFormatter(3)
            ],
            // textAlign: TextAlign.right,
            onChanged: (_) {
              controller.agreedEdit = false;
            },
            controller: controller.coinsCountTextController,
            style: sendCoinsText.copyWith(fontSize: 14),
            decoration: InputDecoration(
              filled: true,
              contentPadding: const EdgeInsets.fromLTRB(5.0, 5.0, 5.0, 5.0),
              alignLabelWithHint: true,
              fillColor: Colors.white,
              hintText: '100',
              hintStyle: const TextStyle(
                color: Colors.grey,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                fontStyle: FontStyle.normal,
              ),
              // labelText: text,
              border: OutlineInputBorder(
                borderSide: const BorderSide(
                    width: 1, color: Color.fromARGB(255, 172, 80, 190)),
                borderRadius: BorderRadius.circular(10.0),
                // borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                    width: 1, color: Color.fromARGB(255, 172, 80, 190)),
                borderRadius: BorderRadius.circular(10.0),
              ),
            ),
          ),
        ));
  }
}
