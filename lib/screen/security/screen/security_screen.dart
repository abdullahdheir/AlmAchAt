import 'package:alma_chat/screen/security/controller/security_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SecurityScreen extends GetView<SecurityController> {
  const SecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/images/accessde.gif",
                ),
                const SizedBox(height: 30),
                Text(controller.commonNote),
                const SizedBox(height: 30),
                ...controller.checktexts.map(
                  (text) => Container(
                    margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 5),
                    child: Text(text),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Threats Device Score: ${controller.currentThreatsCount.value}/${controller.maxThreatsAllowed}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          )),
    );
  }
}
