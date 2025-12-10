import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/charge_system/controller/charge_controller.dart';
import 'package:alma_chat/screen/store/widgets/app_bar.dart';
import 'package:alma_chat/widgets/my_elevated_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../style.dart';

class ChargeScreen extends GetView<ChargeController> {
  const ChargeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(
          250,
        ),
        child: AppBarWidget(),
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          children: [
            Container(
              height: MediaQuery.of(context).size.height / 3.5,
              width: MediaQuery.of(context).size.width,
              decoration: const BoxDecoration(
                borderRadius:
                    BorderRadius.vertical(bottom: Radius.circular(30)),
                image: DecorationImage(
                    alignment: Alignment.bottomCenter,
                    fit: BoxFit.cover,
                    image: AssetImage('assets/charge-sys/main-banner.png')),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 18, right: 18, top: 10),
              child: Obx(
                () => Column(
                  children: [
                    Container(
                      height: Utils.iphoneSize(129, height: false),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        image: const DecorationImage(
                            fit: BoxFit.fill,
                            image:
                                AssetImage('assets/charge-sys/sec-banner.png')),
                      ),
                    ),
                    _sendCoins(),
                    controller.agreedEdit
                        ? MyElevatedButton(
                            height: Utils.iphoneSize(44, height: false),
                            width: Get.width,
                            borderRadius: BorderRadius.circular(9),
                            gradient: sendCoinsNameGrad,
                            onPressed: () {
                              controller.chargeCoins(
                                  int.parse(
                                      controller.coinsCountTextController.text),
                                  int.parse(controller.uidTextController.text));
                            },
                            child: Text('send'.tr))
                        : Container(),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  _sendCoins() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Container(
        height: Utils.iphoneSize(200, height: false),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9),
          gradient: sendCoinsContainerGrad,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: Utils.iphoneSize(48, height: false),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(9),
                gradient: sendCoinsNameGrad,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Obx(
                    () => Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image.asset(
                          'assets/wallet/coins-in-banner.gif',
                          width: Utils.iphoneSize(25, height: false),
                          height: Utils.iphoneSize(25, height: false),
                        ),
                        Text(
                          Utils.moneyFormatter(
                              controller.chargingBalance.value),
                          style: sendCoinsTextContainer,
                        ),
                      ],
                    ),
                  ),
                  Text(
                    style: sendCoinsTextContainer,
                    'send coins'.tr,
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _numberOfConisExchange(id: true),
                _numberOfConisExchange(id: false),
              ],
            ),
            _confirm(),
            Container(
              height: 9,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(9),
                gradient: sendCoinsNameGrad,
              ),
            ),
          ],
        ),
      ),
    );
  }

  _confirm() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.17),
            offset: Offset(0, 2),
            blurRadius: 2,
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            margin: EdgeInsets.all(Get.height / 90),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(
                width: 2,
                color: const Color.fromRGBO(0, 116, 199, 1),
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            height: 28,
            width: 28,
            child: Checkbox(
                checkColor: Colors.black,
                side: BorderSide.none,
                fillColor: MaterialStateProperty.resolveWith((states) {
                  return Colors.white;
                }),
                // fillColor:
                //     MaterialStateProperty.resolveWith(Utils.getCheckBoxColor),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4.0)),
                value: controller.agreedEdit,
                onChanged: (val) {
                  if (controller.validateCharge()) {
                    controller.agreedEdit = val!;
                  } else {
                    controller.agreedEdit = false;
                  }
                  // controller.validate();
                }),
          ),
          Expanded(
            child: Text(
                // textAlign: TextAlign.right,
                maxLines: 1,
                // softWrap: true,
                overflow: TextOverflow.ellipsis,
                'i am sure of the information entered above'.tr,
                style: confirmText),
          ),
        ],
      ),
    );
  }

  Widget _numberOfConisExchange({required id}) {
    return Container(
      height: Utils.iphoneSize(40, height: false),
      //width: Utils.iphoneSize(180, height: false),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9),
        gradient: sendCoinsNameGrad,
      ),
      child: Row(
        // crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: Utils.iphoneSize(
              10,
              height: false,
            ),
          ),
          Center(
            child: Text(
              style: sendCoinsTextName,
              id == true ? 'ID' : 'coins count'.tr,
            ),
          ),
          SizedBox(
            width: Utils.iphoneSize(
              10,
              height: false,
            ),
          ),
          SizedBox(
            width: Utils.iphoneSize(
              100,
              height: true,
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
                controller: id == true
                    ? controller.uidTextController
                    : controller.coinsCountTextController,
                style: sendCoinsText.copyWith(fontSize: 14),
                decoration: InputDecoration(
                  filled: true,
                  contentPadding: const EdgeInsets.fromLTRB(5.0, 5.0, 5.0, 5.0),
                  alignLabelWithHint: true,
                  fillColor: Colors.white,
                  hintText: id == true ? '12345678' : '100',
                  hintStyle: const TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                  ),
                  // labelText: text,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    // borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
