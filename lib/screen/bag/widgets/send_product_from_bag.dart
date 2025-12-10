import 'package:alma_chat/screen/bag/controller/bag_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../Model/bag_product.dart';

class SendProductFromBag extends GetView<BagController> {
  final BagProduct product;
  const SendProductFromBag({required this.product, Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height / 3,
      child: Obx(
        () => Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              'Send this product to'.tr,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                cursorColor: const Color.fromRGBO(184, 129, 239, 1),
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                controller: controller.sendProductController,
                decoration: InputDecoration(
                  hintText: 'add user id'.tr,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      15,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: Color.fromRGBO(184, 129, 239, 1),
                    ),
                    borderRadius: BorderRadius.circular(
                      15,
                    ),
                  ),
                ),
              ),
            ),
            Row(
              children: [
                Checkbox(
                  activeColor: const Color.fromRGBO(184, 129, 239, 1),
                  value: controller.confirmBuy.value &&
                      controller.sendProductController.text.isNotEmpty,
                  onChanged: (val) {
                    controller.confirmBuy.value = val!;
                  },
                ),
                Text(
                  'i am sure'.tr,
                ),
              ],
            ),
            Visibility(
              visible: controller.confirmBuy.value &&
                  controller.sendProductController.text.isNotEmpty,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromRGBO(184, 129, 239, 1),
                ),
                onPressed: () {
                  if (controller.confirmBuy.value &&
                      controller.sendProductController.text.isNotEmpty) {
                    controller.sendProduct(product.id!.toString(),
                        controller.sendProductController.text);
                  }
                },
                child: Text(
                  'send'.tr,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
